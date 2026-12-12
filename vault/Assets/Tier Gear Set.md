---
type: asset
status: in-game
project: Game-Design (test), gear for a survival game (paused)
method: blender-mcp + ai-site (Tripo)
tool: Claude + Blender (helmets, eyes, ears, face, knees, gas mask); Tripo (vests, backpacks, belts, first helmet and mask)
date: 2026-11-16
tags:
  - asset
  - gear
  - gear-tier
---

# Tier Gear Set

The tiered wearable gear made in the Game-Design sandbox on 2026-11-16/17: one row per piece. Merged on 2026-12-12
from 12 Claude + Blender notes (`<Piece> Claude`, `GasMask Claude Gear`) and 5 Tripo notes (`Tier Gear Tripo`,
`Vest / Backpack / Helmet Tripo Multi`, `GasMask Tripo Single`); their per-piece construction narratives were not
kept (build scripts: `<tests>\Claude\GearTiers\<Piece>\build_<Piece>.py` + `gear_lib.py`,
unverified that every file is still there). Rules learned from these pieces are in [[Wearable Gear Workflow]];
the fitting history, tier table and test lineups in [[Gear Fitting Log]].

Tiers: T1 scavenged, T2 civilian, T3 tactical, T4 elite. All templates are Accessories in Game-Design
`ReplicatedStorage.Gear.<Name>` (Handle + body-matching attachment, other parts welded with classic `GearWeld`
Welds), attribute `GearSlot`; archived 2026-11-17 to the group's asset-library place `ServerStorage.Game-Design` ([[3D & Gear]]
"Archive"). Preview dummies: Game-Design `Workspace.VestTest.TierDummyT1` / `T2` / `T3` / `T4` / `NVG` and
`Workspace.TierGearDummies`.

