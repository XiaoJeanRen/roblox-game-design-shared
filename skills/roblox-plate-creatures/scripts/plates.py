# Plate builder: creatures made of many small boxes ("plates"), built in Blender by script for Roblox.
#   exec(open(__import__("os").path.join(__import__("os").environ.get("ROBLOX_SKILLS") or __import__("os").path.expanduser("~/.claude/skills"), "roblox-plate-creatures", "scripts", "plates.py")).read())    (inside Blender, through Blender MCP)
# A creature is a set of bones; each bone collects boxes ("plates") into up to three meshes by surface kind:
#   studs  -> stud texture in Studio (UVs: 1 UV unit = 1 stud, laid out per plate face, so studs follow each plate)
#   smooth -> no studs (horns, teeth, claws)
#   neon   -> glow
# Colours are written as vertex colours (sRGB). Axes: Blender Z up, creature front = -Y, 1 unit = 1 stud.
import bpy, math
from mathutils import Matrix, Vector


def T(x=0, y=0, z=0):
    return Matrix.Translation((x, y, z))


def R(axis, deg):
    return Matrix.Rotation(math.radians(deg), 4, axis)


def hexrgb(h):
    return tuple(int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))


def lerp_hex(a, b, t):
    ca, cb = hexrgb(a), hexrgb(b)
    return "%02X%02X%02X" % tuple(round((ca[i] + (cb[i] - ca[i]) * t) * 255) for i in range(3))


class Geo:
    def __init__(self):
        self.verts, self.faces, self.uvs, self.cols = [], [], [], []


# Unit box faces: (corner indices CCW seen from outside, axis of the normal, the two in-face axes)
_FACES = [
    ((0, 2, 3, 1), 2, (0, 1)),  # -Z
    ((4, 5, 7, 6), 2, (0, 1)),  # +Z
    ((0, 1, 5, 4), 1, (0, 2)),  # -Y
    ((2, 6, 7, 3), 1, (0, 2)),  # +Y
    ((0, 4, 6, 2), 0, (1, 2)),  # -X
    ((1, 3, 7, 5), 0, (1, 2)),  # +X
]


class Rig:
    def __init__(self, name):
        self.name = name
        self.bones = {}  # name -> dict(pivot, parent, geo={kind: Geo})
        self.count = 0
        self.scale = 1.0  # final uniform scale, applied in build()
        self.merge = False  # True: one studs mesh per bone (pieces and the smooth kind fold into it);
        # "keep_smooth": pieces fold in but each bone keeps a smooth mesh. See start()

    def bone(self, name, pivot, parent=None, frame=None):
        """A bone and its main piece. frame: the piece's own axes (a rotation Matrix). In Studio the stud material is
        projected along the MeshPart's axes, so plates should be axis-aligned in their piece's frame."""
        self.bones[name] = dict(pivot=Vector(pivot), parent=parent, geo={}, bone=name, frame=frame or Matrix.Identity(4))
        return name

    def piece(self, name, bone, frame):
        """An extra piece welded to a bone, with its own frame (for plates turned as a group, e.g. one wing finger)."""
        self.bones[name] = dict(pivot=self.bones[bone]['pivot'], parent=self.bones[bone]['parent'], geo={}, bone=bone, frame=frame)
        return name

    def box(self, bone, size, M, color, kind="studs", taper=None, shift=None, skip=()):
        """A box centred on M's origin. taper = (tx, ty): the +Z end scaled; shift = (dx, dy): the +Z end moved
        (a leaning / pointed piece). skip: face indices (0 -Z, 1 +Z, 2 -Y, 3 +Y, 4 -X, 5 +X) left out."""
        if self.merge:  # fewer MeshParts: extra pieces go into their bone's mesh, smooth surfaces get studs
            bone = self.bones[bone]["bone"]
            if kind == "smooth" and self.merge != "keep_smooth": kind = "studs"
        g = self.bones[bone]["geo"].setdefault(kind, Geo())
        sx, sy, sz = size
        tx, ty = taper or (1, 1)
        dx, dy = shift or (0, 0)
        local = []
        for k in (0, 1):
            for j in (0, 1):
                for i in (0, 1):
                    fx, fy = (tx, ty) if k else (1, 1)
                    local.append(Vector(((i - 0.5) * sx * fx + (dx if k else 0), (j - 0.5) * sy * fy + (dy if k else 0), (k - 0.5) * sz)))
        base = len(g.verts)
        inv = self.bones[bone]["frame"].inverted()
        g.verts.extend((inv @ (M @ v))[:] for v in local)
        rgb = hexrgb(color) if isinstance(color, str) else color
        for fi, (idx, _n, (a, b)) in enumerate(_FACES):
            if fi in skip:
                continue
            if tx == 0 and ty == 0 and fi == 1:
                continue  # a point: no top face
            g.faces.append(tuple(base + i for i in idx))
            # UVs from the untapered box, in studs, measured from the face's min corner
            ext = (sx, sy, sz)
            for i in idx:
                c = ((i & 1), (i >> 1) & 1, (i >> 2) & 1)
                g.uvs.append((c[a] * ext[a], c[b] * ext[b]))
                g.cols.append(rgb)
        self.count += 1

    def build(self, collection=None):
        """Create one object per bone and kind, named <Rig>_<Bone>__<kind>. Returns the objects."""
        cname = collection or (self.name + "_Parts")
        col = bpy.data.collections.get(cname) or bpy.data.collections.new(cname)
        if cname not in bpy.context.scene.collection.children and not any(cname in c.children for c in bpy.data.collections):
            bpy.context.scene.collection.children.link(col)
        for o in list(col.objects):
            m = o.data
            bpy.data.objects.remove(o)
            bpy.data.meshes.remove(m)
        out = []
        for bname, b in self.bones.items():
            for kind, g in b["geo"].items():
                name = "%s_%s__%s" % (self.name, bname, kind)
                me = bpy.data.meshes.new(name)
                k = self.scale
                me.from_pydata([(x * k, y * k, z * k) for (x, y, z) in g.verts], [], g.faces)
                uv = me.uv_layers.new(name="UVMap")
                ca = me.color_attributes.new(name="Col", type="BYTE_COLOR", domain="CORNER")
                for li in range(len(me.loops)):
                    uv.data[li].uv = (g.uvs[li][0] * k, g.uvs[li][1] * k)
                    r, gg, bb = g.cols[li]
                    ca.data[li].color_srgb = (r, gg, bb, 1.0)
                me.materials.append(material(kind))
                me.update()
                o = bpy.data.objects.new(name, me)
                o["bone"], o["kind"], o["piece"] = b["bone"], kind, bname
                o.matrix_world = b["frame"]
                o["pivot"] = list(b["pivot"] * self.scale)
                o["parent_bone"] = b["parent"] or ""
                col.objects.link(o)
                out.append(o)
        return out

    def stats(self):
        tris = sum(len(g.faces) * 2 for b in self.bones.values() for g in b["geo"].values())
        meshes = sum(len(b["geo"]) for b in self.bones.values())
        return dict(boxes=self.count, tris=tris, meshes=meshes)


