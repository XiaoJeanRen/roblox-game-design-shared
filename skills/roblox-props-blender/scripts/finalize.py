# Bake palette textures, join a parts collection into ONE export object, put the
# origin at the bottom centre, optionally fit a target size, save the .blend.
# Then upload with upload_roblox.py.
import bpy, os, numpy as np
from mathutils import Matrix, Vector

# ---- CONFIG ----
PARTS_COLLECTION = "Fan_Parts"
EXPORT_NAME = "DeskFan"            # becomes the Roblox asset name
FIT = None                         # None = keep size; (x, y, z) studs = uniform scale to fit inside
SAVE = True
# ----------------

here = os.path.dirname(os.path.abspath(__file__)) if "__file__" in globals() else os.path.join(os.environ.get("ROBLOX_SKILLS") or os.path.expanduser(r"~\.claude\skills"), "roblox-props-blender", "scripts")
if bpy.context.mode != "OBJECT": bpy.ops.object.mode_set(mode="OBJECT")
src = open(os.path.join(here, "bake_palette.py"), encoding="utf-8").read()
src = (src.replace('PARTS_COLLECTION = "Generator_Parts"', f'PARTS_COLLECTION = "{PARTS_COLLECTION}"')
          .replace('EXPORT_COLLECTION = "Generator_Clean_Export"', f'EXPORT_COLLECTION = "{EXPORT_NAME}_Export"')
          .replace('EXPORT_NAME = "Generator_Clean"', f'EXPORT_NAME = "{EXPORT_NAME}"')
          .replace('FILE_PREFIX = "generator_clean_palette"', f'FILE_PREFIX = "{EXPORT_NAME.lower()}_palette"'))
exec(src, {"__name__": "__main__"})

g = bpy.data.objects[EXPORT_NAME]; me = g.data
me.transform(g.matrix_world); g.matrix_world = Matrix.Identity(4)
co = np.array([v.co[:] for v in me.vertices]); mn, mx = co.min(0), co.max(0)
me.transform(Matrix.Translation(-Vector(((mn[0] + mx[0]) / 2, (mn[1] + mx[1]) / 2, mn[2]))))
if FIT:
    ext = mx - mn
    s = min(FIT[0] / ext[0], FIT[1] / ext[1], FIT[2] / ext[2])
    me.transform(Matrix.Scale(s, 4)); print("scaled by", round(s, 3))
me.update(); me.shade_flat()
bpy.context.view_layer.update()
if SAVE and bpy.data.filepath: bpy.ops.wm.save_mainfile()
print(EXPORT_NAME, "dims", tuple(round(d, 3) for d in g.dimensions),
      "tris", sum(len(p.vertices) - 2 for p in me.polygons), "props", dict(g.items()),
      "saved" if (SAVE and bpy.data.filepath) else "NOT SAVED (file has no path)")
