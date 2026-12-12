# Low-poly building blocks for props modelled from reference images.
# Usage (one MCP call per part group):
#   exec(open(HELPERS).read()); setup("Fan_Parts", {"FanCream": ((0.93,0.90,0.83), 0.6, 0.0), ...})
#   bm = bmesh.new(); box(bm, (0,0,0.5), (1,1,1), bev=0.05); finish(bm, "Body", "FanCream")
# Units: 1 Blender metre = 1 Roblox stud. Z up. Front of the prop faces -Y.
import bpy, bmesh, math
from mathutils import Vector, Matrix

col = None   # target collection, set by setup()

def srgb_to_linear(c):
    return tuple(x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in c)

def layer_of(name, lc=None):
    """The view layer's LayerCollection for a collection at any depth (its outliner eye)."""
    lc = lc or bpy.context.view_layer.layer_collection
    if lc.name == name: return lc
    for ch in lc.children:
        hit = layer_of(name, ch)
        if hit: return hit
    return None

def link_once(c):
    """Link a collection to the scene root only if it has no parent yet (sorted ones stay where they are)."""
    root = bpy.context.scene.collection
    if c.name in root.children or any(c.name in p.children for p in bpy.data.collections): return
    root.children.link(c)

def show_only(name):
    """Hide every other prop collection (*_Parts / *_Export) with its eye, show this one and its parents.
    Objects themselves are never hidden, so the eye in the outliner always brings a prop back."""
    def walk(lc, path):
        for ch in lc.children:
            if ch.name.endswith(("_Parts", "_Export")): ch.hide_viewport = ch.name != name
            walk(ch, path + [ch])
    walk(bpy.context.view_layer.layer_collection, [])
    target, chain = layer_of(name), []
    def find(lc, path):
        if lc.name == name: chain.extend(path); return True
        return any(find(ch, path + [ch]) for ch in lc.children)
    find(bpy.context.view_layer.layer_collection, [])
    for lc in chain: lc.hide_viewport = False

def setup(collection_name, palette=None, clear=False, hide_others=False):
    """Pick/create the parts collection, (re)create Pal_<name> materials.
    palette: {name: (sRGB colour, roughness, metalness)}. hide_others hides other props by collection."""
    global col
    if bpy.context.mode != "OBJECT": bpy.ops.object.mode_set(mode="OBJECT")
    col = bpy.data.collections.get(collection_name) or bpy.data.collections.new(collection_name)
    link_once(col)
    if hide_others: show_only(col.name)
    if clear:
        for o in list(col.objects): m = o.data; bpy.data.objects.remove(o); bpy.data.meshes.remove(m)
    for n, (c, r, m) in (palette or {}).items():
        mat = bpy.data.materials.get("Pal_" + n) or bpy.data.materials.new("Pal_" + n); mat.use_nodes = True
        b = next(x for x in mat.node_tree.nodes if x.type == "BSDF_PRINCIPLED")
        lin = srgb_to_linear(c)
        b.inputs["Base Color"].default_value = (*lin, 1); b.inputs["Roughness"].default_value = r; b.inputs["Metallic"].default_value = m
        mat.diffuse_color = (*lin, 1); mat.roughness = r; mat.metallic = m
    return col

def merge(bm, t):
    me = bpy.data.meshes.new("t"); t.to_mesh(me); bm.from_mesh(me); bpy.data.meshes.remove(me); t.free()

def finish(bm, name, pal, smooth_angle=None, recalc=True):
    """Replace object `name` in the current collection with this bmesh, coloured Pal_<pal>.
    recalc=False keeps your face winding (single-sided sheets such as cladding, where the
    automatic outside guess can flip faces inward; Roblox culls back faces).
    Object names are global in Blender, so the name gets the collection's prefix
    ("Tank_Parts" + "Body" -> "Tank_Body"); two props can both have a "Body" part."""
    prefix = col.name[:-len("_Parts")] + "_" if col.name.endswith("_Parts") else col.name + "_"
    if not name.startswith(prefix): name = prefix + name
    old = bpy.data.objects.get(name)
    if old: m = old.data; bpy.data.objects.remove(old); bpy.data.meshes.remove(m)
    if recalc: bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new(name); bm.to_mesh(me); bm.free()
    me.materials.append(bpy.data.materials["Pal_" + pal])
    if smooth_angle: me.shade_smooth(); me.set_sharp_from_angle(angle=math.radians(smooth_angle))
    else: me.shade_flat()
    o = bpy.data.objects.new(name, me); col.objects.link(o); return o