STUD_IMG = None  # optional: path of a square 1-stud tile image, to preview studs in Blender. Studio does not use the
# UVs (it projects the Studs variant along each MeshPart's axes), so judge studs in a Studio capture, not here.


def material(kind):
    """Preview material: vertex colour (x stud texture for the studs kind when STUD_IMG is set)."""
    name = "Plate_" + kind
    mat = bpy.data.materials.get(name)
    if mat:
        return mat
    mat = bpy.data.materials.new(name)
    mat.use_nodes = True
    nt = mat.node_tree
    bsdf = next(n for n in nt.nodes if n.type == "BSDF_PRINCIPLED")
    attr = nt.nodes.new("ShaderNodeVertexColor")
    attr.layer_name = "Col"
    bsdf.inputs["Roughness"].default_value = 0.7
    src = attr.outputs["Color"]
    if kind == "studs" and STUD_IMG:
        tex = nt.nodes.new("ShaderNodeTexImage")
        tex.image = bpy.data.images.load(STUD_IMG, check_existing=True)
        mix = nt.nodes.new("ShaderNodeMix")
        mix.data_type = "RGBA"
        mix.blend_type = "MULTIPLY"
        mix.inputs[0].default_value = 1.0
        nt.links.new(attr.outputs["Color"], mix.inputs[6])
        nt.links.new(tex.outputs["Color"], mix.inputs[7])
        src = mix.outputs[2]
    nt.links.new(src, bsdf.inputs["Base Color"])
    if kind == "neon":
        nt.links.new(attr.outputs["Color"], bsdf.inputs["Emission Color"])
        bsdf.inputs["Emission Strength"].default_value = 3.0
    return mat


def export_fbx(objects, path):
    """One FBX holding the given objects (1 unit = 1 stud after Roblox import)."""
    import json
    bpy.context.view_layer.update()
    for o in bpy.context.scene.objects:
        if o is not None:
            o.select_set(False)
    for o in objects:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objects[0]
    # Roblox bakes object rotation into the mesh (MeshParts arrive at orientation 0), so each piece is exported
    # in its own frame (object matrix = identity) and the manifest tells Studio how to turn it back.
    saved = {o.name: o.matrix_world.copy() for o in objects}
    manifest = []
    for o in objects:
        vs = [v.co for v in o.data.vertices]
        lo = Vector((min(v.x for v in vs), min(v.y for v in vs), min(v.z for v in vs)))
        hi = Vector((max(v.x for v in vs), max(v.y for v in vs), max(v.z for v in vs)))
        fr = saved[o.name].to_3x3()
        manifest.append(dict(name=o.name, bone=o["bone"], piece=o["piece"], kind=o["kind"], parent=o["parent_bone"],
                             pivot=list(o["pivot"]), frame=[list(r) for r in fr], centre=list((lo + hi) / 2),
                             size=list(hi - lo), tris=sum(len(p.vertices) - 2 for p in o.data.polygons)))
        o.matrix_world = Matrix.Identity(4)
    try:
        bpy.ops.export_scene.fbx(filepath=path, use_selection=True, global_scale=0.01, axis_forward="-Z", axis_up="Y",
                                 bake_anim=False, colors_type="SRGB", mesh_smooth_type="FACE", use_mesh_modifiers=True,
                                 path_mode="COPY", embed_textures=False)
    finally:
        for o in objects:
            o.matrix_world = saved[o.name]
    with open(path[:-4] + ".json", "w") as f:
        json.dump(manifest, f)
    return path


