# Report what an imported model really looks like before changing anything.
# Send through Blender MCP execute_blender_code. Read-only.
import bpy, bmesh, numpy as np

# ---- CONFIG ----
OBJECT = None          # object name; None = active object, else the largest mesh
# ----------------

obj = bpy.data.objects.get(OBJECT) if OBJECT else bpy.context.view_layer.objects.active
if obj is None or obj.type != "MESH":
    meshes = [o for o in bpy.data.objects if o.type == "MESH"]
    obj = max(meshes, key=lambda o: len(o.data.polygons)) if meshes else None
if obj is None:
    raise SystemExit("no mesh object in the file")

me = obj.data
print(f"object {obj.name!r}  mesh {me.name!r}  verts {len(me.vertices)}  faces {len(me.polygons)}")
print("custom props", dict(obj.items()))
print("matrix is identity:", obj.matrix_world == obj.matrix_world.Identity(4), " dims", tuple(round(d, 3) for d in obj.dimensions))
print("uv layers", [u.name for u in me.uv_layers], " colour attrs", [a.name for a in me.color_attributes])
sm = np.zeros(len(me.polygons), bool); me.polygons.foreach_get("use_smooth", sm)
print(f"smooth-shaded faces {sm.mean():.1%}  custom normals {me.has_custom_normals}  sharp_edge attr {'sharp_edge' in me.attributes}")

bm = bmesh.new(); bm.from_mesh(me)
ang = np.degrees([e.calc_face_angle(0) for e in bm.edges if len(e.link_faces) == 2])
print(f"edges with face angle > 30 deg: {np.mean(ang > 30):.1%}  non-manifold edges {sum(not e.is_manifold for e in bm.edges)}")

# loose parts
seen, parts = set(), 0
for f in bm.faces:
    if f.index in seen: continue
    parts += 1; st = [f]; seen.add(f.index)
    while st:
        g = st.pop()
        for e in g.edges:
            for h in e.link_faces:
                if h.index not in seen: seen.add(h.index); st.append(h)
print("loose parts", parts)

# texel density of the first image on the first material
uvl = bm.loops.layers.uv.active
if uvl:
    A3 = sum(f.calc_area() for f in bm.faces)
    def uva(f):
        p = [l[uvl].uv for l in f.loops]
        return abs(sum(p[i].x * p[i-1].y - p[i-1].x * p[i].y for i in range(len(p)))) / 2
    Auv = sum(uva(f) for f in bm.faces)
    print(f"surface {A3:.3f} m2  uv area used {Auv:.3f}  px per metre at 1024: {(Auv * 1024**2 / A3) ** 0.5:.0f}")

for slot in obj.material_slots:
    m = slot.material
    if not m: continue
    print("material", m.name)
    if m.node_tree:
        for n in m.node_tree.nodes:
            if n.type == "TEX_IMAGE":
                im = n.image
                links = [l.to_socket.name for l in n.outputs[0].links]
                print("   image", im.name if im else None, tuple(im.size) if im else "", "packed" if im and im.packed_file else "", "->", links)

for a in bpy.context.screen.areas:
    if a.type == "VIEW_3D":
        print("viewport shading", a.spaces[0].shading.type)
