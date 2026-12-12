# Viewport stills of chosen frames, for checking a pose yourself and for showing the owner.
# Use: SHOTS_OUT = r"<folder>"; exec(open(r"<skill>\scripts\shots.py").read())
#      shots("cast", [0, 5, 9, 16], {"front": (0.4, 1, 0.15), "side": (1, 0, 0.1)})
# A view is the direction from the subject to the camera (Blender axes). It makes one temporary orthographic
# camera, "Claude_Cam", and puts the scene's own camera and render settings back afterwards.
import bpy
from mathutils import Vector


def _cam():
    cam = bpy.data.objects.get("Claude_Cam")
    if cam is None:
        cam = bpy.data.objects.new("Claude_Cam", bpy.data.cameras.new("Claude_Cam"))
        bpy.context.scene.collection.objects.link(cam)
    cam.data.type = 'ORTHO'
    return cam


def shots(tag, frames, views, center=(0, 0, 3.4), scale=9.5, res=(420, 520)):
    sc = bpy.context.scene
    cam = _cam()
    r = sc.render
    old = (sc.camera, r.resolution_x, r.resolution_y, r.resolution_percentage, r.filepath, sc.frame_current,
           r.image_settings.file_format)
    sc.camera = cam
    r.resolution_x, r.resolution_y, r.resolution_percentage = res[0], res[1], 100
    r.image_settings.file_format = 'PNG'
    cam.data.ortho_scale = scale
    out = []
    for f in frames:
        sc.frame_set(f)
        for name, d in views.items():
            d = Vector(d).normalized()
            cam.location = Vector(center) + d * 30
            cam.rotation_euler = (-d).to_track_quat('-Z', 'Y').to_euler()
            r.filepath = SHOTS_OUT + "\\%s_f%03d_%s.png" % (tag, f, name)
            bpy.ops.render.opengl(write_still=True, view_context=False)
            out.append(r.filepath)
    sc.camera, r.resolution_x, r.resolution_y, r.resolution_percentage, r.filepath = old[:5]
    r.image_settings.file_format = old[6]
    sc.frame_set(old[5])
    return out