# ====================================================================================================================
# Creature kit: the helpers a creature script uses. Call start() first; it sets the globals `rig` and `rng`.
# Creature coordinates: x = sideways, f = forward, z = up (Blender y = -f). The LEFT side of the creature is
# Blender +x (Roblox -X). A right-side bone is built by setting MIR = True: every box is then mirrored.
# ====================================================================================================================
import random

S = Matrix.Diagonal((-1, 1, 1, 1))  # mirror across the creature's middle
I4 = Matrix.Identity(4)
rig, rng = None, None
MIR = False  # True while building a right-side bone
SC = None  # (origin Vector, k): everything built while set is scaled about origin (draw a head small, enlarge it)


def start(name, final_scale=1.0, seed=11, merge=False):
    """Begin a creature. final_scale is applied to everything at build time (big creatures: write at comfortable
    numbers, then scale; small ones: write at true size).
    merge=True is for creatures that appear in numbers (commons): every bone becomes ONE studs mesh, extra
    pieces and the smooth kind fold into it (neon stays separate). Draw calls follow MeshPart count, so this is
    what keeps an army cheap; turned plates then get skewed studs, which does not show on plates under a stud.
    Frames do not matter on a merged creature (animation axes come from the pivots), so identity frames are fine.
    merge="keep_smooth" folds pieces in but keeps one smooth mesh per bone that has smooth surfaces (cloth, big
    horns, a beak that must not show studs): one extra MeshPart for each such bone."""
    global rig, rng, MIR, SC
    rig = Rig(name)
    rig.scale = final_scale
    rig.merge = merge
    rng = random.Random(seed)
    MIR, SC = False, None
    return rig


def ramp(cols, t, jitter=0.07):
    """A colour from a dark-to-light list at t (0..1), with a little random variation per plate."""
    t = max(0.0, min(1.0, t + rng.uniform(-jitter, jitter)))
    x = t * (len(cols) - 1)
    i = min(int(x), len(cols) - 2)
    return lerp_hex(cols[i], cols[i + 1], x - i)


def V(x, f, z):
    return Vector((x, -f, z))


def mf(F):
    """A frame for the current side (mirrored while MIR is set)."""
    return (S @ F @ S) if MIR else F


def _sc(p):
    return SC[0] + (Vector(p) - SC[0]) * SC[1] if SC else Vector(p)


def _put(tg, size, M, col, kind="studs", taper=None, shift=None):
    if MIR:
        M = S @ M @ S
        if shift: shift = (-shift[0], shift[1])
    rig.box(tg, size, M, col, kind, taper=taper, shift=shift)


def box(tg, x, f, z, w, l, h, col, kind="studs", rot=None, mirror=False, taper=None, shift=None):
    """An upright box: w along x, l along forward, h up, centred at (x, f, z). mirror=True adds the other side
    (for bones on the middle line). A tiny random oversize keeps neighbouring plates from sharing a plane."""
    e = rng.uniform(0.0, 0.05)
    k = SC[1] if SC else 1
    M = Matrix.Translation(_sc(V(x, f, z))) @ (rot or I4)
    if shift: shift = (shift[0] * k, shift[1] * k)
    size = (w * k + e, l * k + e, h * k + e)
    _put(tg, size, M, col, kind, taper, shift)
    if mirror:
        sh = (-shift[0], shift[1]) if shift else None
        rig.box(tg, size, S @ M @ S, col, kind, taper=taper, shift=sh)


def stick(tg, p0, p1, w, d, col, kind="studs", taper=None, mirror=False, roll=0.0, base=None):
    """A box from point p0 to p1 (its length runs along the line), cross-section w x d; taper narrows the p1 end
    ((0.2, 0.2) = a spike). base: a frame the two points are given in (wing plane, jaw)."""
    k = SC[1] if (SC and base is None) else 1
    p0, p1 = (_sc(p0), _sc(p1)) if base is None else (Vector(p0), Vector(p1))
    dv = p1 - p0
    q = dv.to_track_quat("Z", "Y").to_matrix().to_4x4()
    M = (base or I4) @ Matrix.Translation((p0 + p1) / 2) @ q @ R("Z", roll)
    _put(tg, (w * k, d * k, dv.length), M, col, kind, taper)
    if mirror:
        rig.box(tg, (w * k, d * k, dv.length), S @ M @ S, col, kind, taper=taper)


def frame_of(p0, p1):
    """The frame of a straight limb segment from p0 to p1 in the creature's side plane: local z along the
    segment, local x sideways. Give it to rig.bone / rig.piece (through mf) so the studs follow the bone."""
    z = (Vector(p1) - Vector(p0)).normalized()
    if abs(z.x) > 0.95:  # a segment pointing sideways (spider legs, spread arms): keep local x near world up
        up = Vector((0, 0, 1))
        y = z.cross(up).normalized()
        x = y.cross(z)
        return Matrix((x, y, z)).transposed().to_4x4()
    y = z.cross(Vector((1, 0, 0))).normalized()
    x = y.cross(z)
    return Matrix((x, y, z)).transposed().to_4x4()


