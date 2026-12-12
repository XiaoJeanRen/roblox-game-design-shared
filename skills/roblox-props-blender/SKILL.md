---
name: roblox-props-blender
description: Build props for a Roblox game directly in the user's live Blender (Blender MCP) from reference images, iterate with the user as reviewer, then get them into Studio. Two modes - semi-realistic (default for new work, the owner's next game) keeps one mesh per material, uploads with Rat and sets Roblox materials in Studio; low-poly (existing low-poly projects) bakes a tiny palette texture, joins into one mesh and uploads. Use this whenever the user shows reference images of an object to make ("下一個物品", "next item", "make this model"), wants a game-ready Roblox mesh/prop/asset made or fixed in Blender, mentions SurfaceAppearance/MeshPart/asset upload from Blender, or wants to clean up or recolour an AI-generated model (Tripo, Meshy) that has a messy texture, even if they never say "skill" or "palette".
---

# Roblox props from reference images, built in Blender

## Requirements

- **Blender MCP** (`execute_blender_code`, `look`): all modelling. Without it nothing can be built.
- **rat** (the original author's own Open Cloud CLI, not public): the semi-realistic upload as written. Without it,
  use the Studio MCP route of section 4 or the Blender plugin.
- **Roblox_Studio MCP** (`open_cloud_invoke`): the preferred low-poly upload (section 4); also Studio placement.
- **Official Roblox Blender plugin**, logged in: the fallback upload (`scripts/upload_roblox.py`).
- **The Roblox-Game-Design vault** (`<vault>` = the folder in `ROBLOX_VAULT`): the semi-realistic steps.

Settings: `<project>` = your game's project folder (exports go in `<project>\Exports`); baked palette PNGs go to
the folder in the environment variable `ROBLOX_PROPS_TEXTURE_DIR` of the Blender process, else to `Textures`
next to the open .blend (`scripts/bake_palette.py`).

"The owner" below means the person you are working for.

## Pick the mode first

| | **Semi-realistic (default for new work)** | **Low-poly palette** |
|---|---|---|
| When | The owner's next game and any new project (Doors / Pressure-like mood); decided 2026-11-17 | Existing low-poly projects or when the owner asks for it |
| Build | Same helpers; soft edges with `rbox(..., bev, seg=2)`, lathes with 32+ sides, `smooth_angle` 35–60; **one object per material** (`Body`, `Trim`, `Neon`...) | Gem-cut single-segment bevels, palette colours |
| Finish | **No palette bake, no join.** Export one FBX with all material objects (`global_scale=0.01, axis_forward="-Z", axis_up="Y"`) | `finalize.py` (palette bake + join) |
| Upload | Rat: `rat --json asset upload --path <fbx> --type Model --name <Name> --description <...> --creator group:<your group id>` (never read the Rat key) | Studio MCP `open_cloud_invoke` or the Blender plugin (section 4) |
| In Studio | Delete PackageLinks; straighten every part to orientation 0 (front -Z) measured in the parts' own frame, while anchored and unwelded; set `WorldPivot` bottom centre; per part `Material` + `MaterialVariant` (Material Library) + desaturated `Color`; only the main part collides | Insert by id |
| Check | `coplanar_report()`; sink details on bevelled shells 0.03–0.04 (else they float); four-view sheet with `scripts/preview_views.py`; final look in a **Play-mode** screenshot (edit captures look darker) | Section 3 review loop |

For semi-realistic work the full, current steps live in the owner's Obsidian vault:
`<vault>\3D Pipeline\3D Model Workflow.md` (read it first), with Studio
import details in `Tools\Studio MCP Know-how.md` and an example in `Assets\Industrial Props Claude.md`.
Wearable gear continues in `3D Pipeline\Wearable Gear Workflow.md`. Everything below (review loop, hard
rules, build tips) applies to both modes; the palette bake / join / plugin-upload parts apply only to
the low-poly mode.

## The workflow (originally the low-poly flow)

The workflow the owner settled on after trying AI generators:

1. **Owner** generates reference images of one object in the game's style
   (front, back, both sides; flat colours, chunky chamfered low poly).
2. **You** model it from scratch in their open Blender through Blender MCP, from
   primitives, in one parts collection.
3. **Owner** reviews in Blender and points at problems (often with screenshots
   or an Edit-Mode selection). You fix and show again. Repeat.
4. **You** bake a palette texture, join everything into one object, and upload a
   new asset with the Roblox plugin.
5. The asset is inserted into Studio by its id as a plain copy (Studio MCP when the
   owner asks, or the owner from Toolbox). No PackageLink or AutoUpdate is used.

Building from scratch beats cleaning a generated mesh. The geometry is clean, the
triangle count is low (300–1,800 for a prop), and colour regions follow parts
exactly. Generated meshes come with noisy triangulation, wobbly surfaces and
textures that bleed; repairing them is whack-a-mole. The Tripo cleanup route is
kept in `references/tripo-cleanup.md` for when the owner hands you a generated
model anyway.

## Tools and files

- Blender MCP: `execute_blender_code`, `look`, `get_scene_info`, `get_addon_status`.
  On a new session call `get_addon_status` once; if Blender is not connected, ask
  the owner to restart Blender's MCP server and wait.
- Do **not** call Roblox Studio MCP to verify uploads unless the owner asks. Running
  Studio MCP next to Blender has caused memory trouble; the owner checks assets in
  Studio.
- Scripts are plain bpy. Load them inside `execute_blender_code` with
  `exec(open(PATH).read())`, where PATH is in this skill's `scripts/` folder.

| File | Use |
|---|---|
| `scripts/build_helpers.py` | Primitives: `setup`, `box`, `bx`, `axis_box`, `foot`, `prism`, `revolve`, `extrude_outline`, `sweep` (+`chamfer`, `catmull`), `torus`, `cut` (boolean holes), `finish`, `tris`, `coplanar_report`; semi-realistic `rbox` (multi-segment bevel box from bounds) |
| `scripts/preview_views.py` | Four-view Workbench sheet of one parts collection (globals `PREVIEW_COL`, optional `PREVIEW_OUT`) |
| `scripts/finalize.py` | Bake palette, join into one object, origin at bottom centre, optional fit-to-size, save |
| `scripts/upload_roblox.py` | Upload one object with the Roblox plugin (new asset or update), or poll status |
| `scripts/bake_palette.py` | Used by `finalize.py`: palette PNGs, UVs collapsed to cells, join |
| `references/build-patterns.md` | Recipes for recurring shapes and the owner's review checklist |
| `references/roblox.md` | Plugin behaviour, inserting by id, sizes, limits |
| `references/tripo-cleanup.md` | Cleaning an AI-generated mesh instead of rebuilding |
| `references/fake-holes.md`, `references/texture-cleanup.md` | Details for the cleanup route |

## 1. Read the references, plan, size

- Identify every part from all views. Note what each view reveals (back details
  such as sockets, vents, coils; underside feet). Count repeated elements (slots,
  ribs, spokes) and simplify. Keep enough to read clearly at game distance;
  20+ fins become a handful of bars plus thin ribs.
- **Size**: look for the item in the game's config (in one low-poly project it was
  `src/ReplicatedStorage/Game/Shared/Config.luau`, `Size = Vector3.new(...)`, in
  studs). 1 Blender metre = 1 stud. If the config has no entry, pick a size in
  family with similar props and say which you chose.