# ---------------- primitives ----------------
def box(bm, c, s, bev=0.0):
    """Box centred at c with size s, all edges bevelled by bev (1 segment = gem-cut look)."""
    t = bmesh.new(); bmesh.ops.create_cube(t, size=1.0)
    for v in t.verts: v.co = Vector((c[0] + v.co.x * s[0], c[1] + v.co.y * s[1], c[2] + v.co.z * s[2]))
    if bev: bmesh.ops.bevel(t, geom=list(t.edges), offset=bev, segments=1, affect="EDGES", clamp_overlap=True)
    merge(bm, t)

def bx(bm, x0, x1, y0, y1, z0, z1, bev=0.0):
    """Box from min/max bounds."""
    box(bm, ((x0 + x1) / 2, (y0 + y1) / 2, (z0 + z1) / 2), (x1 - x0, y1 - y0, z1 - z0), bev=bev)

def axis_box(bm, c, s, axis="z", big=0.1, small=0.0, taper=1.0):
    """Box whose 4 edges along `axis` get a big chamfer (octagon cross-section seen
    down that axis) and the rest a small one. taper scales the +axis end (e.g. 0.94)."""
    k = "xyz".index(axis)
    t = bmesh.new(); bmesh.ops.create_cube(t, size=1.0)
    for v in t.verts:
        f = taper if v.co[k] > 0 else 1.0
        p = [v.co.x * s[0], v.co.y * s[1], v.co.z * s[2]]
        for j in range(3):
            if j != k: p[j] *= f
        v.co = Vector((c[0] + p[0], c[1] + p[1], c[2] + p[2]))
    along = lambda e: abs((e.verts[0].co - e.verts[1].co).normalized()[k]) > 0.99
    bmesh.ops.bevel(t, geom=[e for e in t.edges if along(e)], offset=big, segments=1, affect="EDGES", clamp_overlap=True)
    if small:
        bmesh.ops.bevel(t, geom=[e for e in t.edges if not along(e)], offset=small, segments=1, affect="EDGES", clamp_overlap=True)
    merge(bm, t)

def foot(bm, x, y, w, d, h, z0=0.0, taper=0.78):
    """Tapered rubber foot (wider at the top)."""
    t = bmesh.new(); bmesh.ops.create_cube(t, size=1.0)
    for v in t.verts:
        k = 1.0 if v.co.z > 0 else taper
        v.co = Vector((x + v.co.x * w * k, y + v.co.y * d * k, z0 + h / 2 + v.co.z * h))
    merge(bm, t)

def prism(bm, n, r, a0, a1, c, axis="y", bev=0.0, r_in=None, r1=None, rot=None, r1_in=None):
    """n-gon prism / frustum / tube along `axis` from a0 to a1, centred at c (the other two axes)."""
    rot = math.pi / n if rot is None else rot
    t = bmesh.new()
    def pt(rad, ang, a):
        u, w = rad * math.cos(ang), rad * math.sin(ang)
        return {"y": Vector((c[0] + u, a, c[1] + w)), "z": Vector((c[0] + u, c[1] + w, a)), "x": Vector((a, c[0] + u, c[1] + w))}[axis]
    rr1 = r if r1 is None else r1
    A = [t.verts.new(pt(r, rot + 2 * math.pi * i / n, a0)) for i in range(n)]
    B = [t.verts.new(pt(rr1, rot + 2 * math.pi * i / n, a1)) for i in range(n)]
    if r_in is None:
        t.faces.new(A); t.faces.new(list(reversed(B)))
        for i in range(n): j = (i + 1) % n; t.faces.new([A[i], A[j], B[j], B[i]])
    else:
        ri1 = r_in if r1_in is None else r1_in
        Ai = [t.verts.new(pt(r_in, rot + 2 * math.pi * i / n, a0)) for i in range(n)]
        Bi = [t.verts.new(pt(ri1, rot + 2 * math.pi * i / n, a1)) for i in range(n)]
        for i in range(n):
            j = (i + 1) % n
            t.faces.new([A[i], A[j], B[j], B[i]]); t.faces.new([Ai[j], Ai[i], Bi[i], Bi[j]])
            t.faces.new([A[j], A[i], Ai[i], Ai[j]]); t.faces.new([B[i], B[j], Bi[j], Bi[i]])
    bmesh.ops.recalc_face_normals(t, faces=t.faces)
    if bev:
        k = "xyz".index(axis)
        caps = [e for e in t.edges if abs(e.verts[0].co[k] - e.verts[1].co[k]) < 1e-6]
        bmesh.ops.bevel(t, geom=caps, offset=bev, segments=1, affect="EDGES", clamp_overlap=True)
    merge(bm, t)

