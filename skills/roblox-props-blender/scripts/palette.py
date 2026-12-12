# Create one Blender material per palette entry (Pal_<Name>) and optionally
# assign them to parts. Colours are sRGB, as you would pick them in a paint app.
import bpy, json, os, numpy as np

# ---- CONFIG ----
PALETTE = {            # name: (sRGB colour, roughness, metalness)
    "Red":      ((0.88, 0.16, 0.12), 0.40, 0.00),
    "RedDark":  ((0.62, 0.09, 0.07), 0.45, 0.00),
    "Gunmetal": ((0.30, 0.33, 0.37), 0.50, 0.35),
    "Charcoal": ((0.17, 0.18, 0.20), 0.60, 0.05),
    "Outlet":   ((0.36, 0.37, 0.39), 0.55, 0.00),
    "Alu":      ((0.66, 0.67, 0.69), 0.35, 0.70),
    "Steel":    ((0.84, 0.85, 0.87), 0.30, 0.85),
    "Rubber":   ((0.09, 0.09, 0.10), 0.80, 0.00),
    "Hole":     ((0.02, 0.02, 0.02), 0.95, 0.00),
}                      # at most GRID*GRID entries (see bake_palette.py)
PALETTE_JSON = None    # path to also save the palette for bake_palette.py; None = skip
# Whole-part assignments: object name -> palette name. Faces inside mixed parts
# are set with set_faces() below.
ASSIGN = {}
# ----------------

def srgb_to_linear(c):
    return tuple(x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in c)

for name, (c, r, m) in PALETTE.items():
    mat = bpy.data.materials.get("Pal_" + name) or bpy.data.materials.new("Pal_" + name)
    mat.use_nodes = True
    b = next(n for n in mat.node_tree.nodes if n.type == "BSDF_PRINCIPLED")
    lin = srgb_to_linear(c)
    b.inputs["Base Color"].default_value = (*lin, 1)
    b.inputs["Roughness"].default_value = r
    b.inputs["Metallic"].default_value = m
    mat.diffuse_color = (*lin, 1); mat.roughness = r; mat.metallic = m
if PALETTE_JSON:
    os.makedirs(os.path.dirname(PALETTE_JSON), exist_ok=True)
    json.dump(PALETTE, open(PALETTE_JSON, "w"))

def set_part(obj, pal):
    """Whole object -> one palette colour."""
    me = obj.data; me.materials.clear(); me.materials.append(bpy.data.materials["Pal_" + pal])
    for p in me.polygons: p.material_index = 0

def set_faces(obj, face_indices, pal):
    """Some faces of an object -> a palette colour (adds the slot if needed)."""
    me = obj.data; mat = bpy.data.materials["Pal_" + pal]
    if mat.name not in [m.name for m in me.materials if m]: me.materials.append(mat)
    k = [m.name for m in me.materials].index(mat.name)
    mi = np.array([p.material_index for p in me.polygons])
    mi[list(face_indices)] = k
    me.polygons.foreach_set("material_index", mi.astype(np.int32)); me.update()

for obj_name, pal in ASSIGN.items():
    set_part(bpy.data.objects[obj_name], pal)

for a in bpy.context.screen.areas:
    if a.type == "VIEW_3D":
        a.spaces[0].shading.type = "SOLID"; a.spaces[0].shading.color_type = "MATERIAL"
print("palette materials:", ["Pal_" + n for n in PALETTE], " assigned:", len(ASSIGN))
