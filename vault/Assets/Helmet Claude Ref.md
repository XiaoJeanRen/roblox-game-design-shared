---
type: asset
status: in-game
project: Game-Design (test)
method: blender-mcp
tool: Claude (Opus 5.5) modelling in Blender 5.2 via Blender MCP, parametric bmesh code (no generator, no booleans except rail slots)
difficulty: medium
input: image
input-image-source: Codex CLI `RefGen/out/helmet-front/left/right/back.png` (same refs as the Tripo helmet)
settings: 5 separate parts, one material each, box-projected UVs (1 UV = 4 studs), no textures
cost: 0 (no generator credits)
faces: 34332 tris total (largest part 18,432)
cleanup-minutes: 0
rating:
asset-id: "<your asset id>"
date: 2026-11-16
tags:
  - asset
  - test
  - gear
  - claude-blender
---

# Helmet Claude Ref

Test 2 of Claude + Blender MCP: the same high-cut helmet as [[Tier Gear Set|Helmet Tripo Multi]], built by Claude from the 4-view reference images (test 1 was the text-only [[Pistol Claude Text]]). Direct comparison with the Tripo result.

## References
`<tests>\Tripo\RefGen\out\helmet-front/left/right/back.png` (+ `helmet-single.png`). Result:
![[Helmet Claude Ref - Blender views.png]]

## Production
- Method / tool: Claude wrote bpy/bmesh code via Blender MCP `execute_blender_code`, checked with `look` against the reference views. Code kept in the .blend as text block `helm_lib` (all parts are functions of a few numbers, so the shape can be re-tuned and rebuilt in one call).
- How it was built:
  - **Shell:** a parametric dome, not a sculpt. Plan = superellipse (semi-axes 0.755 × 0.795, exponent 2.25), profile `(1-(1-h/0.98)^2.3)^(1/2.3)` (fitted to widths measured on the front view), small outward lip at the rim. The rim is a function of the angle around the helmet: front brim 0.74 below the top, step down at the temples, raised ear cut-out notch, rear skirt 1.14. Inner surface offset 0.032 along the normal; rim closed with a 5-segment half-round. Watertight, 128 × 34 grid.
  - **Rails + mount:** "conformal" extrusions: 2D outlines laid on the shell surface and pushed out along the normal, bevelled cross-section, tapered ends. Side rails follow the boomerang curve from the side views; 5 slots per rail = exact boolean recesses. Front mount plate with chamfered lower corners. 4 + 4 domed screw heads.
  - **Pads:** 9 pillows (2 front, 2 side, rear, 4 crown) shaped on the shell's inner surface, puffed inward up to 0.06.
  - **Straps:** flat ribbons (8-sided section) swept along Catmull-Rom curves: front and rear strap per side, U-shaped chin strap, padded chin cup on the wearer's right.
  - **Buckles:** quick-release buckle (body + tongue) on the chin strap, a tri-glide slider on each front strap.
- Size: 1.57 × 1.76 × 1.60 studs (W × H × D), matching the fitted Tripo helmet (1.62 × 1.78 × 1.64). Origin = bounding-box centre; front -Y.
- Files: `<tests>\Claude\Helmet-Ref\Helmet Ref Test.blend` (collection `Helmet_Export`), `Helmet.fbx`. Rat upload → **<your asset id>** (display name came back `####…` from the text filter again; asset Approved).
- Effort: **~9 minutes in Blender** (19:37 → 19:46, empty file to uploaded FBX), ~20 min total to the fitted accessory and screenshots. **16 Blender MCP code calls + 7 `look`**, ~21 Studio MCP calls (15 Luau, 5 screenshots, 1 list).

## Parts
| Part | Material in Studio | Tris | Notes |
|---|---|---|---|
| Shell | Plastic, (96,104,68) olive | 18,432 | watertight, rounded rim, real ear cut-outs |
| Pads | Fabric + MaterialVariant `Fabric MV`, (26,26,27) | 8,880 | 9 pillows, inside only |
| Straps | Fabric + `Fabric MV`, (22,22,23) | 3,192 | 4 side straps, chin strap, chin cup |
| Rails | Plastic, (27,27,28) | 2,988 | 2 side rails (5 slots each), front mount plate, 8 screws |
| Buckles | SmoothPlastic, (33,33,34) | 840 | centre buckle, 2 sliders |
| **Total** | | **34,332** | every part under 20k |

Checks: no strap, pad or buckle vertex inside the shell wall (BVH test); rail bases are sunk 6 mm into the shell on purpose (no floating, no coplanar faces).