def lbox(tg, base, x, y, z, w, d, h, col, kind="studs", taper=None):
    """A box in a segment's own coordinates: base = Matrix.Translation(p0) @ frame_of(p0, p1); z runs from p0
    along the segment. SC (the enlarge-about-a-point scale) is NOT applied here, nor to bone pivots: pass points
    through _sc() yourself when a scaled part (a head drawn bigger) has lbox pieces or child bones (jaw, ears)."""
    e = rng.uniform(0.0, 0.04)
    _put(tg, (w + e, d + e, h + e), base @ T(x, y, z), col, kind, taper)


def inside(poly, p):
    """Point in a 2D polygon (membranes, fins, manes laid out on a grid)."""
    c = False
    n = len(poly)
    for i in range(n):
        a, b = poly[i], poly[(i + 1) % n]
        if (a[1] > p[1]) != (b[1] > p[1]) and p[0] < (b[0] - a[0]) * (p[1] - a[1]) / (b[1] - a[1]) + a[0]:
            c = not c
    return c


def edge_dist(pts, p):
    """Distance from a 2D point to a polyline (for tearing or lightening plates near an edge)."""
    best = 1e9
    P = Vector((p[0], p[1]))
    for i in range(len(pts) - 1):
        a, b = Vector(pts[i]), Vector(pts[i + 1])
        ab = b - a
        t = max(0, min(1, (P - a).dot(ab) / max(ab.length_squared, 1e-9)))
        best = min(best, (a + ab * t - P).length)
    return best


# ---------------------------------------------------------------- checks to run before every upload
def report(objs):
    """Size in studs (x = width, y = length, z = height), counts by surface kind, triangles. `ground` is the lowest
    point: within 0.05 of 0 is fine (the random oversize of a claw tip); more means the creature floats or sinks."""
    lo, hi = [1e9] * 3, [-1e9] * 3
    kinds, tris = {}, 0
    for o in objs:
        kinds[o["kind"]] = kinds.get(o["kind"], 0) + 1
        tris += sum(len(p.vertices) - 2 for p in o.data.polygons)
        for v in o.data.vertices:
            w = o.matrix_world @ v.co
            for i in range(3):
                lo[i], hi[i] = min(lo[i], w[i]), max(hi[i], w[i])
    out = dict(width=round(hi[0] - lo[0], 1), length=round(hi[1] - lo[1], 1), height=round(hi[2] - lo[2], 1),
               ground=round(lo[2], 2), meshes=len(objs), kinds=kinds, tris=tris, boxes=rig.count if rig else None)
    print(out)
    return out


def walk_clearance(objs, chain_a, chain_b, swing=28):
    """Do two legs hit each other at the walk's extremes? chain_a / chain_b: lists of piece names that swing with
    each hip, the first one being the hip bone (e.g. ["LegFL", "ShinFL", "MetaFL", "FootFL"]). The shared walks
    swing a leg `swing` degrees each way about its hip while the other leg of the pair swings the opposite way.
    Returns the overlapping pairs (bounding boxes; empty list = clear). Run it for both sides: the random
    oversize in box() makes left and right differ by a few hundredths, so overlaps under 0.1 are ignored.
    It only swings the hips: the shin fold and the body's roll are not modelled, so still watch the walk."""
    def boxes(chain, deg):
        obs = [o for o in objs if o["piece"] in chain]
        hip = Vector(next(o for o in obs if o["piece"] == chain[0])["pivot"])
        Rm = Matrix.Translation(hip) @ Matrix.Rotation(math.radians(deg), 4, "X") @ Matrix.Translation(-hip)
        res = []
        for o in obs:
            ws = [Rm @ (o.matrix_world @ v.co) for v in o.data.vertices]
            res.append((o.name, [min(w[i] for w in ws) for i in range(3)], [max(w[i] for w in ws) for i in range(3)]))
        return res
    hits = []
    for sign in (1, -1):
        for (na, alo, ahi) in boxes(chain_a, swing * sign):
            for (nb, blo, bhi) in boxes(chain_b, -swing * sign):
                ov = [min(ahi[i], bhi[i]) - max(alo[i], blo[i]) for i in range(3)]
                if min(ov) > 0.1:
                    hits.append((na, nb, round(min(ov), 2)))
    print("walk_clearance:", hits or "clear")
    return hits