def revolve(bm, prof, n=14, rot=None, mats=None, cap_bottom=True, cap_top=True):
    """Lathe a (radius, z) profile around Z. mats: per-band material index list
    (len(prof)-1), used for e.g. outer wall vs darker inner wall."""
    rot = math.pi / n if rot is None else rot
    t = bmesh.new()
    rings = [[t.verts.new(Vector((r * math.cos(rot + 2 * math.pi * i / n), r * math.sin(rot + 2 * math.pi * i / n), z))) for i in range(n)] for r, z in prof]
    for k in range(len(rings) - 1):
        for i in range(n):
            j = (i + 1) % n
            f = t.faces.new([rings[k][i], rings[k][j], rings[k + 1][j], rings[k + 1][i]])
            f.material_index = mats[k] if mats else 0
    if cap_bottom: t.faces.new(list(reversed(rings[0])))
    if cap_top:
        f = t.faces.new(rings[-1]); f.material_index = mats[-1] if mats else 0
    bmesh.ops.recalc_face_normals(t, faces=t.faces)
    merge(bm, t)

def extrude_outline(bm, pts, axis, a0, a1):
    """Extrude a closed 2D outline. axis='x': pts are (y, z); 'y': (x, z); 'z': (x, y)."""
    t = bmesh.new()
    def v3(p, a):
        return {"x": Vector((a, p[0], p[1])), "y": Vector((p[0], a, p[1])), "z": Vector((p[0], p[1], a))}[axis]
    A = [t.verts.new(v3(p, a0)) for p in pts]; B = [t.verts.new(v3(p, a1)) for p in pts]
    t.faces.new(A); t.faces.new(list(reversed(B)))
    for i in range(len(pts)): j = (i + 1) % len(pts); t.faces.new([A[i], A[j], B[j], B[i]])
    bmesh.ops.recalc_face_normals(t, faces=t.faces); merge(bm, t)

# ---------------- pipes, rings ----------------
def chamfer(pts, c):
    """Cut every corner of a polyline by c (45-degree bends, reads as bent pipe)."""
    pts = [Vector(p) for p in pts]
    out = [pts[0]]
    for i in range(1, len(pts) - 1):
        a, b, nx = pts[i - 1], pts[i], pts[i + 1]
        d0, d1 = b - a, nx - b
        k = min(c, d0.length / 2.01, d1.length / 2.01)
        out += [b - d0.normalized() * k, b + d1.normalized() * k]
    out.append(pts[-1]); return out

def catmull(ctrl, k=5):
    """Smooth curve through control points."""
    ctrl = [Vector(p) for p in ctrl]; out = [ctrl[0]]
    for i in range(len(ctrl) - 1):
        p0 = ctrl[max(i - 1, 0)]; p1 = ctrl[i]; p2 = ctrl[i + 1]; p3 = ctrl[min(i + 2, len(ctrl) - 1)]
        for s in range(1, k + 1):
            u = s / k
            out.append(0.5 * ((2 * p1) + (-p0 + p2) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (-p0 + 3 * p1 - 3 * p2 + p3) * u ** 3))
    return out

def sweep(bm, pts, r, sides=8, ref=Vector((0, 1, 0)), rot=None, caps=True):
    """ONE continuous tube along pts with mitred joints. Use for every pipe, hose,
    cable, bent handle or wire. Never chain overlapping boxes: ends poke out at bends."""
    rot = math.pi / sides if rot is None else rot
    pts = [Vector(p) for p in pts]; clean = [pts[0]]
    for p in pts[1:]:
        if (p - clean[-1]).length > 1e-6: clean.append(p)
    pts = clean
    segs = [(pts[i + 1] - pts[i]).normalized() for i in range(len(pts) - 1)]
    nrm = ref - segs[0] * ref.dot(segs[0])
    if nrm.length < 1e-6: nrm = Vector((1, 0, 0)) - segs[0] * segs[0].x
    nrm.normalize()
    t = bmesh.new(); rings = []
    for i, p in enumerate(pts):
        if i == 0 or i == len(pts) - 1:
            tan = segs[0] if i == 0 else segs[-1]; s = 1.0; bend = None
        else:
            tan = (segs[i - 1] + segs[i]).normalized(); s = 1.0 / max(0.3, segs[i - 1].dot(tan))
            bend = segs[i] - segs[i - 1]
            bend = (bend - tan * bend.dot(tan)).normalized() if bend.length > 1e-6 else None
        nrm = (nrm - tan * nrm.dot(tan)).normalized(); bi = tan.cross(nrm)
        ring = []
        for k in range(sides):
            a = rot + 2 * math.pi * k / sides
            off = nrm * math.cos(a) + bi * math.sin(a)
            if bend is not None: off = off + bend * off.dot(bend) * (s - 1)
            ring.append(t.verts.new(p + off * r))
        rings.append(ring)
    for a, b in zip(rings, rings[1:]):
        for k in range(sides): j = (k + 1) % sides; t.faces.new([a[k], a[j], b[j], b[k]])
    if caps: t.faces.new(list(reversed(rings[0]))); t.faces.new(rings[-1])
    bmesh.ops.recalc_face_normals(t, faces=t.faces); merge(bm, t)