## In Studio
- `Workspace.ClaudeModelTest.HelmetClaudeRef` on a wooden `HelmetStand` at (2.5, 2, 95), next to the pistol. Anchored, CanCollide off. Size and facing correct straight from the FBX.
- Tried `Worn Painted Metal` (CorrodedMetal MV, 10 studs/tile) on the shell for the scuffed look of the refs: its pattern is so large on a 1.6-stud helmet that it reads as camo blotches. Switched to plain Plastic. A worn look would need a small-tile worn-paint variant in the [[Material Library]].
- Accessory `ReplicatedStorage.Gear.HelmetClaude`: AccessoryType Hat, `Handle` = Shell with `HatAttachment`; the other 4 MeshParts are inside the Accessory, welded to the Handle with WeldConstraints (all Massless, no collision/query/touch). Unlike the Tripo helmet (one MeshPart), this keeps per-part materials when worn. Not yet tested with `Humanoid:AddAccessory` in a playtest. **(Updated 2026-11-17: the WeldConstraints were replaced by classic `GearWeld` Welds, because WeldConstraints break on AddAccessory; see [[Gear Fitting Log]] §3b.)**
- Fit: a copy of the dummy, `Workspace.VestTest.VestDummyClaude` (3 studs to the side of `VestDummy`, with mask, vest and backpack; its Tripo helmet preview removed). The Tripo setup on `VestDummy` is untouched, so both helmets stand side by side. Preview model `HelmetClaudePreview`, bounding-box centre 0.18 above the head centre (Tripo: 0.16).
- Fit check: the R15 head's collision is a Box, and Studio raycasts against a thin MeshPart shell use rough collision hulls, so Studio raycasts reported false intersections. Did the check in Blender instead: a rounded-box head proxy (1.16 × 1.18 × 1.16, corner radius 0.2–0.3), rays from the head centre to Shell + Pads with exact geometry: clearance ≥ 0 at scale 1.0 (worst point: top corners touch the crown pads with 0.2 radius corners, +0.05 with 0.3). The head shows at the ear cut-outs, like the Tripo helmet.
![[Helmet Claude Ref - vs Tripo front.jpg]]
(left: Claude, right: Tripo)
![[Helmet Claude Ref - worn side.jpg]]
![[Helmet Claude Ref - Studio stand.jpg]]

## Compared with the references
- Matched: overall dome and proportions (widths measured from the front view), high-cut rim with brim, temple step, ear notch and deep rear skirt; side rails with 5 slots on the correct curve; front mount plate with 4 screws; padded interior; two straps per side with sliders, chin strap, padded chin cup and centre buckle (on the correct side).
- Missed / simplified: no surface wear, scratches or edge chipping (no textures by design); rails' stepped end shapes and screw crosses simplified; straps are clean ribbons (no webbing weave, no folded ends); pads are smooth pillows (no mesh fabric); the small rear bolts on the shell sides were skipped.

## Verdict
- **Owner verdict (2026-11-16): satisfied.** First Claude + Blender MCP model the owner accepted (the text-only pistol was not). Reference images + measured proportions + parametric build made the difference.

Side-by-side (Claude's assessment):
Side-by-side with [[Tier Gear Set|Helmet Tripo Multi]]:

| | Claude + Blender (this) | Tripo multi-view |
|---|---|---|
| Shape fidelity | Proportions, rim and parts match the views; reads "clean CAD" | Very close to the refs incl. wear and small details |
| Surface detail | None baked; material + colour only, so no scratches/wear | Baked 1024² colour texture with scratches and edge wear |
| Cleanliness | Watertight, no slivers, exact size/origin/facing | 473 sliver faces, decimated 51k → 11k |
| Editability | Fully parametric: change a number (rim height, rail length, strap path) and rebuild | One fused mesh; edits mean resculpting or regenerating |
| Material control | 5 parts → any Roblox material/variant/colour per part in Studio | One MeshPart with a fixed texture |
| Tris | 34k over 5 parts (max 18.4k) | 11.2k, one part |
| Time | ~9 min Blender + ~10 min Studio | ~10 min cleanup + generation wait |
| Cost | 0 | 130 credits |

- Usable? Yes at third-person distance; it fits the R15 head with the mask and reads as the same helmet. Close up it looks cleaner and plainer than Tripo because the refs' detail lives in the texture.
- Change next time: a small-tile worn-paint / scuffed MaterialVariant for the shell (or a baked grime map from a real texture source); webbing MaterialVariant for straps; lower the shell grid (e.g. 96 × 28) if the 18k shell matters for many players on screen.

## Related
- [[3D & Gear]]
- [[Tier Gear Set]]: the tier set this helmet belongs to; the first Tripo helmet is its row "Tripo pieces" (compared above)
- [[Pistol Claude Text]]: Claude + Blender test 1 (text only)
- [[3D Method Evaluation]]
- [[Wearable Gear Workflow]]
- [[3D Model Workflow]]
- [[Material Library]]: where the per-part surfaces come from (Visual Style)