def ground_check(objs, chain, angles=(-28, -14, 14, 28)):
    """Lowest point of a leg chain at each hip angle, in studs (negative = through the ground). chain: piece
    names swinging with the hip, the hip bone first. A positive angle swings the foot BACK, a negative one forward.
    Use the angles the archetype's walk reaches (Quadruped: -28 and 28; Biped: -26 forward and 10 back). A long foot swung back dips its toe: shorten the foot or accept a
    small dip (0.6 studs on a 26-stud creature was accepted)."""
    obs = [o for o in objs if o["piece"] in chain]
    hip = Vector(next(o for o in obs if o["piece"] == chain[0])["pivot"])
    out = {}
    for a in angles:
        Rm = Matrix.Translation(hip) @ Matrix.Rotation(math.radians(a), 4, "X") @ Matrix.Translation(-hip)
        out[a] = round(min((Rm @ (o.matrix_world @ v.co)).z for o in obs for v in o.data.vertices), 2)
    print("ground_check", chain[0], out)
    return out


def show_only(name=None):
    """Every creature is built at the origin, so in a .blend that holds several they sit inside each other.
    show_only("Wolf_Parts") hides the other *_Parts collections (their eye in the outliner, objects untouched);
    show_only() shows them all again. Put the file back the way you found it when you finish."""
    def walk(lc):
        for ch in lc.children:
            if ch.name.endswith("_Parts"):
                ch.hide_viewport = name is not None and ch.name != name
            walk(ch)
    walk(bpy.context.view_layer.layer_collection)


def render_sheet(objs, path, size=640, views=((-35, 12), (0, 5), (-145, 15), (-90, 5))):
    """Save ONE PNG with the creature from several sides, on disk, so it can be shown to the owner (the `look`
    tool's images are not files). Default views: 3/4 front, front, 3/4 back, side. Each view is (azimuth,
    elevation) in degrees: azimuth 0 looks at the creature's front, -90 at its right side, 90 at its left, 180 at
    its back. Flat vertex colours: no studs, no glow, so it shows shape and palette only. Renders only `objs`
    whatever else the file holds, and puts back everything it changes."""
    import os
    import numpy as np
    sc = bpy.context.scene
    keep = set(objs)
    hidden = [(o, o.hide_render) for o in bpy.data.objects]
    for o in bpy.data.objects:
        o.hide_render = o not in keep
    pts = [o.matrix_world @ v.co for o in objs for v in o.data.vertices]
    lo = Vector([min(p[i] for p in pts) for i in range(3)])
    hi = Vector([max(p[i] for p in pts) for i in range(3)])
    mid, rad = (lo + hi) / 2, (hi - lo).length / 2
    cam_data = bpy.data.cameras.new("_sheet_cam")
    cam_data.type, cam_data.ortho_scale, cam_data.clip_end = "ORTHO", rad * 2.15, rad * 20
    cam = bpy.data.objects.new("_sheet_cam", cam_data)
    sc.collection.objects.link(cam)
    r, sh = sc.render, sc.display.shading
    saved = (sc.camera, r.engine, r.resolution_x, r.resolution_y, r.resolution_percentage, r.filepath,
             r.film_transparent, r.image_settings.file_format, sh.light, sh.color_type, sh.show_shadows,
             sh.show_cavity, sh.show_object_outline)
    tiles = []
    try:
        sc.camera = cam
        r.engine = "BLENDER_WORKBENCH"
        r.resolution_x = r.resolution_y = size
        r.resolution_percentage, r.film_transparent = 100, False
        r.image_settings.file_format = "PNG"
        sh.light, sh.color_type, sh.show_shadows, sh.show_cavity, sh.show_object_outline = "STUDIO", "VERTEX", False, True, False
        for i, (az, el) in enumerate(views):
            a, e = math.radians(az), math.radians(el)
            d = Vector((math.sin(a) * math.cos(e), -math.cos(a) * math.cos(e), math.sin(e)))  # target -> eye
            cam.matrix_world = Matrix.Translation(mid + d * rad * 6) @ d.to_track_quat("Z", "Y").to_matrix().to_4x4()
            r.filepath = path[:-4] + "_tile%d.png" % i
            bpy.ops.render.render(write_still=True)
            img = bpy.data.images.load(r.filepath)
            tiles.append(np.array(img.pixels[:], dtype=np.float32).reshape(size, size, 4))
            bpy.data.images.remove(img)
            os.remove(r.filepath)
    finally:
        (sc.camera, r.engine, r.resolution_x, r.resolution_y, r.resolution_percentage, r.filepath,
         r.film_transparent, r.image_settings.file_format, sh.light, sh.color_type, sh.show_shadows,
         sh.show_cavity, sh.show_object_outline) = saved
        bpy.data.objects.remove(cam)
        bpy.data.cameras.remove(cam_data)
        for o, h in hidden:
            o.hide_render = h
    cols = 2 if len(tiles) > 1 else 1
    rows = (len(tiles) + cols - 1) // cols
    sheet = np.full((rows * size, cols * size, 4), (0.07, 0.07, 0.07, 1.0), dtype=np.float32)
    for i, t in enumerate(tiles):
        rr, cc = rows - 1 - i // cols, i % cols  # image rows run bottom-up
        sheet[rr * size:(rr + 1) * size, cc * size:(cc + 1) * size] = t
    out = bpy.data.images.new("_sheet", cols * size, rows * size)
    out.pixels = sheet.ravel()
    out.filepath_raw, out.file_format = path, "PNG"
    out.save()
    bpy.data.images.remove(out)
    return path