def torus(bm, c, R, r, normal_axis="y", n=12, m=6):
    """Small ring (pull pin, hook eye)."""
    t = bmesh.new(); rings = []
    for i in range(n):
        a = 2 * math.pi * i / n
        if normal_axis == "y": ctr = Vector((c[0] + R * math.cos(a), c[1], c[2] + R * math.sin(a))); rad = Vector((math.cos(a), 0, math.sin(a))); up = Vector((0, 1, 0))
        elif normal_axis == "x": ctr = Vector((c[0], c[1] + R * math.cos(a), c[2] + R * math.sin(a))); rad = Vector((0, math.cos(a), math.sin(a))); up = Vector((1, 0, 0))
        else: ctr = Vector((c[0] + R * math.cos(a), c[1] + R * math.sin(a), c[2])); rad = Vector((math.cos(a), math.sin(a), 0)); up = Vector((0, 0, 1))
        rings.append([t.verts.new(ctr + (rad * math.cos(2 * math.pi * k / m) + up * math.sin(2 * math.pi * k / m)) * r) for k in range(m)])
    for i in range(n):
        a, b = rings[i], rings[(i + 1) % n]
        for k in range(m): j = (k + 1) % m; t.faces.new([a[k], a[j], b[j], b[k]])
    bmesh.ops.recalc_face_normals(t, faces=t.faces); merge(bm, t)

# ---------------- holes, slots, vents ----------------
def cut(obj, build_cutters, pal):
    """Boolean-difference cutters out of obj. build_cutters(bm) adds closed shapes
    (use bx/prism/extrude_outline). New hole faces get Pal_<pal>."""
    mat = bpy.data.materials["Pal_" + pal]
    if mat.name not in [m.name for m in obj.data.materials if m]: obj.data.materials.append(mat)
    cb = bmesh.new(); build_cutters(cb)
    cm = bpy.data.meshes.new("cutter"); cb.to_mesh(cm); cb.free(); cm.materials.append(mat)
    co = bpy.data.objects.new("cutter", cm); col.objects.link(co); co.matrix_world = obj.matrix_world.copy()
    m = obj.modifiers.new("cut", "BOOLEAN"); m.operation = "DIFFERENCE"; m.solver = "EXACT"; m.object = co; m.material_mode = "TRANSFER"
    bpy.ops.object.select_all(action="DESELECT"); obj.select_set(True); bpy.context.view_layer.objects.active = obj
    bpy.ops.object.modifier_apply(modifier="cut"); bpy.data.objects.remove(co); bpy.data.meshes.remove(cm)
    return len(obj.data.polygons)

# ---------------- checks ----------------
def tris(collection_name=None):
    c = bpy.data.collections[collection_name] if collection_name else col
    return sum(sum(len(p.vertices) - 2 for p in o.data.polygons) for o in c.all_objects if o.type == "MESH")

