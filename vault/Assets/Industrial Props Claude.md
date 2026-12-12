---
type: asset
area: 3d
method: blender-mcp
updated: 2026-11-17
---

# Industrial Props Claude

First props made the decided way ([[3D Method Evaluation]] conclusion): Claude + Blender MCP, one mesh per material, Roblox materials in Studio. Built for [[Warehouse Pressure Test]] after the owner said the crates/duffel/sleeping bag don't fit an industrial scene. Designed from the Pressure screenshots (`Attachments/ref-pressure-*`, see [[Semi-Realistic Atmosphere Style]]); no separate reference images.

![[Industrial Props Claude - case views.png]]
![[Industrial Props Claude - warehouse.jpg]]
![[Industrial Props Claude - drums.jpg]]

## Build
- Script: `3D-Tests/Scenes/props/build_industrial.py` (run in the live Blender; uses the props skill helpers + 2-segment bevels). File: `3D-Tests/Scenes/props/IndustrialProps.blend`, FBX per prop next to it.
- Checked with the skill's `coplanar_report`. Its first version had floating raised panels, neon strips and side handles: they started at the box's nominal outline, but the bevelled shell face sits 0.05 inside it. Now they're sunk 0.03–0.04. The only coplanar faces left are inside one object (handle bars/posts, cage bars), same material.

| Prop | Asset | Size (studs) | Parts → Studio material (colour) |
|---|---|---|---|
| SupplyCase | <your asset id> | 4.24 × 2.04 × 2.29 | Body Metal (82,88,100); Bumpers Plastic (34,50,78); Neon Neon (255,110,60); Latches Metal (165,168,172); Seam SmoothPlastic (14,14,16) — 4.4k tris |
| SteelDrum | <your asset id> | Ø 1.97 × 2.93 | Shell CorrodedMetal + `Worn Painted Metal` (60,88,130); Bungs Metal (120,122,126) — 1.5k tris |
| BulkheadLamp | <your asset id> | 0.85 × 1.25 × 0.45 | Base Metal (36,38,43); Lens Neon (colour set per use, + PointLight); Cage Metal (24,25,29) — 1k tris |

- Studio: prepared sources in Game-Design `ServerStorage.SceneProps` (PackageLinks removed, every part orientation 0, front -Z, `WorldPivot` = bottom centre, only the main part collides). The lamp's back plate is at +Z, the lens faces -Z.
- Used by `warehouse_build.luau`: `placeSP(name, pos, yaw)` places the cases (two on the pallet, a stack of two by the lockers, one loose) and 4 drums by the roll-up doors. `bulkhead()` now clones the lamp model (back plate on the wall, lens colour + PointLight per lamp) and falls back to the old Part lamp if SceneProps is missing.

## Result (2026-11-17)
- The cases read like Pressure's: dark shell, navy bumpers, the orange strips glowing in the dark. The worn painted drums catch the floodlight well. Owner hasn't reviewed it yet.

## Related
- [[Warehouse Pressure Test]]
- [[3D Model Workflow]]
- [[Material Library]]
- [[3D & Gear]]