# ---------------------------------------------------------------- surfaces that are not bone or slabs
def shell(tg, inside_fn, G, colour_fn, lo, hi, skip_fn=None, core=None, jitter=0.08):
    """A round mass (a fleshy body, a wool body, an abdomen) as a voxel shell: cubes of size G on a grid, kept
    only where inside_fn(x, f, z) is true and a neighbour is not (the surface). lo / hi: (x, f, z) corners of
    the region to scan. skip_fn(x, f, z) True leaves a hole (a wound, a gap showing ribs). colour_fn(x, f, z)
    returns the colour: put rot patches and markings HERE, not as thin plates added on top (those read as
    stickers). core: a colour for a dark box inside, seen through the holes; it is sized from the kept cells and
    shrunk, because a core larger than the shell pokes out as a dark slab. G about 0.3 on an 8-stud creature
    (0.36 read as a box)."""
    cells = []
    nx, nf, nz = (int(round((hi[i] - lo[i]) / G)) for i in range(3))
    for i in range(nx + 1):
        for j in range(nf + 1):
            for k in range(nz + 1):
                x, f, z = lo[0] + i * G, lo[1] + j * G, lo[2] + k * G
                if not inside_fn(x, f, z):
                    continue
                if all(inside_fn(x + dx, f + df, z + dz) for (dx, df, dz) in
                       ((G, 0, 0), (-G, 0, 0), (0, G, 0), (0, -G, 0), (0, 0, G), (0, 0, -G))):
                    continue
                cells.append((x, f, z))
                if skip_fn and skip_fn(x, f, z):
                    continue
                e = rng.uniform(0.0, jitter)
                box(tg, x, f, z, G + e, G + e, G + rng.uniform(0.0, jitter), colour_fn(x, f, z))
    if core and cells:
        mn = [min(c[i] for c in cells) for i in range(3)]
        mx = [max(c[i] for c in cells) for i in range(3)]
        k = 0.58  # a box this fraction of the shell's extent stays inside an ellipsoid-like shape
        box(tg, (mn[0] + mx[0]) / 2, (mn[1] + mx[1]) / 2, (mn[2] + mx[2]) / 2,
            (mx[0] - mn[0]) * k, (mx[1] - mn[1]) * k, (mx[2] - mn[2]) * k, core)
    return cells


def ring(tg, f, z, radius, count, plate, colour_fn, start=0.0, sweep=360.0, proud=0.0):
    """Plates in a ring round the creature's long axis at forward position f, centred at height z: a collar, a
    bracelet on an upright limb, a band. plate = (along the ring, along the body, thickness). colour_fn(angle in
    degrees, 0 = the creature's left, 90 = top). Hard bands only: this is not cloth (see ribbon)."""
    for i in range(count):
        deg = start + sweep * i / count
        a = math.radians(deg)
        r = radius + (proud if i % 2 else 0.0)
        box(tg, r * math.cos(a), f, z + r * math.sin(a), plate[0], plate[1], plate[2], colour_fn(deg), rot=R("Y", -(deg + 90)))


def tuft(tg, x, f, z, n, length, colour_fn, w=0.2, d=0.22, t=0.5, step=None, mirror=False):
    """A ragged clump of fur or feathers hanging from (x, f, z): n plates side by side along the body, uneven
    lengths, darker tips. colour_fn(t) is the creature's fur ramp. Keep the fur ramp close to the body's hue: a
    neutral grey fur read as dirt."""
    step = step or w * 0.85
    for i in range(n):
        L = length * rng.uniform(0.55, 1.0)
        ff = f + (i - (n - 1) / 2) * step
        box(tg, x, ff, z - L / 2, d, w, L, colour_fn(t + rng.uniform(-0.15, 0.15)), mirror=mirror)
        box(tg, x * 1.02 if x else 0, ff, z - L + 0.06, d * 0.9, w * 0.8, 0.14, colour_fn(t - 0.3), mirror=mirror)


def ribbon(tg, pts, nrms, width, thick, cols, kind="smooth"):
    """A continuous band following a line of points on a surface (a strap, a belt, a bandage, a fabric tail): one
    quad strip with thickness, no seams, written straight into the bone's mesh. pts: Vectors along the band;
    nrms: the surface normal at each point; cols: one colour per point. This is the only non-box primitive.
    Use FEW points: one per corner of the body's cross-section gives long flat facets that share their end faces
    (blocky, no corners poking out), which is what the owner accepted. Many points make a smooth strip, which was
    rejected: it leaves the stud style. For a closed turn repeat the first point at the end and put that seam
    underneath. A whole bandage turn is wrap(); the recipe is in references/surfaces.md."""
    if len(pts) < 2:
        return
    g = rig.bones[tg]["geo"].setdefault(kind, Geo())
    inv = rig.bones[tg]["frame"].inverted()
    base = len(g.verts)
    m = len(pts)
    for i in range(m):
        tdir = (pts[min(i + 1, m - 1)] - pts[max(i - 1, 0)]).normalized()
        side = nrms[i].cross(tdir).normalized()
        up = tdir.cross(side).normalized()
        q = pts[i]
        for c in (q + side * width / 2 + up * thick / 2, q - side * width / 2 + up * thick / 2,
                  q - side * width / 2 - up * thick / 2, q + side * width / 2 - up * thick / 2):
            g.verts.append((inv @ c)[:])
    def face(idx, col):
        g.faces.append(tuple(base + j for j in idx))
        for _ in idx:
            g.uvs.append((0.0, 0.0))
            g.cols.append(hexrgb(col))
    for i in range(m - 1):
        for k in range(4):
            face((i * 4 + k, i * 4 + (k + 1) % 4, (i + 1) * 4 + (k + 1) % 4, (i + 1) * 4 + k), cols[i])
    face((3, 2, 1, 0), cols[0])
    face(((m - 1) * 4, (m - 1) * 4 + 1, (m - 1) * 4 + 2, (m - 1) * 4 + 3), cols[-1])
    rig.count += 1


