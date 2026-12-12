# In live Blender: PREVIEW_COL = "Crate_Parts"; PREVIEW_OUT = r"<folder>" (optional)
# exec(open(r"<skill>/scripts/preview_views.py").read())
# Renders the collection from front / back / side / 3-4 with Workbench into props/<col>_<view>.png
# and tiles them into props/<col>_sheet.png. Restores the scene's engine, camera and visibility.
import bpy, os
from mathutils import Vector
OUTD = globals().get("PREVIEW_OUT") or bpy.path.abspath("//") or r"C:\Temp"   # default: next to the .blend
sc = bpy.context.scene
colp = bpy.data.collections[PREVIEW_COL]
objs = [o for o in colp.all_objects if o.type == "MESH"]
pts = [o.matrix_world @ Vector(c) for o in objs for c in o.bound_box]
mn = Vector([min(p[i] for p in pts) for i in range(3)]); mx = Vector([max(p[i] for p in pts) for i in range(3)])
ctr = (mn + mx) / 2; rad = (mx - mn).length / 2
old = (sc.render.engine, sc.camera, sc.render.resolution_x, sc.render.resolution_y, sc.render.filepath, sc.display.shading.color_type, sc.render.film_transparent)
hidden = {}
for o in sc.objects:
    if o.type == "MESH" and o not in objs: hidden[o] = o.hide_render; o.hide_render = True
sc.render.engine = "BLENDER_WORKBENCH"; sc.display.shading.color_type = "MATERIAL"; sc.display.shading.light = "STUDIO"
sc.display.shading.show_cavity = True
sc.render.resolution_x = sc.render.resolution_y = 640; sc.render.film_transparent = False
cd = bpy.data.cameras.new("PrevCam"); cd.type = "ORTHO"; cd.ortho_scale = rad * 2.2
cam = bpy.data.objects.new("PrevCam", cd); sc.collection.objects.link(cam); sc.camera = cam
files = []
for tag, d in (("front", (0, -1, 0.12)), ("q", (-0.85, -1, 0.6)), ("side", (1, 0, 0.12)), ("back", (0.5, 1, 0.45))):
    d = Vector(d).normalized(); cam.location = ctr + d * rad * 6
    cam.rotation_euler = (-d).to_track_quat("-Z", "Y").to_euler()
    f = os.path.join(OUTD, f"{PREVIEW_COL}_{tag}.png"); sc.render.filepath = f
    bpy.ops.render.render(write_still=True); files.append(f)
bpy.data.objects.remove(cam); bpy.data.cameras.remove(cd)
for o, h in hidden.items(): o.hide_render = h
(sc.render.engine, sc.camera, sc.render.resolution_x, sc.render.resolution_y, sc.render.filepath, sc.display.shading.color_type, sc.render.film_transparent) = old
ims = [bpy.data.images.load(f) for f in files]; w = ims[0].size[0]
big = bpy.data.images.new("PrevSheet", w * 2, w * 2, alpha=False); px = [0.0] * (w * 2 * w * 2 * 4)
for k, im in enumerate(ims):
    p = list(im.pixels); cx, cy = k % 2, 1 - k // 2
    for y in range(w):
        s = y * w * 4; t = ((cy * w + y) * w * 2 + cx * w) * 4; px[t:t + w * 4] = p[s:s + w * 4]
big.pixels = px; big.filepath_raw = os.path.join(OUTD, f"{PREVIEW_COL}_sheet.png"); big.file_format = "PNG"; big.save()
for im in ims: bpy.data.images.remove(im)
bpy.data.images.remove(big)
print("PREVIEW_OK")