## Claude + Blender pieces (one mesh per material, box UVs, no textures)
| Slot | Tier | Piece | Parts / tris | Asset id | Accessory | Verdict | Sheets |
|---|---|---|---|---|---|---|---|
| Helmet | T1 | worn construction hard hat | 3 parts, 25,408 | <your asset id> | `HelmetT1`, Hat, `HatAttachment` | reads as a hard hat, clearly the cheapest helmet | [[HelmetT1 Claude - refs.png\|refs]] |
| Helmet | T2 | riot helmet, clear flip-down visor, olive shell, khaki neck flap | 7 parts, 49,064 | <your asset id> | `HelmetT2`, Hat | reads as a riot helmet; visor encloses the gas mask cleanly | [[HelmetT2 Claude - refs.png\|refs]] |
| Helmet | T3 | high-cut helmet | see [[Helmet Claude Ref]] | | `HelmetClaude` | accepted | |
| Helmet | T4 | full-coverage charcoal helmet, smoked visor, jaw guard, side rails | 6 parts, 46,158 | <your asset id> | `HelmetT4`, Hat | clearly the top helmet | [[HelmetT4 Claude - refs.png\|refs]] |
| Eyes | T1 | wrap-around safety glasses, yellow brow bar | 2 parts, 8,140 | <your asset id> | `EyesT1`, Face, `FaceFrontAttachment` | cheap safety glasses; mostly in the hard hat's shadow | [[EyesT1 Claude - refs.png\|refs]] |
| Eyes | T2 | protective goggles, amber lens, olive strap | 5 parts, 6,644 | <your asset id> | `EyesT2`, Face | a step up from T1 | [[EyesT2 Claude - refs.png\|refs]] |
| Eyes | T3 | binocular NVG on a flip arm, head harness | 5 parts, 8,380 | <your asset id> | `EyesT3` (with harness); `EyesT3Helmet` (no strap, on the helmet mount, `RequiresHelmet = HelmetClaude`) | reads as NVG at a glance | |
| Ears | T1 | worn orange earmuffs, taped headband | 5 parts, 6,172 | <your asset id> | `EarsT1`, Hair, `HairAttachment` (R15 has no ear attachment) | cheap earmuffs; band hidden inside the hard hat | |
| Ears | T2 | electronic headset, boom mic, rear neckband (fits under helmets) | 4 parts, 4,788 | <your asset id> | `EarsT2`, Hair | tactical-style headset; full T3 head set stacks without clipping | [[EarsT2 Claude - refs.png\|refs]] |
| Face | T2 | half-face respirator, two cartridges | 5 parts, 9,764 | <your asset id> | `FaceT2`, Face | reads well through the riot visor | |
| Face | T3 | gas mask, side canister / chin-canister variant (chin for visored T2 / T4 helmets); built in headless Blender | 7 parts, 38,312 (chin 38,112) | side <your asset id>, chin <your asset id> | `GasMaskClaude` / `GasMaskClaudeChin`, Face | owner verdict pending; first face piece that stacks with all helmet tiers | [[GasMask Claude Gear - Blender views.png\|views]], [[GasMask Claude Gear - chin variant views.png\|chin views]] |
| Knees | T1 | soft patched knee pad (one mesh, both knees) | 4 parts, 5,064 | <your asset id> | `KneesT1Right` / `Left`, Unknown, knee rig attachments (see the workflow's knee rule) | soft, patched pad | |
| Knees | T2 | hard-shell knee pad, olive cap, rivets | 5 parts, 4,344 | <your asset id> | `KneesT2Right` / `Left` | clearly the sturdier pad | |

Worn (one image each):
![[HelmetT1 Claude - worn.jpg]]
![[HelmetT2 Claude - worn.jpg]]
![[HelmetT4 Claude - worn.jpg]]
![[EyesT1 Claude - worn.jpg]]
![[EyesT2 Claude - worn.jpg]]
![[EyesT3 Claude - worn.jpg]]
![[EarsT1 Claude - worn.jpg]]
![[EarsT2 Claude - worn.jpg]]
![[FaceT2 Claude - worn.jpg]]
![[GasMask Claude Gear - Studio T3 NVG.jpg]]
![[KneesT1 Claude - worn.jpg]]
![[KneesT2 Claude - worn.jpg]]

Findings from these pieces that became rules ([[Wearable Gear Workflow]]): lenses and visors are transparent
SmoothPlastic, not Glass (Glass refracts the face behind it); a smoked visor is tinted SmoothPlastic (Transparency
0.12, Reflectance 0.3); fit is measured in Blender on exact geometry, not with Studio raycasts; very dark rubber
reads black under warm light (the mask's (58,62,50) was raised to (86,92,72)).

## Tripo pieces (first tests, 2026-11-16)
| Slot | Tier | Piece | Tris (Tripo → decimated) | Asset id | Accessory | Verdict |
|---|---|---|---|---|---|---|
| Vest | T3 | plate-carrier vest | 50,778 → 12,183 | <your asset id> | `Vest`, Front, `BodyFrontAttachment` | best Tripo result; body accessories scale with the body better than head ones |
| Back | T3 | ~30 L survival backpack with sleeping mat | 48,237 → 12,059 | <your asset id> | `Backpack`, Back, `BodyBackAttachment` | worn over the vest |
| Helmet | (test) | high-cut helmet, first Tripo version | 51,000 → 11,216 | <your asset id> | `Helmet`, Hat, `HatAttachment` | auto-scaled into an odd head and vanished; replaced by [[Helmet Claude Ref]] |
| Face | (test) | gas mask from one image | 49,172 → 12,287 | <your asset id> | not made an Accessory | single-sided and see-through; replaced by the Claude gas mask above |

## Tripo tier half: vests, backpacks, belts, batch 2 (2026-11-17)
Moved unchanged from the former note Tier Gear Tripo (method dropped 2026-11-17; the asset ids and fit steps stay here).

### Generation (owner, 2026-11-17)
- Four-view references from `3D-Tests/Tripo/RefGen/tiers/out/` (T1/T2 belts: front + back only).
- **Tripo with triangle topology is much more stable for gear than Smart Topology Quad** (owner finding). ~50–56k tris each, textured, no rig.
- Imported into one scene: `3D-Tests/Tripo/Tiers/Tiers Import.blend` (each object has a `TierName` property).

### Processing (headless Blender, no live window touched)
1. `Tiers/prep_tier.py <Name> [FLIP=1]`: keep one object, decimate to 19.4k tris (per-mesh limit, see [[3D Method Evaluation]]), texture 1024, save `Tiers/<Name>/<Name>.blend` + `.fbx`. Backpacks need `FLIP=1` (Tripo delivered them strap side out again).
2. Material split v2 (Tripo material split test, note deleted 2026-12-12) with K=4 and merges: VestT1 `1+3`, VestT2 `2+3`, VestT4 `1+2+3`, BackpackT1 `1+2`, BackpackT2 none, BackpackT4 `3+4`, BeltT1 `1+2`, BeltT2 `2+3`, BeltT3 `1+2+3`. Single-colour gear (T4 vest, T3 belt) ends up as base + one hardware/plate group.
3. Fit on the exact R15 body: `Tiers/fit_tiers.py <T1|T2|T4|T3belt>` run on `Claude/GearTiers/_FitBase.blend`. Results and renders in `Tiers/fit/`.
   - Belts (v2, 2026-11-17): **uniform scale** (T1 1.45, T2 1.65, T3 1.75) so pouches keep their shape, then a **radial warp**: per 5° angle, ray-cast the innermost wall and push every vertex at that angle outward by the missing clearance (smoothed). Per-axis scaling had stretched the pouches 2× sideways, because R15 hips are twice as wide as deep. The warped geometry is exported (`fit/<Name>_Fit.fbx`) and uploaded again, since Studio can't reproduce a warp by resizing parts.
   - T1 fanny pack: its bag is 2/3 of the item's depth and the strap loop is far too short for R15 hips. Warping smeared the bag into a ring, and then dragged the strap into a wide sheet. Fix: place the bag's back face just in front of the hips, cut everything behind it, and build a new strap band (0.13 × 0.035) around the hips in the base fabric. Use this for any bag-on-a-short-strap item.
   - Vests (and the first belt fit): per-axis scale from horizontal ray casts so side and front/back inner walls clear the torso by 0.06. Corners are ignored: an oval vest can't clear the boxy R15 corners without becoming ~6 studs wide (first attempt). Vest heights fixed per tier (T1 2.4, T2 2.35, T4 3.0) so the belt stays visible; shoulders rest on the torso top.
   - Backpacks: uniform scale to a tier height (T1 1.8, T2 2.0, T4 2.75), then moved forward to 0.03 behind the same-tier vest, measured on the centre columns only (shoulder straps may sink in).

### Assets (Rat) and Studio
Asset ids are per creator: upload your own copy; the id cells below are placeholders.
| Item | Asset | Parts → Roblox material |
|---|---|---|
| VestT1 | <your asset id> | brown Fabric MV, dark interior Fabric MV, tape SmoothPlastic |
| VestT2 | <your asset id> | dark straps Fabric MV, navy body Fabric MV, buckles SmoothPlastic |
| VestT4 | <your asset id> | base Fabric MV, plates Plastic |
| BackpackT1 | <your asset id> | canvas, fringe, strap: Fabric MV |
| BackpackT2 | <your asset id> | 3 fabrics Fabric MV, zip pulls SmoothPlastic (orange) |
| BackpackT4 | <your asset id> | olive + dark Fabric MV, frame Metal |
| BeltT1 | <your asset id> fitted (split, unfitted: <your asset id>) | bag + new strap, fringe Fabric MV, buckle SmoothPlastic |
| BeltT2 | <your asset id> fitted (split: <your asset id>) | belt Leather, pouches Fabric MV, buckle SmoothPlastic |
| BeltT3 | <your asset id> fitted (split: <your asset id>) | Fabric MV, small dark bits SmoothPlastic |

- Templates: Game-Design `ReplicatedStorage.Gear.<Name>`: Accessory, `Handle` = the watertight base part, other parts welded with a classic Weld `GearWeld` (WeldConstraint broke on AddAccessory, see [[Gear Fitting Log]] §3b), attachment `BodyFrontAttachment` (vest, Front), `BodyBackAttachment` (pack, Back), `WaistCenterAttachment` (belt, Waist), attribute `GearSlot` Vest / Backpack / Belt.
- Preview: `Workspace.TierGearDummies.TierPackDummyT1/T2/T4` (full tier sets) and `TierPackDummyT3` (T3 vest + pack + BeltT3), joined with a `PreviewWeld` in edit mode. Unfitted split models and the fitted belt models (`BeltT1Fit` etc., placed at scale 1): `ServerStorage.TierGearSource`.

### Batch 2 (2026-11-17): face, neck, thigh, T4 belt, medkit
- References: `3D-Tests/Tripo/RefGen/batch2/out/` (four views each, rules from [[Roblox Docs Research]] §4). Owner generated 8 in Tripo; **duffel, sleeping bag and crate came out very poor and were not imported**. Imported scene: `3D-Tests/Tripo/Batch2/Batch2 Import.blend` (copy of the live Blender scene, `TierName` set). Raw five-angle sheet: `Batch2/raw_sheet.png` (`Batch2/views.py` + `grid.py`).
- Prep as above (`Batch2/prep.py` = `prep_tier.py`; output still lands in `Tiers/<Name>`), 46–53k → 19.4k tris.
- Splits: FaceT1 `1+3+4` (denim + patches), LegT3 `2+3,1+4` (olive + dark), BeltT4 `1+2+3` (black + buckle), Medkit `1+3` (olive, black trim, white band). **NeckT2 not split**: its brown stripe broke into jagged pieces, so the scarf keeps its baked texture (single mesh with SurfaceAppearance). **Medkit band**: decimation smeared the texture into spikes and the large triangles made the split edge jagged even from geometry; `Batch2/fix_band.py` bisects the base mesh at the band's top/bottom/side planes and rebuilds the band from front-facing faces (straight edges). Use this for any flat painted stripe.
- Fit: `Tiers/fit_batch2.py <names>` on `_FitBase.blend` (reuses fit_tiers.py's helpers via exec). Renders `Tiers/fit/b2_<Name>_<view>.png`.
  - FaceT1: z ×0.85, snug scale around the head (CLR 0.03), front cloth inner wall at head front + CLR, radial warp, bottom at chin (-0.62 from head centre).
  - NeckT2: snug around the head (CLR 0.04), then `thin_ring` k=0.5 (the Tripo roll was twice as thick as useful, 2.2 studs wide > shoulders), height 0.55, resting on the torso top, warp. Final 1.86 × 0.55.
  - LegT3: turned -90° (pouches → character's right/outer thigh), height 1.2, clip at belt height, panel CLR 0.03 off the thigh, warp below the hanger, then `leg_loops` adds two closed rounded-rectangle strap loops at the Tripo stubs' heights (the generated straps were open C stubs that didn't reach round the R15 thigh).
  - BeltT4: fixed scale 1.8 + warp (snug-on-depth gave 2.27 → 3 studs wide).
- **Studio import lesson:** Rat-uploaded multi-mesh models arrive with every part at orientation (0,180,0). Turn the whole set 180° about Y around its own bbox centre **while the parts are still anchored and unwelded** (in the source model), then place the centre at head + (-bx, bz, by). Turning welded parts afterwards dragged them (and through the preview weld, the dummy body) out of place. `GetBoundingBox()` returns the 180° pivot rotation, so don't build the turn from its rotation (it cancels out).

| Item | Asset (fitted) | Parts → Roblox material | Accessory |
|---|---|---|---|
| FaceT1 | <your asset id> | denim (79,101,125), patches (155,115,93): Fabric MV | Face, `FaceFrontAttachment`, slot Face |
| NeckT2 | <your asset id> | one textured mesh, Fabric | Neck, `NeckAttachment` (UpperTorso), slot Neck |
| LegT3 | <your asset id> | olive (84,91,56), straps (34,35,33): Fabric MV | Unknown, `RightThighGearAttachment` (create on RightUpperLeg at equip, see [[Wearable Gear Workflow]] batch-2 playtest), slot Leg |
| BeltT4 | <your asset id> | black (44,46,48) Fabric MV, buckle (138,142,143) SmoothPlastic | Waist, `WaistCenterAttachment`, slot Belt |
| Medkit (prop) | <your asset id> | olive (59,64,42), trim (31,31,29) Fabric MV; band (188,189,185) SmoothPlastic | plain anchored model |

- Templates in `ReplicatedStorage.Gear`, preview on `Workspace.TierGearDummies.Batch2Dummy` (x = -6), medkit next to it; source models `ServerStorage.TierGearSource.<Name>Fit` / `Medkit` (PackageLinks removed).
- **Duffel, sleeping bag, crate: built by Claude in Blender, textured by Tripo (owner idea, 2026-11-17).** Tripo had 260 credits left, and texturing an uploaded model at 2K costs only 10. Built from the four-view references with the props skill helpers plus 2-segment bevels and lathes (softer, semi-realistic). Scripts: `Batch2/props/build_crate.py`, `build_soft.py` (duffel + sleeping bag), `preview.py` (four-view Workbench sheet). Each prop is joined into one mesh, smart-UV'd, bottom-centre origin, front -Y, and exported as `Batch2/props/<Name>.glb`: Crate 6.1k tris 2.52×1.96×1.6, Duffel 5.7k 2.15×0.99×1.51, SleepingBag 5.5k 1.7×0.99×0.9. Parts kept in `Batch2/props/Props.blend` (`*_Parts` / `*_Export` / `*_Split`).
  - **Not textured in Tripo after all** (owner ended Tripo, see [[3D Method Evaluation]] conclusion). Finished the new default way instead: one mesh per material (`Batch2/props/<Name>_Split.fbx`), uploaded with Rat, Roblox materials in Studio. They stand in `Workspace.PropRow` at z = 104 (behind the test rows), with the medkit; sources in `ServerStorage.TierGearSource`.

| Prop | Asset | Parts → Roblox material (colour) |
|---|---|---|
| Crate | <your asset id> | Wood: Wood + `Wood_PalletPine` (196,140,90); Metal: CorrodedMetal + `Worn Painted Metal` (120,122,126); Recess: Metal (28,28,28) |
| Duffel | <your asset id> | Canvas: Fabric + `Fabric MV` (196,165,115); Leather: Fabric + `Black Leather` (225,135,75); Zip: Metal (45,45,45) |
| SleepingBag | <your asset id> | Shell: `Fabric MV` (235,105,30); Lining: `Fabric MV` (85,85,82); Straps: `Fabric MV` (28,28,28); Buckles: SmoothPlastic (62,64,66) |

  - Only the main part of each prop collides. `Wood Table Worn` with a brown tint came out almost black under [[Warm Interior Test]] lighting; the light `Wood_PalletPine` reads better.
  - **Insert lesson:** `insert_asset` drops models at an arbitrary yaw (here 23° after my 180° turn). Straighten by measuring the parts in their own frame and setting every part to orientation 0 (front -Z), instead of assuming the (0,180,0) seen earlier.
- Playtested 2026-11-17 ([[Gear Fitting Log]] §3b, batch-2 playtest): all four bind correctly. Fixes made: the thigh rig's own attachment name (the rig name bound it to the LowerTorso), and unanchored templates. Mask and scarf overlap slightly at the chin when worn together.

### Known issues
- Fixed 2026-11-17: the stretched T2 belt pouches and the oversized T1 fanny pack (belt v2 above).
- The vest bottoms cover most of the belts' straps; only the pouches and the T1 bag show at the front.
- Backpacks are fitted to their own tier's vest; a thicker vest from another tier will clip into the pack (needs a per-vest offset in the equip code, or fit to the thickest vest).
- Leftover colour patches: BackpackT2 back panel, BeltT1 bag.
- Playtested 2026-11-17: AddAccessory works with the Weld fix and the post-equip size reset (§3b). Walking/arm motion not checked yet.

## Related
- [[3D & Gear]]
- [[Wearable Gear Workflow]]: the rules these pieces produced
- [[Gear Fitting Log]]: fitting history, tier table, test lineups
- [[Helmet Claude Ref]]: the T3 helmet
- [[R15 Test Body]]
- [[3D Method Evaluation]]: why Tripo was dropped
