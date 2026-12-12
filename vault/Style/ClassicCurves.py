# ClassicCurves: Blender generator for curved classic-stud pieces (arches, barrel roofs, domes, round walls /
# towers, curved paths). Run inside Blender (Blender MCP execute_blender_code):
#   exec(open(r"<vault>\Style\ClassicCurves.py").read())
#   k = CurveKit("Gate")                      # collection name, no underscores (it becomes the name prefix)
#   k.arch("Arch", span=8, thick=2, depth=3, leg=5, at=(0, 0, 0))
#   k.done(); export_fbx("Gate", r"<folder>\Gate.fbx")
# Units: 1 Blender unit = 1 stud, Z up, front -Y. Every piece is built from separate blocks; `tones` is a list of
# (MaterialVariant, "RRGGBB"); blocks alternate tones, and every tone after the first sits PROUD studs proud and
# overlaps its neighbours, so seams never meet edge to edge (no cracks, no coplanar faces, reads as separate stones).
# One object per (name, tone), named <Coll>_<Name>[2,3..]__<Variant>__<RRGGBB>; in Studio K.prepMesh(model, at)
# applies variants and colours from those names. Same name used twice = merged into one MeshPart (keep < 20k tris).
import bpy, bmesh, math
from mathutils import Vector, Matrix

PROUD = 0.06          # how far later tones stand out
NUDGE = 0.04          # overlap of a proud block into its neighbours

def _srgb(h):
    c = [int(h[i:i + 2], 16) / 255 for i in (0, 2, 4)]
    return [x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in c]

def _M(at, rot):
    return Matrix.Translation(Vector(at)) @ Matrix.Rotation(math.radians(rot), 4, "Z")

def _hexa(bm, P, M):
    """Closed block from 8 local points: P[0..3] one end quad, P[4..7] the other end in the same order."""
    v = [bm.verts.new(M @ Vector(p)) for p in P]
    for f in ((0, 1, 2, 3), (7, 6, 5, 4), (0, 4, 5, 1), (1, 5, 6, 2), (2, 6, 7, 3), (3, 7, 4, 0)):
        bm.faces.new([v[i] for i in f])

def _catmull(ctrl, k=8):
    P = [Vector((p[0], p[1], 0)) for p in ctrl]
    if len(P) < 3: return P
    P = [2 * P[0] - P[1]] + P + [2 * P[-1] - P[-2]]
    out = []
    for i in range(1, len(P) - 2):
        p0, p1, p2, p3 = P[i - 1], P[i], P[i + 1], P[i + 2]
        for s in range(k):
            t = s / k
            out.append(0.5 * ((2 * p1) + (-p0 + p2) * t + (2 * p0 - 5 * p1 + 4 * p2 - p3) * t * t + (-p0 + 3 * p1 - 3 * p2 + p3) * t ** 3))
    out.append(P[-2]); return out


