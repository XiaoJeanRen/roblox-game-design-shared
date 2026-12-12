---
type: asset
status: uploaded
project: Game-Design (test)
method: blender-mcp
tool: Claude (Opus 5.5) modelling in Blender 5.2 via Blender MCP, build_helpers.py primitives + booleans + bevel modifiers
difficulty: medium
input: text
input-image-source:
settings: 7 separate parts, one material each, box-projected UVs (1 UV = 4 studs), no baked textures
cost: 0 (no generator credits)
faces: 5030 tris (whole model)
cleanup-minutes: 9
rating:
asset-id: "<your asset id>"
date: 2026-11-16
tags:
  - asset
  - test
  - weapon
  - claude-blender
---

# Pistol Claude Text

Test: can Claude alone, modelling in the owner's live Blender through Blender MCP, make a game-ready weapon from a **written brief only** (no reference images)? Counterpart of the Tripo text-to-3D pistols in [[3D Method Evaluation]].

## References
None (text brief only). Result views:
![[Pistol Claude Text - Blender views.png]]
![[Pistol Claude Text - Mag out.png]]

## Production
- Method / tool: Claude wrote bpy/bmesh code through Blender MCP `execute_blender_code`, checked with `look` (solid and material-preview angles). Helpers from the `roblox-props-blender` skill (`extrude_outline`, `bx`, `prism`, `cut` = exact boolean, `coplanar_report`, `floating_islands`); palette bake / `finalize.py` not used.
- Brief: generic original 9mm-style semi-auto, 0.62 x 0.42 x 0.11 studs, front -Y, Z up, origin at grip bottom centre; slide with bevels, 5-7 rear serrations, ejection port (right side), sights, muzzle; frame with 3-4 slot rail, closed trigger guard with real hole, ~15° grip with stippled insets, beavertail; trigger, slide stop, mag release, takedown, striker plate; removable magazine; under 8k tris; no logos.
- How it was built: frame = one side-profile outline extruded across X, then boolean cuts (trigger-guard hole, grip-panel recesses, magazine well along the grip axis), bevel modifier (angle-limited, 2 segments) applied; slide = chamfered cross-section extruded along Y, booleans for ejection port, 6 serrations per side, muzzle counterbore + blind bore; stipple = 4-sided pyramids on a lattice aligned to the grip axis. Whole model scaled 0.94 in Y at the end to hit the 0.62 length. Shade smooth + sharp edges by angle (32°).
- Settings: FBX export `global_scale=0.01, axis_forward=-Z, axis_up=Y, use_active_collection, bake_anim=False`; uploaded with Rat (`rat asset upload --type Model`). The asset's display name came back as `#######` (Roblox text filter on the name "Pistol Claude Text Test"; the asset itself is Approved).
- Files: `<tests>\Claude\Pistol-Text\Pistol Text Test.blend` (collection `Pistol_Parts`), `Pistol.fbx`.
- Effort: ~9 minutes wall time from empty file to Studio (~6 min building and reviewing in Blender). 17 Blender MCP calls (12 code, 5 look), ~9 Studio MCP calls.

## Parts
| Part | Material in Studio | Tris | Notes |
|---|---|---|---|
| Slide | Metal + MaterialVariant `Brushed Metal`, (78,78,80) | ~1,980 | includes barrel hood in the port and the striker plate (both move with the slide) |
| Frame | SmoothPlastic, (30,30,31) | 1,068 | includes the accessory rail (4 teeth), trigger-guard hole, mag well |
| Grip | Plastic, (34,34,35) | 800 | two stippled panels sitting in 4 mm recesses |
| Controls | Metal, (88,88,90) | 552 | slide stop (left), mag release (left), takedown tabs (both sides) |
| Magazine | Metal, (60,60,62) | 284 | body + baseplate |
| Sights | Metal, (88,88,90) | 176 | front blade, two-post rear sight |
| Trigger | Metal, (88,88,90) | 168 | curved blade |
| **Total** | | **5,030** | budget was 8,000 |

Checks: `coplanar_report` empty (no z-fighting pairs), no floating parts, final size 0.10 x 0.62 x 0.42 studs.

## Cleanup (Blender)
- Done: no cleanup needed in the usual sense; problems were fixed while building: overall length was 0.66 (grip rake pushed the grip bottom behind the slide) → scaled Y by 0.94; joined barrel-hood box brought an empty material slot (showed white) → slots cleaned.
- Problems: none left that are visible at game distance. Small things: the trigger has no safety blade, the slide nose has no front chamfer, the grip has no finger grooves; the ejection-port pocket floor is flat slide metal (barrel hood box gives it depth).

## In Studio
- Inserted with `InsertService:LoadAsset` into `Workspace.ClaudeModelTest.PistolClaudeText` on a small wooden `PistolStand` at (0, 3, 95) in the warm test room. Anchored, CanCollide off. Size correct straight from the FBX (0.10 x 0.42 x 0.62).
- The first `PivotTo` attempt flipped it upside down (my rotation maths, not the asset); fixed by rotating 180° about its length.
- Moving parts are **animation-ready**: Slide, Trigger, Magazine are separate MeshParts with clean seams. The magazine is a straight extrusion along the grip axis (~14°), so it slides out down-and-back along that axis without touching the frame (tested in Blender, see image). For a rig: Motor6D from Frame to Slide (translate along the barrel axis), Trigger (rotate/translate), Magazine (translate along grip axis).
- Screenshots:
![[Pistol Claude Text - Studio side.jpg]]
![[Pistol Claude Text - Studio rear.jpg]]

## Verdict
- Usable? Yes as a base weapon for a survival shooter at FPS/third-person distance. Clean hard-surface shapes, crisp silhouette, readable grip/slide/guard, real holes, separate moving parts, 5k tris. In the warm room it reads very dark: near-black polymer + dark metal lose the detail; give the slide a bit more value contrast or a lighter metal variant per game.
- Compared with the Tripo text-to-3D pistols ([[3D Method Evaluation]]): Tripo gave 50-56k tris, one fused mesh, 145-394 open holes and messy details, owner not satisfied, not uploaded. Claude + Blender MCP gave ~10x fewer triangles, separate animatable parts, watertight booleans, exact size/orientation/origin from the brief, and no generator cost, in about the same time. Weakness: the look is "clean generic CAD" with no organic wear or unique character; it depends on Claude knowing the object type well (works for a generic pistol, untested for unusual designs).
- **Owner verdict (2026-11-16): not satisfied with this pistol**, but fine to keep uploaded for testing.
- **Budget note:** the 8,000-tri total in the brief was too tight and wrong. Roblox's limit is 20,000 tris per MeshPart, not per model, and this project is not low-poly. Don't treat 8k as a quality ceiling for weapons; spend more triangles on rounder bevels and detail where it shows.
- Change next time: add a front slide chamfer and finger-groove front strap for more character; consider a lighter slide colour or `Brushed Stainless MV`; build the stipple as a texture-like MaterialVariant instead of pyramids if tris get tight (stipple = 800 of 5,030 tris).

## Related
- [[3D & Gear]]
- [[3D Method Evaluation]]: Tripo pistol result this compares against
- [[3D Model Workflow]]: split-by-material default used here
- [[Tier Gear Set|GasMask Tripo Single]]: same test session, Tripo side
