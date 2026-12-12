# Upload ONE object with the official Roblox Blender plugin (operator bpy.ops.rbx.upload).
# Uploading is outward-facing: confirm the asset name and target (user/group) with the
# user first. Run this, wait ~45 s outside Blender (the plugin's async loop only
# advances between MCP calls), then in a separate call read the object's
# 'Roblox Package ID' (the asset id). Avoid STATUS_ONLY polling: it crashed Blender.
import bpy, sys, importlib
lib = lambda name: importlib.import_module("roblox-blender-plugin.lib." + name)   # may not be imported yet after a restart

# ---- CONFIG ----
OBJECT = "Generator_Clean"
NEW_ASSET = False        # True: drop any 'Roblox Package ID' so a NEW asset is created
STATUS_ONLY = False      # True: just report upload status
# ----------------

wm = bpy.context.window_manager; rbx = wm.rbx
if STATUS_ONLY:
    o = bpy.data.objects.get(OBJECT)
    print("uploading", rbx.num_objects_uploading, [(s.text, s.icon) for s in rbx.upload_statuses],
          "props", dict(o.items()) if o else None)
    raise SystemExit

o = bpy.data.objects[OBJECT]
if NEW_ASSET and "Roblox Package ID" in o: del o["Roblox Package ID"]
print("creator", rbx.creator, [c.name for c in rbx.creators], "logged in", rbx.is_logged_in)
print("will", "UPDATE asset " + o["Roblox Package ID"] if "Roblox Package ID" in o else "create a NEW asset", "named", o.name)

# The plugin collects the selection from every OUTLINER / VIEW_3D area EXCEPT the
# current one (context.selected_ids per area). So: select in the view layer (the outliner
# follows), check what the plugin sees, and run the operator from a third area (Properties).
# Never call bpy.ops.outliner.select_all from a script: right after a join it syncs stale
# object bases and crashes Blender 5.2 (EXCEPTION_ACCESS_VIOLATION in base_flag_sync).
# Run this in its own MCP call, after finalize, not in the same call as the join.
win = wm.windows[0]
# The object must be visible: a hidden layer collection makes the FBX export empty, and uploading
# that empty FBX crashed Blender. Unhide every layer collection on the way down to the object.
def _unhide(lc):
    if o.name in lc.collection.objects: lc.hide_viewport = False; lc.exclude = False; return True
    for ch in lc.children:
        if _unhide(ch): lc.hide_viewport = False; lc.exclude = False; return True
    return False
_unhide(bpy.context.view_layer.layer_collection)
o.hide_set(False)
if not o.visible_get(): raise SystemExit("object still not visible, not uploading")
bpy.ops.object.select_all(action="DESELECT"); o.select_set(True); bpy.context.view_layer.objects.active = o
# Run from the OUTLINER area: the plugin skips the current area, so a stale outliner selection (another
# prop's export left highlighted) is ignored and only the 3D view's selection counts.
host = next(a for a in win.screen.areas if a.type == "OUTLINER")
with bpy.context.temp_override(window=win, area=host, region=next(r for r in host.regions if r.type == "WINDOW")):
    seen = [x.name for x in lib("get_selected_objects").get_selected_objects(bpy.context)]
    print("plugin will upload", seen)
    if seen != [o.name]:
        raise SystemExit("selection mismatch, not uploading")
    if not bpy.ops.rbx.upload.poll():
        raise SystemExit("blocked: " + str(lib("upload_blocking_issues").get_issues_blocking_upload(bpy.context)))
    print(bpy.ops.rbx.upload())
