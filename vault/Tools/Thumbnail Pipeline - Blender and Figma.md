---
type: workflow
topic: tools
created: 2026-12-10
---

# Thumbnail Pipeline - Blender and Figma

Making thumbnails and icons with **no image generation**: the game's own models posed and rendered in the live
Blender (Blender MCP), composited and lettered in Figma (figma-console MCP). Used once (one project,
2026-12-10; scripts in that project's repo). What to draw: [[Thumbnail and Icon Design]] (Game Design).
The other path (Codex image generation) is in the skill `roblox-thumbnails`.

## When to use which path
- **This path:** the game has its own 3D models in Blender, the image must show the real creatures / items, no
  image-generation subscription, or the result must be reproducible and editable layer by layer.
- **Image generation:** painterly light, expressive faces, fur / glow / smoke, a scene the game has no models for.
- They mix: a render from this path is a good input ("our assets") for a generated image.

## Steps
1. **A new .blend for thumbnails.** Append the model collections from the source file (`bpy.data.libraries.load`,
   `link=False`); never open or save the source. Save it in the project (`tools/thumbs/`).
2. **Make the models posable.** Models exported as separate parts with a pivot list (the plate-creature json:
   `bone`, `parent`, `pivot`) get one Empty per bone at its pivot, parented in the same tree, the part meshes
   parented to their bone's Empty. A pose is then a dictionary of rotations. No armature needed.
3. **A player figure.** A blocky figure from bevelled boxes with the same Empty joints (hip, waist, neck,
   shoulders, elbows, legs, knees) and a face made of small boxes (eyes, brows, mouth) so expressions are a
   function (`grin`, `scared`, `shout`). The plain Roblox look matters more than detail.
4. **Scene as a function.** One Python function per picture sets placements, poses, lights and camera from
   scratch, so pictures can be re-rendered in any order after a change. Print the screen pixels of anchor points
   (eyes, hands, staff tip) with `world_to_camera_view`: Figma effects are placed from them.
5. **Light for a thumbnail, not for realism:** a white key from the camera side, two strong coloured rim suns from
   behind (the scene's mood colours), low world light. A subject that looks down gets an up-light. View transform
   `Standard`, exposure up about +0.6: game colours are darker than a thumbnail needs.
6. **Camera:** low (below the player's knee), wide lens (17-22 mm), close: this is what makes a model a giant.
7. **Render in layers, transparent film:** ground / far / mid / near / player as separate PNGs. A layer is made by
   turning `visible_camera` off on everything else, so shadows from the other layers still fall. Layers are what
   allow glow, haze and outlines between depths; one flat render of a crowd is a blob.
8. **Figma:** one frame per picture (1920 x 1080; icon 1024, exported at 512). Import the PNGs by file path with
   `figma_import_image` (assets toolset; re-import into the same layers with `nodeIds` after a re-render).
   Behind and between the layers, all vectors: gradient sky, sunburst wedges, a blurred glow ellipse, flat flame
   polygons, haze rectangles (gradient to transparent), small diamonds as sparks.
9. **Effects on a transparent render, in Figma:**
   - Outline = eight hard drop shadows (blur 0) at 45-degree steps; glow = one more drop shadow with a big blur.
     (Shadow spread does not work on an image's alpha; this does.)
   - Colour push = the image fill's `filters` (saturation about +0.5, contrast +0.15, shadows +0.2).
   - A split picture = two groups, each with a polygon mask as its bottom layer.
10. **Lettering:** a heavy italic face (Montserrat Black Italic), 150-250 px on a 1920 frame. Two text layers: a
    black copy with a thick outside stroke and a hard offset shadow, and the coloured copy with a gradient fill
    and a thin white inner shadow on top. Tilt 0-3 degrees.
11. **Export** with `figma_export_assets` to the project, then build a **contact sheet** (HTML + headless Chrome):
    finals large, finals mixed with competitor thumbnails at 300 px, icons at 256 / 150 / 64. Fix what loses.

## What worked
- Real models at a low wide camera give honest scale: a 22-stud boss over a 5-stud player needs no faking.
- Depth layers + haze + a glow behind the player made a 20-creature crowd readable.
- Vector lettering and flat flames match the look of top Roblox thumbnails; lettering quality is not a gap.
- Everything re-runs: change a pose, re-render, re-import, export.

## What did not, and the limits
- **Surfaces are flat.** Vertex-coloured plates have no stud texture, gloss or painted highlights; generated or
  hand-painted references look richer. A stud bump / texture in Blender is the next thing to try (not done).
- **Dull palettes stay dull.** Bone and brown creatures need the colour push and coloured rims; choose the most
  colourful models for the picture when the hook allows.
- **Rigid models do not act.** No squash, no facial expression on creatures; emotion must come from the player
  figure, the pose and the lettering.
- **Extreme camera ideas are expensive.** A straight-up view from a pit took the most tries and still read
  worst: parts-built models turn into unreadable undersides.
- Soft effects (smoke, dust, magic) are vectors and blur only; no painterly light.

## Traps (tool behaviour)
- `figma.group([...])` keeps the nodes' old stacking order: re-append the children in the wanted order
  afterwards, mask first.
- Only one `figma_import_image` / `figma_export_assets` runs at a time; they finish as background tasks.
- Helpers put on `globalThis` in one `figma_execute` call are still there in the next (saves re-sending them).
- Blender `look` quick renders use few samples; judge light on a real render.
- A cape or limb rotating "the wrong way" hides the face: check the sign of each joint axis once on a test pose.

## Changelog
- 2026-12-10: first version (T1, used once).

## Related
- [[Tools]]
- [[Food]]
- [[ArtCraft Evaluation]]
- Game Design: [[Thumbnail and Icon Design]]