ROUND = [15 + 30 * i for i in range(12)]  # wrap(): a round section, twelve facets to a turn
BOXY = [-32, 32, 58, 122, 148, 212, 238, 302]  # a boxy section: one long facet per face, a short one per corner


def wrap(tg, f0, cz, rx, rz, th, ps, width, colour_fn, off=0.06, angs=ROUND, sq=1.0, thick=0.12, a_skip=None,
         kind="smooth", flat=False):
    """One whole turn of bandage (or a strap, a belt) round a body section centred at forward f0, height cz,
    with radii rx (sideways) and rz (up). The turn is a plane tilted th degrees about the sideways axis and ps
    about the vertical one, cut with the surface: tilt is what makes bands read as wrapping, and two turns
    tilted opposite ways cross in an X. Corners sit on the surface + off, the facets are mitred (one ribbon).
    colour_fn(angle) -> colour: keep ONE tone for the whole turn (at most a slight shade by angle); all contrast
    goes across turns (tone per turn, a step in off per turn, a dark gap between). a_skip(angle) True tears the
    band away there and leaves a narrow darker stub at each cut (a clean cut reads as a missing part).
    flat=True: the turn lies in the sideways-forward plane (a headband seen from the front; a turn in the plane
    you look along shows only its edge). sq < 1 squares the section. Honours SC.
    Give a merged creature merge="keep_smooth" so the cloth keeps its own smooth mesh."""
    c = V(0, f0, cz)
    if SC:
        c = _sc(c)
        rx, rz, off, width, thick = rx * SC[1], rz * SC[1], off * SC[1], width * SC[1], thick * SC[1]
    U = Vector((1, 0, 0))
    if flat:
        W, N = Vector((0, -1, 0)), Vector((0, 0, 1))
        nrm = (R("Y", ps) @ R("X", th)).to_3x3() @ N
    else:
        W, N = Vector((0, 0, 1)), Vector((0, 1, 0))
        nrm = (R("Z", ps) @ R("X", th)).to_3x3() @ N
    pts, nr = [], []
    for a in angs:
        r = math.radians(a)
        cs, sn = math.cos(r), math.sin(r)
        d = U * ((rx + off) * math.copysign(abs(cs) ** sq, cs)) + W * ((rz + off) * math.copysign(abs(sn) ** sq, sn))
        pts.append(c + d - N * (nrm.dot(d) / nrm.dot(N)))
        nr.append(d.normalized())
    m = len(angs)
    am = [((angs[i] + ((angs[(i + 1) % m] - angs[i]) % 360) / 2) + 180) % 360 - 180 for i in range(m)]
    gone = [bool(a_skip and a_skip(am[i])) for i in range(m)]
    tone = [colour_fn(am[i]) for i in range(m)]
    if not any(gone):
        s0 = min(range(m), key=lambda i: (-pts[i].y if flat else pts[i].z))  # the seam goes underneath / behind
        idx = [(s0 + j) % m for j in range(m + 1)]
        ribbon(tg, [pts[i] for i in idx], [nr[i] for i in idx], width, thick, [tone[i] for i in idx], kind)
        return
    g0 = next(i for i in range(m) if gone[i])
    run = []
    for j in range(1, m + 1):
        i = (g0 + j) % m
        if not gone[i]:
            run.append(i)
        if run and (gone[i] or j == m):
            idx = run + [(run[-1] + 1) % m]
            ribbon(tg, [pts[q] for q in idx], [nr[q] for q in idx], width, thick, [tone[q] for q in idx], kind)
            run = []
    for i in range(m):  # frayed stubs at the cuts
        if not gone[i]:
            continue
        p0, p1 = pts[i], pts[(i + 1) % m]
        d = p1 - p0
        k = min(0.45, 0.34 / max(d.length, 0.01))
        cc = lerp_hex(tone[i], "000000", 0.25)
        if not gone[i - 1]:
            ribbon(tg, [p0, p0 + d * k], [nr[i], nr[i]], width * 0.5, thick * 0.8, [cc, cc], kind)
        if not gone[(i + 1) % m]:
            ribbon(tg, [p1 - d * k, p1], [nr[(i + 1) % m]] * 2, width * 0.5, thick * 0.8, [cc, cc], kind)