class CurveKit:
    def __init__(self, coll, clear=True):
        assert "_" not in coll, "collection name must not contain '_'"
        self.coll = bpy.data.collections.get(coll) or bpy.data.collections.new(coll)
        if self.coll.name not in [c.name for c in bpy.context.scene.collection.children_recursive]:
            bpy.context.scene.collection.children.link(self.coll)
        if clear:
            for o in list(self.coll.objects):
                me = o.data; bpy.data.objects.remove(o); bpy.data.meshes.remove(me)
        self.parts = {}                       # (name, tone index, variant, hex) -> bmesh

    def _bm(self, name, tones, t):
        v, h = tones[t % len(tones)]
        key = (name, t % len(tones), v, h.upper())
        if key not in self.parts: self.parts[key] = bmesh.new()
        return self.parts[key]

    # ---------- arch / barrel roof ----------
    def arch(self, name, span, thick, depth, leg=0.0, seg=None, split=1, course=1.6, at=(0, 0, 0), rot=0,
             tones=(("Inlet", "C4BEAE"), ("Inlet", "99937F"))):
        """Semicircle arch in the XZ plane, depth along Y, springing at z=leg, legs down to z=0.
        span = inner width, thick = radial thickness, seg = blocks on the arc (default ~1.6 studs each),
        split = blocks along the depth (roof tiles), course = leg block height."""
        M = _M(at, rot); r0 = span / 2; r1 = r0 + thick
        seg = seg or max(5, round(math.pi * (r0 + thick / 2) / 1.6))
        for j in range(split):
            y0 = -depth / 2 + depth * j / split; y1 = -depth / 2 + depth * (j + 1) / split
            for k in range(seg):
                t = (k + j) % len(tones); e = PROUD if t else 0.0; d = (NUDGE / max(r0, 0.5)) if t else 0.0
                a0 = math.pi * k / seg - d; a1 = math.pi * (k + 1) / seg + d
                ri, ro = r0 - e, r1 + e
                pts = lambda a, y: [(math.cos(a) * ri, y, leg + math.sin(a) * ri), (math.cos(a) * ro, y, leg + math.sin(a) * ro)]
                A = pts(a0, y0 - e) + pts(a1, y0 - e)[::-1]; B = pts(a0, y1 + e) + pts(a1, y1 + e)[::-1]
                _hexa(self._bm(name, tones, t), A + B, M)
            if leg > 0:
                n = max(1, round(leg / course))
                for s in (1, -1):
                    for c in range(n):
                        t = (c + j + (1 if s < 0 else 0)) % len(tones); e = PROUD if t else 0.0
                        z0 = leg * c / n - (NUDGE if t and c else 0); z1 = leg * (c + 1) / n + (NUDGE if t else 0)
                        x0, x1 = sorted((s * (r0 - e), s * (r1 + e)))
                        Y0, Y1 = y0 - e, y1 + e
                        _hexa(self._bm(name, tones, t), [(x0, Y0, z0), (x1, Y0, z0), (x1, Y1, z0), (x0, Y1, z0),
                                                         (x0, Y0, z1), (x1, Y0, z1), (x1, Y1, z1), (x0, Y1, z1)], M)

    def barrel_roof(self, name, span, length, thick=0.7, tiles=3, at=(0, 0, 0), rot=0,
                    tones=(("Studs", "DB3B3B"), ("Studs", "C23030"))):
        """Half-cylinder roof along Y springing at at.z; span = inner width, tiles = rows along the length."""
        self.arch(name, span, thick, length, leg=0.0, split=tiles, at=at, rot=rot, tones=tones)

    # ---------- dome ----------
    def dome(self, name, radius, thick=0.8, bands=4, lon=16, checker=True, at=(0, 0, 0), rot=0,
             tones=(("Studs", "4073D9"), ("Studs", "3563C0"))):
        """Hemisphere of blocks (bands x lon) on z=at.z, closed by a cap; outer radius = radius."""
        M = _M(at, rot); r1 = radius; r0 = radius - thick
        top = 90.0 * bands / (bands + 1)          # last band ends here, the cap closes the rest
        P = lambda r, la, lo: (r * math.cos(math.radians(la)) * math.cos(math.radians(lo)),
                               r * math.cos(math.radians(la)) * math.sin(math.radians(lo)), r * math.sin(math.radians(la)))
        for b in range(bands):
            for j in range(lon):
                t = (b + (j if checker else 0)) % len(tones); e = PROUD if t else 0.0; d = 0.6 if t else 0.0
                la0 = top * b / bands - (d if b else 0); la1 = top * (b + 1) / bands + d
                lo0 = 360 * j / lon - d; lo1 = 360 * (j + 1) / lon + d
                ro, ri = r1 + e, r0 - e
                A = [P(ro, la0, lo0), P(ro, la1, lo0), P(ri, la1, lo0), P(ri, la0, lo0)]
                B = [P(ro, la0, lo1), P(ro, la1, lo1), P(ri, la1, lo1), P(ri, la0, lo1)]
                _hexa(self._bm(name, tones, t), A + B, M)
        bm = self._bm(name, tones, bands % len(tones)); e = PROUD if bands % len(tones) else 0.0
        o = [bm.verts.new(M @ Vector(P(r1 + e, top - 0.6, 360 * j / lon))) for j in range(lon)]
        i = [bm.verts.new(M @ Vector(P(r0 - e, top - 0.6, 360 * j / lon))) for j in range(lon)]
        ao = bm.verts.new(M @ Vector((0, 0, r1 + e))); ai = bm.verts.new(M @ Vector((0, 0, r0 - e)))
        for j in range(lon):
            k = (j + 1) % lon
            bm.faces.new((o[j], o[k], ao)); bm.faces.new((i[k], i[j], ai)); bm.faces.new((o[j], i[j], i[k], o[k]))

    # ---------- round wall / tower ----------
    def round_wall(self, name, radius, thick, height, a0=0.0, a1=360.0, block=3.0, course=1.5, merlons=False,
                   at=(0, 0, 0), rot=0, tones=(("Inlet", "C4BEAE"), ("Inlet", "99937F"))):
        """Curved wall on a circle (radius = centreline), angles in degrees from +X counter-clockwise.
        Brick bond: odd courses shift half a block. merlons=True adds battlements on every other top block."""
        M = _M(at, rot); ri0, ro0 = radius - thick / 2, radius + thick / 2
        full = abs((a1 - a0) % 360) < 1e-6 and a1 != a0
        n = max(3, round(math.radians(a1 - a0) * radius / block)); step = (a1 - a0) / n
        nc = max(1, round(height / course))
        def blk(t, b0, b1, z0, z1, e=None):
            if e is None: e = PROUD if t else 0.0
            d = math.degrees(NUDGE / radius) if e > 0 else 0.0
            b0 -= d; b1 += d; ri, ro = ri0 - e, ro0 + e
            Q = lambda a, z: [(math.cos(math.radians(a)) * ri, math.sin(math.radians(a)) * ri, z), (math.cos(math.radians(a)) * ro, math.sin(math.radians(a)) * ro, z)]
            A = Q(b0, z0) + Q(b0, z1)[::-1]; B = Q(b1, z0) + Q(b1, z1)[::-1]
            _hexa(self._bm(name, tones, t), A + B, M)
        for c in range(nc):
            off = step / 2 if c % 2 else 0.0
            z0 = height * c / nc; z1 = height * (c + 1) / nc
            edges = [a0 + off + step * i for i in range(n + 1)]
            if not full and off:
                edges = [a0] + [x for x in edges if a0 < x < a1] + [a1]
            for i in range(len(edges) - 1):
                t = (c + i) % len(tones)
                blk(t, edges[i], edges[i + 1], z0 - (NUDGE if t and c else 0), z1 + (NUDGE if t else 0))
        if merlons:
            for i in range(0, n, 2):
                b0 = a0 + step * i + step * 0.15; b1 = a0 + step * (i + 1) - step * 0.15
                t = 1 % len(tones)   # merlons: proud tone, or inset 0.1 when there is only one tone
                blk(t, b0, b1, height - NUDGE, height + course * 0.8, e=PROUD if t else -0.1)

    # ---------- curved path ----------
    def path(self, name, ctrl, width=3.0, thick=0.3, slab=3.0, curb=0.0, curb_w=0.6, at=(0, 0, 0), rot=0,
             tones=(("Inlet", "E8CF85"), ("Inlet", "D9BE72")), curb_tones=(("Inlet", "A8A49A"),)):
        """Path along 2D control points (x, y), Catmull-Rom smoothed; slabs of ~`slab` studs alternate tones.
        curb > 0 adds kerbs that stand `curb` studs above the path on both sides."""
        M = _M(at, rot); pts = _catmull(ctrl)
        L = [0.0]
        for a, b in zip(pts, pts[1:]): L.append(L[-1] + (b - a).length)
        ns = max(1, round(L[-1] / slab)); cuts = [L[-1] * s / ns for s in range(ns + 1)]
        newp = [pts[0]]                       # insert the slab cut points so slabs meet exactly
        for i in range(1, len(pts)):
            for c in cuts[1:-1]:
                if L[i - 1] + 1e-4 < c < L[i] - 1e-4: newp.append(pts[i - 1].lerp(pts[i], (c - L[i - 1]) / (L[i] - L[i - 1])))
            newp.append(pts[i])
        pts = newp; L = [0.0]
        for a, b in zip(pts, pts[1:]): L.append(L[-1] + (b - a).length)
        nrm = []
        for i in range(len(pts)):
            d = (pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]).normalized(); nrm.append(Vector((-d.y, d.x, 0)))
        def strip(bm, idx, off, hw, z0, z1, ext=0.0):
            rings = []
            for k in idx:
                p, n = pts[k] + nrm[k] * off, nrm[k]
                rings.append([p + n * hw + Vector((0, 0, z0)), p - n * hw + Vector((0, 0, z0)), p - n * hw + Vector((0, 0, z1)), p + n * hw + Vector((0, 0, z1))])
            if ext:   # extend both ends along the tangent so proud slabs overlap their neighbours
                for r, k, s in ((rings[0], idx[0], -1), (rings[-1], idx[-1], 1)):
                    tg = (pts[min(k + 1, len(pts) - 1)] - pts[max(k - 1, 0)]).normalized() * ext * s
                    for q in range(4): r[q] = r[q] + tg
            V = [[bm.verts.new(M @ q) for q in r] for r in rings]
            for a, b in zip(V, V[1:]):
                for q in range(4): bm.faces.new((a[q], a[(q + 1) % 4], b[(q + 1) % 4], b[q]))
            bm.faces.new(V[0][::-1]); bm.faces.new(V[-1])
        for s in range(ns):
            idx = [i for i, l in enumerate(L) if cuts[s] - 1e-3 <= l <= cuts[s + 1] + 1e-3]
            if len(idx) < 2: continue
            t = s % len(tones); e = PROUD if t else 0.0
            strip(self._bm(name, tones, t), idx, 0.0, width / 2 + e - (curb_w if curb else 0) * 0.5, -0.02 if t else 0.0, thick + (0.04 if t else 0), ext=NUDGE if t else 0.0)
        if curb:
            for side in (1, -1):
                strip(self._bm(name + "Curb", curb_tones, 0), list(range(len(pts))), side * (width / 2 - curb_w / 2), curb_w / 2, 0.0, thick + curb)

    # ---------- output ----------
    def done(self):
        prefix = self.coll.name
        for (name, t, v, h), bm in self.parts.items():
            bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
            full = f"{prefix}_{name}{'' if t == 0 else t + 1}__{v}__{h}"
            old = bpy.data.objects.get(full)
            if old: m = old.data; bpy.data.objects.remove(old); bpy.data.meshes.remove(m)
            me = bpy.data.meshes.new(full); bm.to_mesh(me); bm.free(); me.shade_flat()
            mat = bpy.data.materials.get("CC_" + h) or bpy.data.materials.new("CC_" + h)
            mat.use_nodes = True
            bsdf = next(n for n in mat.node_tree.nodes if n.type == "BSDF_PRINCIPLED")
            bsdf.inputs["Base Color"].default_value = (*_srgb(h), 1); mat.diffuse_color = (*_srgb(h), 1)
            me.materials.append(mat)
            o = bpy.data.objects.new(full, me); self.coll.objects.link(o)
        self.parts = {}
        return {o.name: sum(len(p.vertices) - 2 for p in o.data.polygons) for o in self.coll.objects}


def export_fbx(coll, path):
    """Export one collection as an FBX for Roblox (1 unit = 1 stud, front -Z in Roblox)."""
    vl = bpy.context.view_layer
    def find(lc):
        if lc.name == coll: return lc
        for c in lc.children:
            r = find(c)
            if r: return r
    prev = vl.active_layer_collection; vl.active_layer_collection = find(vl.layer_collection)
    bpy.ops.export_scene.fbx(filepath=path, use_active_collection=True, global_scale=0.01, axis_forward="-Z",
                             axis_up="Y", bake_anim=False, object_types={"MESH"})
    vl.active_layer_collection = prev