- **Orientation convention**: Z up, the object's front faces −Y, origin at the
  bottom centre (`finalize.py` does the origin). Say where the front ended up.
- **Palette**: 2–10 named colours read off the images, as sRGB, plus roughness
  and metalness. Use a distinct name prefix per prop (`FanCream`, `GtOrange`) so
  props never share or overwrite materials.
- For a tiered family (small/medium/large pot), copy the previous tier's
  language and add visible upgrades per tier (foot ring → lugs → bands →
  straps), each tier clearly bigger. Line them up side by side to compare.

## 2. Build

Start every build with:

```python
exec(open(r"<skill>/scripts/build_helpers.py").read())
setup("Battery_Parts", {"BatBlue": ((0.24,0.33,0.47),0.6,0.0), ...}, clear=True, hide_others=True)
```

Then one MCP call per part group, each ending in `finish(bm, "PartName", "PalName")`.
Visibility is per collection: `setup(..., hide_others=True)` switches other props off with
their collection eye and never hides objects, so the owner's eye button always brings a prop
back. Never call `obj.hide_set(True)` on parts. Collections may be nested (Exports/Parts
groups); `link_once` and `layer_of` handle any depth.
`finish` replaces an object of the same name, so re-running a call is safe. It prefixes
the name with the collection (`Tank_Parts` + `Body` → `Tank_Body`) because Blender object
names are global: without the prefix a later prop's `Body` silently replaced an earlier
prop's part. Use `finish(..., recalc=False)` for single-sided sheets (cladding, roof
sheets) whose face winding you set yourself; Roblox culls back faces.

Look after each meaningful step (`look`, material shading, the views that matter,
max_size around 900–1000). Compare against the reference views every time, not
from memory.

Rules the owner has enforced. Treat them as hard rules:

- **Nothing pokes out or floats.** Pipes, hoses, cables, bent levers: one
  `sweep` per run with `chamfer` or `catmull` bends, never chained overlapping
  boxes. Every attachment touches something real: pipes end inside a wall or
  component, boxes sit on a floor or plate, fixings sit on what they fix.
- **No z-fighting.** Never let touching parts share a face plane over an
  overlapping area (bolt foot on bracket, bracket on panel, base under body).
  Sink each part 3–6 mm into its support and do not give two parts the same
  outer extent on the same plane. Run `coplanar_report()` before finalizing and
  fix every hit.
