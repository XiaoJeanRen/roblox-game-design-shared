# Build palette textures from the Pal_* materials, collapse every face's UVs
# onto its palette cell, and join all parts into ONE export object.
# Re-run after any recolour. The parts collection stays as the editable source.
import bpy, os, numpy as np

# ---- CONFIG ----
PARTS_COLLECTION = "Generator_Parts"     # editable parts (sub-collections included)
SKIP_COLLECTIONS = {"GP_Backup"}          # e.g. pre-boolean backups
EXPORT_COLLECTION = "Generator_Clean_Export"
EXPORT_NAME = "Generator_Clean"           # becomes the Roblox asset name
# Setting: baked palette PNGs go to ROBLOX_PROPS_TEXTURE_DIR (environment variable of the Blender process), else to a
# Textures folder next to the open .blend. Set it to a folder of your project (kept off the Downloads folder).
OUT_DIR = os.environ.get("ROBLOX_PROPS_TEXTURE_DIR") or os.path.join(bpy.path.abspath("//") or os.path.expanduser("~"), "Textures")
os.makedirs(OUT_DIR, exist_ok=True)
FILE_PREFIX = "generator_clean_palette"
SIZE, GRID = 64, 4                        # 4x4 cells of 16 px
# ----------------

def linear_to_srgb(x):
    return x * 12.92 if x <= 0.0031308 else 1.055 * x ** (1 / 2.4) - 0.055

root = bpy.data.collections[PARTS_COLLECTION]
def walk(c):
    if c.name in SKIP_COLLECTIONS: return []
    return list(c.objects) + [o for ch in c.children for o in walk(ch)]
parts = [o for o in walk(root) if o.type == "MESH"]

used = []
for o in parts:
    for m in o.data.materials:
        if m and m.name.startswith("Pal_") and m.name not in used: used.append(m.name)
if len(used) > GRID * GRID: raise SystemExit(f"{len(used)} colours > {GRID * GRID} cells; raise GRID")
non_pal = {m.name for o in parts for m in o.data.materials if m and not m.name.startswith("Pal_")}
if non_pal: raise SystemExit(f"parts still use non-palette materials: {sorted(non_pal)}")

cell = SIZE // GRID
col = np.zeros((SIZE, SIZE, 4), np.float32); col[..., 3] = 1
rou = np.ones((SIZE, SIZE, 4), np.float32); met = np.zeros((SIZE, SIZE, 4), np.float32); met[..., 3] = 1
uv_of = {}
for i, name in enumerate(used):
    m = bpy.data.materials[name]
    cx, cy = i % GRID, i // GRID
    sl = (slice(cy * cell, (cy + 1) * cell), slice(cx * cell, (cx + 1) * cell))
    col[sl][..., :3] = [linear_to_srgb(x) for x in m.diffuse_color[:3]]   # stored as sRGB
    rou[sl][..., :3] = m.roughness
    met[sl][..., :3] = m.metallic
    uv_of[name] = ((cx + 0.5) / GRID, (cy + 0.5) / GRID)   # image row 0 = v 0

# Reusing an image kept its old packed data, which the FBX embeds, so a recoloured prop uploaded its
# old colours. Every bake therefore makes fresh, stamped images.
import time
STAMP = format(int(time.time()) % 0xFFFFFF, "x")
for im in [i for i in bpy.data.images if i.name.startswith(f"{EXPORT_NAME}_pal_") and not i.users]: bpy.data.images.remove(im)
images = {}
for key, arr, cs in (("color", col, "sRGB"), ("roughness", rou, "Non-Color"), ("metalness", met, "Non-Color")):
    nm = f"{EXPORT_NAME}_pal_{key}_{STAMP}"
    im = bpy.data.images.new(nm, SIZE, SIZE)
    im.colorspace_settings.name = cs
    im.pixels.foreach_set(arr.ravel()); im.update()
    im.filepath_raw = os.path.join(OUT_DIR, f"{FILE_PREFIX}_{key}_{STAMP}.png"); im.file_format = "PNG"
    im.save(); im.pack()
    images[key] = im

mat = bpy.data.materials.get(EXPORT_NAME + "_Palette") or bpy.data.materials.new(EXPORT_NAME + "_Palette")
mat.use_nodes = True; nt = mat.node_tree
for n in list(nt.nodes):
    if n.type not in ("BSDF_PRINCIPLED", "OUTPUT_MATERIAL"): nt.nodes.remove(n)
bsdf = next(n for n in nt.nodes if n.type == "BSDF_PRINCIPLED")
for i, (key, sock) in enumerate((("color", "Base Color"), ("roughness", "Roughness"), ("metalness", "Metallic"))):
    t = nt.nodes.new("ShaderNodeTexImage"); t.image = images[key]; t.interpolation = "Closest"
    t.location = (-400, 200 - i * 280)
    nt.links.new(t.outputs["Color"], bsdf.inputs[sock])

out = bpy.data.collections.get(EXPORT_COLLECTION) or bpy.data.collections.new(EXPORT_COLLECTION)
root = bpy.context.scene.collection
if out.name not in root.children and not any(out.name in p.children for p in bpy.data.collections): root.children.link(out)   # sorted collections stay where they are
old = bpy.data.objects.get(EXPORT_NAME)
keep_props = dict(old.items()) if old else {}      # keeps the Roblox asset id -> re-upload updates the same asset
if old: bpy.data.objects.remove(old)

dups = []
for o in parts:
    d = o.copy(); d.data = o.data.copy(); out.objects.link(d)
    me = d.data
    if not me.uv_layers: me.uv_layers.new(name="UVMap")
    uv = me.uv_layers.active.data
    names = [m.name for m in me.materials]
    for p in me.polygons:
        u, v = uv_of[names[p.material_index]]
        for li in p.loop_indices: uv[li].uv = (u, v)
    me.materials.clear(); me.materials.append(mat)
    for p in me.polygons: p.material_index = 0
    dups.append(d)

def _layer_path(lc, name):
    if lc.name == name: return [lc]
    for ch in lc.children:
        hit = _layer_path(ch, name)
        if hit: return [lc] + hit
for _lc in _layer_path(bpy.context.view_layer.layer_collection, EXPORT_COLLECTION) or []:
    _lc.hide_viewport = False; _lc.exclude = False   # hidden objects (or a hidden parent group) are skipped by join
bpy.ops.object.select_all(action="DESELECT")
for d in dups: d.hide_set(False); d.select_set(True)
assert all(d.select_get() and d.visible_get() for d in dups), "some parts are hidden and would be left out of the join"
bpy.context.view_layer.objects.active = dups[0]
bpy.ops.object.join()
g = bpy.context.view_layer.objects.active
g.name = EXPORT_NAME; g.data.name = EXPORT_NAME
for k in list(g.keys()): del g[k]
for k, v in keep_props.items(): g[k] = v
def _layer(lc):
    if lc.name == PARTS_COLLECTION: return lc
    for ch in lc.children:
        hit = _layer(ch)
        if hit: return hit
_lc = _layer(bpy.context.view_layer.layer_collection)
if _lc: _lc.hide_viewport = True   # hide the parts by their collection eye (works at any depth)
for a in bpy.context.screen.areas:
    if a.type == "VIEW_3D": a.spaces[0].shading.type = "MATERIAL"
print(f"{g.name}: {len(g.data.polygons)} faces, {len(used)} colours {used}, props {dict(g.items())}")
print("textures:", [im.filepath_raw for im in images.values()])
