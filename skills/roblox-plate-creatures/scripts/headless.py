# Headless runner: build one creature in the game's .blend without touching the GUI Blender.
#
#   "<blender.exe>" --background "<creature .blend>" --python "<skill>\scripts\headless.py" -- \
#       <creature script> <sheet png or -> <fbx or -> <save 0/1> [size] [views]
#
#   size   tile size of the render sheet in pixels (default 384)
#   views  "az,el;az,el;..." (default: 3/4 front, front, 3/4 back, side). az 0 = front, -90 = its right side,
#          180 = back; a negative el looks from below. Example for the underside and the top: "-35,-40;180,60"
#
# Several of these can run at the same time (each is its own process on its own copy of the file in memory).
# Only ONE at a time may run with save = 1: a save writes the whole file, so two saving runs lose one creature.
# Without save nothing is kept in the .blend; the creature's script is the source and rebuilds it.
# The creature script's own prints (report, checks, DEV) come back on stdout.
#
# Setting: PLATE_CREATURES_BLEND (environment variable, optional) = the file name or full path of your game's one
# creature .blend. When set, the runner refuses any other open file, so a build never lands in the wrong .blend.
# When unset, the check is skipped (a warning is printed).
import bpy, os, sys

a = sys.argv[sys.argv.index("--") + 1:]
script, sheet, fbx, save = a[0], a[1], a[2], a[3] == "1"
size = int(a[4]) if len(a) > 4 else 384
views = None
if len(a) > 5:
    views = tuple(tuple(float(n) for n in v.split(",")) for v in a[5].split(";"))

EXPECTED = os.environ.get("PLATE_CREATURES_BLEND", "").replace("\\", "/")
if EXPECTED:
    assert bpy.data.filepath.replace("\\", "/").lower().endswith(EXPECTED.lower()), "wrong .blend: " + bpy.data.filepath
else:
    print("WARNING: PLATE_CREATURES_BLEND is not set; not checking which .blend is open:", bpy.data.filepath)
G = {"__name__": "__main__"}
exec(compile(open(script, encoding="utf-8").read(), script, "exec"), G)
objs = G["objs"]
if sheet != "-":
    if views:
        G["render_sheet"](objs, sheet, size=size, views=views)
    else:
        G["render_sheet"](objs, sheet, size=size)
    print("SHEET", sheet)
if fbx != "-":
    G["export_fbx"](objs, fbx)
    print("FBX", fbx)
if save:
    bpy.ops.wm.save_mainfile()
    print("SAVED", bpy.data.filepath)