- **Structure must make sense.** Do not invent bars or braces that hold nothing
  (a cross bar behind a fan guard). Fixings go where they would be in reality,
  for example a fan's pivot knobs on the guard ring.
- **Panels and frames stay inside the outline.** A front frame or door must not
  exceed the body silhouette; match its chamfer to the body's (`axis_box` with
  the same chamfer, slightly inset).
- **Holes and vents are real geometry** (`cut` with box or prism cutters and a
  dark palette colour), never painted.
- **Proportions follow the reference.** Measure positions as fractions of the
  object in the image (door centre, button row height), not guesses.

## 3. Review loop with the owner

- Show front, back, a side and a three-quarter view, plus close-ups of busy areas.
- When the owner reports a problem, find the cause before fixing it. They may
  select faces in Edit Mode: read the selection with `bmesh.from_edit_mesh` and
  report what it is (which part, sizes, distance to neighbours, open edges).
- Fix the cause in the generator code and rebuild the part. Do not patch around
  it. Re-check the other views after every fix; a fix in one place must not break
  another.
- If two of the owner's wishes conflict (red from below vs red from the side),
  say so and choose the reference's intent.

## 4. Finalize and upload (when the owner says so)

**Preferred upload route (since 2026-11-06): the official Roblox Studio MCP, not the Blender plugin.** After
`finalize.py`, export the `<Name>_Export` collection to `<project>\Exports\<Name>.fbx` with
`bpy.ops.export_scene.fbx(global_scale=0.01, axis_forward="-Z", axis_up="Y", path_mode="COPY", embed_textures=True,
use_active_collection=True, bake_anim=False)` (make that layer collection active first, restore it after), then upload
with `Roblox_Studio` `open_cloud_invoke` POST `/assets/v1/assets` (assetType Model, creator groupId <your group id>, file
field `fileContent`, scopes asset:read/asset:write) and poll `/assets/v1/operations/<id>` for the `assetId`. Write the
id into the object's "Roblox Package ID" and save. The texture comes through as a SurfaceAppearance; the MeshPart
arrives unanchored. Only the approved Exports folder can be uploaded from. The plugin steps below are the fallback
when the Studio MCP isn't available.

1. Run `finalize.py` with `PARTS_COLLECTION`, `EXPORT_NAME` (PascalCase, the
   asset name), and `FIT` = the config size (or `None` to keep the modelled size).
   It saves the .blend.
2. Run `upload_roblox.py` with `OBJECT = EXPORT_NAME` and `NEW_ASSET = True` for
   a new prop (`False` to push a new version of an asset the object already has).
   Upload **one object per call**, and save between uploads. Finalize and upload in
   **separate MCP calls**, and never call `bpy.ops.outliner.select_all` from a script:
   right after the join it synced stale bases and crashed Blender 5.2 every time.
   A re-bake used to reuse the existing palette images, whose packed data still held the
   old colours; the FBX embeds the packed data, so a recoloured prop kept its old colours
   even as a new asset (Roblox dedupes textures by content). `bake_palette.py` now makes
   fresh, stamped images every bake; check the new `SurfaceAppearance.ColorMap`. A Blender crash during
   a multi-upload lost unsaved work once.
   Uploads now and then never return an id (no `Roblox Package ID` after a minute or
   two); clear your own "uploading" mark and run the upload again. Send uploads one at a
   time: several at once got rate-limited.
3. Do **not** poll the upload status. Polling with `STATUS_ONLY = True` right
   after an upload crashed Blender several times, and the plugin then never writes
   the `Roblox Package ID` back. Instead wait about 45 s outside Blender, then in a
   separate call save and read `obj.get("Roblox Package ID")` (that is the asset
   id). If it is still missing after a second wait, upload once more. If the id
   never appears, ask the owner to look the asset up in their Toolbox inventory
   and send its id; write it into that custom property (a string) and save.
4. If the plugin is logged out (`rbx.is_logged_in` false, common after a Blender
   restart), ask the owner to log in from the Roblox panel. Never handle
   credentials yourself.
5. Tell the owner: asset name and id, triangles, colour count, final size, where
   the front faces. Copies placed in Studio do not follow re-uploads; after a
   re-upload, replace placed copies by inserting the id again.

## 5. Bookkeeping

- Keep each prop's parts collection (`<Thing>_Parts`) for later edits, and hide it
  after finalizing. The export object lives in `<Export>_Export`.
- Generator code you wrote for a prop belongs in the session scratchpad if it is
  worth re-running (Blender can crash; rebuilding from saved code is fast).
- Hide previous props before building the next (`setup(..., hide_others=True)`),
  and put compared props back where they were afterwards.

## Communicating

Use the owner's language. Keep updates short:
what was built, the numbers (parts, triangles, size), what differs from the
reference, then ask whether to finalize. When the owner asks why something looks
wrong, explain the cause in plain terms (normals, coplanar faces, texture
resolution, platform limits) before fixing it.
