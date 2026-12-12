# Duplicate a model and split the copy into loose parts, one object per part.
# The original is hidden, never edited. Prints a part table for naming.
import bpy, colorsys

# ---- CONFIG ----
SOURCE = "Generator"            # imported model
PARTS_COLLECTION = SOURCE + "_Parts"
# ----------------

src = bpy.data.objects[SOURCE]
col = bpy.data.collections.get(PARTS_COLLECTION) or bpy.data.collections.new(PARTS_COLLECTION)
if col.name not in bpy.context.scene.collection.children:
    bpy.context.scene.collection.children.link(col)
for o in list(col.all_objects):
    bpy.data.objects.remove(o)

dup = src.copy(); dup.data = src.data.copy(); dup.name = SOURCE + "_split"
for k in list(dup.keys()):
    del dup[k]                  # never carry the Roblox asset id onto copies
col.objects.link(dup)

bpy.ops.object.select_all(action="DESELECT")
bpy.context.view_layer.objects.active = dup; dup.select_set(True)
bpy.ops.object.mode_set(mode="EDIT"); bpy.ops.mesh.select_all(action="SELECT")
bpy.ops.mesh.separate(type="LOOSE"); bpy.ops.object.mode_set(mode="OBJECT")

parts = sorted(col.objects, key=lambda o: -o.dimensions.length)
for i, o in enumerate(parts):
    o.name = f"P{i:02d}"
    o.color = (*colorsys.hsv_to_rgb((i * 0.618) % 1, 0.75, 0.95), 1)
src.hide_set(True)
bpy.ops.object.select_all(action="DESELECT")
for a in bpy.context.screen.areas:
    if a.type == "VIEW_3D":
        a.spaces[0].shading.type = "SOLID"; a.spaces[0].shading.color_type = "OBJECT"

print(f"{len(parts)} parts in {col.name!r}")
for o in parts:
    me = o.data
    c = sum((p.center * p.area for p in me.polygons), me.polygons[0].center * 0) / max(sum(p.area for p in me.polygons), 1e-9)
    print(o.name, "faces", len(me.polygons), "size", tuple(round(d, 3) for d in o.dimensions), "centre", tuple(round(x, 2) for x in c))
