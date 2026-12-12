---
type: sop
area: 3d
updated: 2026-12-12
---

# 3D Model Workflow

> **Main method (decided 2026-11-17, [[3D Method Evaluation]]): Claude + Blender MCP builds the model from references, one mesh per material, and colours and Roblox materials / MaterialVariants are applied in Studio.** In the semi-realistic style lighting and materials carry the atmosphere ([[Semi-Realistic Atmosphere Style]]). AI generators (Tripo) are no longer used. Wearable gear continues in [[Wearable Gear Workflow]]. Per-model records go in `Assets/` (template: `Templates/Asset Record`).

## 1. Brief and references
- Write down: purpose, in-game size in studs (character ≈ 5 studs tall), how close the player sees it, and where the front is.
- References: the owner's, or **four views (front/left/right/back) made with Codex image generation** (command and rules in [[3D Generation Prompts]]). Game screenshots also work. Save them to `Attachments/` and embed them in the Asset note.

## 2. Build in Blender (Claude + Blender MCP)
- Use the `roblox-props-blender` skill's helpers (`build_helpers.py`: `setup`, `finish`, `box`, `axis_box`, `prism`, `revolve`, `sweep`, `torus`, `cut`, `coplanar_report`), but **not its palette bake / join**: in the semi-realistic style every material stays its own object. Name the parts by material (`Body`, `Bumpers`, `Neon`, `Latches`...).
- Soft, semi-realistic edges: 2–3 segment bevels (a local `rbox` with `segments=2`), lathes with 32+ sides, `smooth_angle` 35–60.
- Keep the generator code in a script file next to the .blend (e.g. `build_<prop>.py`) and run it with `exec(open(...).read())`, so a rebuild is one call.
- Checks before export:
  - Run `coplanar_report()` on every parts collection. Same-material coplanar faces inside one object are harmless; anything else gets fixed.
  - **Floating details:** a bevelled shell's real face sits inside its nominal box, so panels, strips and handles placed at the nominal outline float with a hairline gap. Sink attached details 0.03–0.04 into the real face.
  - **No edge-to-edge joins between parts:** Roblox quantises each MeshPart's vertices separately, so parts that only meet edge to edge show cracks. Overlap them slightly instead.
  - Measure positions as fractions of the reference, and render a four-view sheet (the skill's `scripts/preview_views.py`) to compare with the refs.
- Triangle budget: 20,000 per MeshPart, not per model ([[3D Method Evaluation]]). Props usually land at 1–6k in total.
- Orientation: Z up, front -Y, origin at the bottom centre.

## 3. Export and upload
- One FBX per prop containing all its material objects: `global_scale=0.01, axis_forward="-Z", axis_up="Y", bake_anim=False` (+ `path_mode="COPY", embed_textures=True` only if a part keeps a texture). 1 Blender unit = 1 stud.
- Upload with Rat to the game's owning creator, only what the owner asked for: `rat --json asset upload --path <fbx> --type Model --name <Name> --description <...> --creator group:<id>` (ids and routing: [[Open Cloud Tools]]).

## 4. Prepare in Studio
- Insert with Roblox_Studio `insert_asset` into a source folder (e.g. `ServerStorage.SceneProps`), then (details in [[Studio MCP Know-how]]):
  1. Delete the `PackageLink`s.
  2. Straighten: every part to orientation 0 (front -Z), measured in the parts' own frame, while anchored and unwelded; bottom centre at the origin; set `WorldPivot`.
  3. Strip name prefixes (`SupplyCase_Body` → `Body`), remove any SurfaceAppearance on split parts.
  4. Per part: `Material` + `MaterialVariant` from the [[Material Library]] + a desaturated `Color`. Neon for self-lit strips and lamp lenses (add the light in Studio).
  5. Collision: only the main part `CanCollide`; details off, `CanTouch` off.
- Check in a **Play-mode** screenshot under the target lighting: edit-mode captures look darker than the game.
- Record in the Asset note: asset id, size, parts → material table, script and file paths, screenshots.

### Surface approach (owner decision 2026-11-16, [[PalletStack Material Test]])
- Semi-realistic: never a flat palette texture. One MeshPart per material with a Roblox Material / MaterialVariant + colour is the default. Baked PBR only if a hero prop truly needs unique detail, from real texture sources (the owner doesn't trust code-generated textures).
- Low-poly / kid games only: one mesh + palette SurfaceAppearance (the skill's low-poly mode).
- Classic stud look (used by the original owner's current games): scenery and props follow [[Classic Stud Style]] (Style topic); creatures are plate meshes (skill `roblox-plate-creatures`). "Semi-realistic is the default" below is about the `roblox-props-blender` skill's two modes, not about which look a game uses.

## Roblox limits
- One MeshPart: max 20,000 triangles. Uploaded textures max 1024 × 1024.
- `CollisionFidelity` can't be set from a script; set Box by hand if collision memory matters.

## Changelog
- 2026-11-16: Draft created; made tool-independent (Tripo is one candidate only).
- 2026-11-17: Claude's `roblox-props-blender` skill now has two modes. **Semi-realistic is the default** and points to this note; the low-poly palette flow is kept for existing low-poly projects. It also gained `rbox` (multi-segment bevel box) and `scripts/preview_views.py` (four-view sheet).
- 2026-11-17: Main method decided (Claude + Blender, split per material, Studio materials); steps rewritten from the industrial props and batch-2 props ([[Industrial Props Claude]], [[Tier Gear Set]]).
- 2026-11-24: project wording and sandbox paths generalized; edge-crack rule added from the Tripo material split test (note deleted 2026-12-12).
- 2026-12-12: classic stud look added to the surface approach (pointer to Classic Stud Style and plate creatures).

## Related
- [[3D & Gear]]
- [[3D Method Evaluation]]
- [[Wearable Gear Workflow]]
- [[Industrial Props Claude]]
- [[PalletStack Material Test]]
- [[Roblox Docs Research]]
- [[Material Library]]: where prop surfaces come from (Visual Style)
- [[Studio MCP Know-how]]: Studio import details (Tools)