# ---------------------------------------------------------------- helpers moved here from removed examples
# (shared copy: these were written inside two creature scripts of the original game; moved so the rules that name
# them still have code to point at. Same code, made independent of those scripts' globals.)
def grid_shell(tg, inside_fn, colour_fn, lo, hi, skip_fn=None, off=(0.0, 0.0, 0.0), G=0.5):
    """Voxel shell on a grid of G (offset off): a cube on every grid point inside the body whose six neighbours
    are not all inside. inside_fn(x, f, z) -> bool is the body's shape; colour_fn(x, f, z) -> hex.
    Returns (built cells, all surface cells incl. holes skipped by skip_fn). Place parts that sit on the shell
    from the BUILT cells with top_of / side_of / front_of / back_of, never from inside_fn: a shell's real faces
    are up to one cell off its formula."""
    NB = ((G, 0, 0), (-G, 0, 0), (0, G, 0), (0, -G, 0), (0, 0, G), (0, 0, -G))
    built, surf = [], []
    r = [(int(math.floor((lo[i] - off[i]) / G)), int(math.ceil((hi[i] - off[i]) / G))) for i in range(3)]
    for i in range(r[0][0], r[0][1] + 1):
        for j in range(r[1][0], r[1][1] + 1):
            for k in range(r[2][0], r[2][1] + 1):
                x, f, z = off[0] + i * G, off[1] + j * G, off[2] + k * G
                if not inside_fn(x, f, z):
                    continue
                if all(inside_fn(x + a, f + b, z + c) for (a, b, c) in NB):
                    continue
                surf.append((x, f, z))
                if skip_fn and skip_fn(x, f, z):
                    continue
                e = rng.uniform(0.0, 0.07)
                box(tg, x, f, z, G + e, G + e, G + rng.uniform(0.0, 0.07), colour_fn(x, f, z))
                built.append((x, f, z))
    return built, surf


def top_of(cells, x, f, hw=0.12, hl=0.12, G=0.5):
    """Height of the top face of the built cells above (x, f), or None."""
    zs = [c[2] for c in cells if abs(c[0] - x) < G / 2 + hw and abs(c[1] - f) < G / 2 + hl]
    return max(zs) + G / 2 if zs else None


def front_of(cells, x, z, hw=0.12, hh=0.12, G=0.5):
    """f of the front face of the built cells at (x, z), or None."""
    fs = [c[1] for c in cells if abs(c[0] - x) < G / 2 + hw and abs(c[2] - z) < G / 2 + hh]
    return max(fs) + G / 2 if fs else None


def back_of(cells, x, z, hw=0.12, hh=0.12, G=0.5):
    """f of the back face of the built cells at (x, z), or None."""
    fs = [c[1] for c in cells if abs(c[0] - x) < G / 2 + hw and abs(c[2] - z) < G / 2 + hh]
    return min(fs) - G / 2 if fs else None


def side_of(cells, f, z, s, hl=0.12, hh=0.12, G=0.5):
    """x of the outer side face of the built cells at (f, z) on side s (+1 = the creature's left), or None."""
    xs = [c[0] for c in cells if abs(c[1] - f) < G / 2 + hl and abs(c[2] - z) < G / 2 + hh]
    if not xs:
        return None
    return (max(xs) + G / 2) if s > 0 else (min(xs) - G / 2)


def _bvh(obs, Mx=None, keep=None):
    from mathutils.bvhtree import BVHTree
    vs, ps = [], []
    for o in obs:
        mw = (Mx @ o.matrix_world) if Mx else o.matrix_world
        base = len(vs)
        vs += [mw @ v.co for v in o.data.vertices]
        for p in o.data.polygons:
            if keep is None or all(keep(o.matrix_world @ o.data.vertices[i].co) for i in p.vertices):
                ps.append([base + i for i in p.vertices])
    return BVHTree.FromPolygons(vs, ps), [vs[i] for p in ps for i in p]


def arm_swing(objs, side, deg=22, near=1.8,
              others=("Body", "Neck", "Head", "Jaw", "LegL", "LegR", "ShinL", "ShinR")):
    """Biped arm check: turn every object of bone "Arm<side>" by -deg and +deg about the arm's pivot (sideways
    axis, the walk's arm swing; use 150 / 50 for an overhead attack) and report, for each angle, the number of
    overlapping triangles with the other bones and the smallest gap. Parts within `near` studs of the shoulder
    are ignored (they overlap the body by design)."""
    arm_o = [o for o in objs if o["bone"] == "Arm" + side]
    oth = [o for o in objs if o["bone"] in others]
    Sp = Vector(arm_o[0]["pivot"])
    tO, _ = _bvh(oth)
    out = {}
    for a in (-deg, deg):
        Rm = Matrix.Translation(Sp) @ R("X", a) @ Matrix.Translation(-Sp)
        tA, vA = _bvh(arm_o, Rm, keep=lambda v: (v - Sp).length > near)
        hits = len(tA.overlap(tO))
        dmin = min(tO.find_nearest(v)[3] for v in vA)
        out[a] = (hits, round(dmin, 2))
    print("arm_swing", side, "(overlapping tris, smallest gap) beyond", near, "from the shoulder:", out)
    return out