def coplanar_report(collection_name=None, tol=2e-4, contact=False):
    """Pairs of objects with overlapping coplanar faces facing the SAME way (visible z-fight).
    Faces pressed together back to back (opposite normals) hide each other, so they are only
    reported with contact=True. Fix every hit by sinking one part a few mm or changing its extent."""
    import numpy as np
    c = bpy.data.collections[collection_name] if collection_name else col
    planes = []
    for o in c.all_objects:
        if o.type != "MESH": continue
        me = o.data; M = o.matrix_world
        for p in me.polygons:
            if p.area < 1e-5: continue
            nn = (M.to_3x3() @ p.normal).normalized(); cc = M @ p.center
            vs = np.array([(M @ me.vertices[v].co)[:] for v in p.vertices])
            planes.append((o.name, np.array(nn[:]), float(np.dot(nn, cc)), vs.min(0), vs.max(0)))
    hits = {}
    for i in range(len(planes)):
        a = planes[i]
        for j in range(i + 1, len(planes)):
            b = planes[j]
            if a[0] == b[0]: continue
            dot = float(np.dot(a[1], b[1]))
            if abs(abs(dot) - 1) > 1e-3: continue
            if dot < 0 and not contact: continue
            if abs(a[2] - (b[2] if dot > 0 else -b[2])) > tol: continue
            lo = np.maximum(a[3], b[3]); hi = np.minimum(a[4], b[4])
            if np.all(hi - lo > -1e-5) and np.sum(hi - lo > 1e-4) >= 2:
                k = tuple(sorted((a[0], b[0]))); hits[k] = hits.get(k, 0) + 1
    for o in c.all_objects:                 # also inside one object: separate pieces (islands) of a finish()ed part
        if o.type == "MESH":
            n = len(island_overlaps(o, tol))
            if n: hits[(o.name, o.name)] = n
    return hits

def island_overlaps(o, tol=2e-4):
    """Same-facing coplanar overlaps between different islands of one mesh (e.g. two boxes of a rack)."""
    import numpy as np
    bm = bmesh.new(); bm.from_mesh(o.data); bm.faces.ensure_lookup_table()
    isl = {}; cur = 0
    for f in bm.faces:
        if f.index in isl: continue
        stack = [f]
        while stack:
            g = stack.pop()
            if g.index in isl: continue
            isl[g.index] = cur
            for e in g.edges: stack += [h for h in e.link_faces if h.index not in isl]
        cur += 1
    P = []
    for f in bm.faces:
        if f.calc_area() < 1e-5: continue
        nrm = np.array(f.normal[:]); vs = np.array([v.co[:] for v in f.verts])
        P.append((isl[f.index], nrm, float(nrm @ vs.mean(0)), vs.min(0), vs.max(0)))
    bm.free(); out = []
    for i in range(len(P)):
        a = P[i]
        for j in range(i + 1, len(P)):
            b = P[j]
            if a[0] == b[0] or float(a[1] @ b[1]) < 0.999 or abs(a[2] - b[2]) > tol: continue
            lo = np.maximum(a[3], b[3]); hi = np.minimum(a[4], b[4])
            if np.all(hi - lo > -1e-5) and np.sum(hi - lo > 1e-4) >= 2: out.append((lo, hi))
    return out

def floating_islands(o, eps=1e-3):
    """Islands of one mesh whose bounding box touches no other island: parts that float."""
    bm = bmesh.new(); bm.from_mesh(o.data)
    seen, boxes = set(), []
    for f in bm.faces:
        if f.index in seen: continue
        stack, vs = [f], []
        while stack:
            g = stack.pop()
            if g.index in seen: continue
            seen.add(g.index); vs += [v.co.copy() for v in g.verts]
            for e in g.edges: stack += [h for h in e.link_faces if h.index not in seen]
        boxes.append(([min(v[k] for v in vs) for k in range(3)], [max(v[k] for v in vs) for k in range(3)]))
    bm.free()
    touch = lambda a, b: all(a[0][k] <= b[1][k] + eps and b[0][k] <= a[1][k] + eps for k in range(3))
    return [a for i, a in enumerate(boxes) if not any(touch(a, b) for j, b in enumerate(boxes) if j != i)]

# ---------------- semi-realistic mode (split per material) ----------------
def rbox(bm, x0, x1, y0, y1, z0, z1, bev=0.02, seg=2):
    """Box from min/max bounds with a soft multi-segment bevel (semi-realistic edges).
    Note: the bevelled faces sit exactly on the bounds, but details attached to a bevelled
    shell must be sunk 0.03-0.04 into it, or they float with a hairline gap."""
    t = bmesh.new(); bmesh.ops.create_cube(t, size=1.0)
    c = Vector(((x0 + x1) / 2, (y0 + y1) / 2, (z0 + z1) / 2)); s = (x1 - x0, y1 - y0, z1 - z0)
    for v in t.verts: v.co = Vector((c.x + v.co.x * s[0], c.y + v.co.y * s[1], c.z + v.co.z * s[2]))
    if bev: bmesh.ops.bevel(t, geom=list(t.edges), offset=bev, segments=seg, affect="EDGES", clamp_overlap=True, profile=0.5)
    merge(bm, t)
