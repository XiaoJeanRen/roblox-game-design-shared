# Route B: cleaning an AI-generated model (Tripo, Meshy, Hunyuan)

Use only when the owner hands you a generated FBX/GLB and wants it kept. Rebuilding
from reference images (the main workflow) is usually faster and cleaner; say so.

## Diagnose first

`scripts/diagnose.py` reports objects, materials, images per material, smooth
shading, custom normals, loose parts and texel density. If the owner re-imported
the model, the material name changes; editing the old one does nothing on screen.

If they can regenerate: Tripo Texture on, 2K, **Remove Lighting on**, **PBR on**,
Triangle topology, ~4000 polys; prompt adds `clean, stylized, low poly, solid
colors, no rust, no dirt`.

## Normals

Generated meshes are usually fully smooth with custom normals; hard-surface low
poly then looks lumpy. Back up the mesh, clear custom normals,
`shade_smooth()` + `set_sharp_from_angle(30°)`.

## Noisy high-triangle meshes

- Planar decimate (DISSOLVE ~8°) on a copy, then `bmesh.ops.planar_faces`.
- Rounded corners stay noisy; collapsing short edges tears holes. Rebuild simple
  volumes as clean primitives measured from the mesh (area-weighted histograms of
  axis-aligned face positions). Keep old faces only where they stick out of the new
  body (BVH signed distance > 4 mm, > 16 mm near edges, except feet), then drop
  junk islands (max protrusion < 6 mm, or thin plates lying on the body).

## Parts and colours

- `scripts/split_parts.py`: separate by loose parts, print a part table. Usually
  only a few parts mix components; handle those by face selection.
- Name and group parts. Create `Pal_*` materials (`scripts/palette.py`), assign per
  part, per face only inside mixed parts.
- Seed colours by majority vote per part or per sharp-edge patch over classified
  texture pixels; treat it as a draft. Never select faces by one scalar like
  "centre height below z".
- Painted holes become geometry: see `fake-holes.md`.

## Keeping the generated texture instead

See `texture-cleanup.md` (slower, less predictable).

Then finalize and upload exactly as in the main workflow.
