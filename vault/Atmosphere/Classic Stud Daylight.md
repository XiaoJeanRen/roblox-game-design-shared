---
type: atmosphere
project:
updated: 2026-11-21
verdict: pending owner review
---

# Classic Stud Daylight

Bright, saturated "Roblox classic" look for young players, built in one project's place (2026-11-21) from owner reference screenshots of stud-style animal/ball games. All world edits live in the place; no code changed.

## Building blocks
- Three MaterialVariants (Plastic base, in MaterialService, samples in `Workspace.Studs`):
  - **Studs** (stud outlines): grass, ground tiles, plateau tops, leaves, paths.
  - **Inlet** (square holes): cliff dirt, rocks, baobab trunks.
  - **Universal** (mixed): wood, fences, trunks, small props, pads.
- Set every legacy surface to Smooth when a variant is applied.

## Layering recipe (what makes it read as "depth")
- **Checkerboard everything**: two shades of each colour, 12-16 stud squares (ground tiles, cliff blocks).
- **Cliff wall** = 12-stud cube blocks on the face, checker dirt; the top 0.5-2 blocks per column are grass, with the depth randomised per column in half-block steps = jagged "grass drips" over dirt. Body behind is one dirt part + one grass plateau slab (cheap).
- **Relief (owner request 2026-11-21)**: grass face blocks stick out **1 stud** from the dirt (2 was tried and judged too much) (drips and top lip overhang and cast a shadow); dirt blocks stay **flush** with each other (owner rejected random 0.5-stud dirt bumps). Grow the block along the normal and shift it by half; skip any block whose protrusion would overlap another wall (`GetPartBoundsInBox`), else corners z-fight. Bumped parts carry attribute `Bump`.
- **Two tiers**: tier 1 = 36 high, tier 2 set back 36 studs and 72 high, so a second jagged edge shows above the first.
- **Blocky props on plateaus**: round tree, acacia, baobab, cactus, pine with snow caps, dead tree with ember, lava rock with Neon crack, glass crystals, bushes, rocks, flowers.
- **Per-zone palettes** (dirt A/B, cap A/B): grass (156,98,58 / 118,224,44), savanna (196,96,66 / 226,228,70), snow (112,146,196 / 226,240,252), volcano (72,62,82 / 255,124,48), starlight (92,74,150 / 214,166,255). Pure white snow blows out; keep it ≤ ~230.

## Lighting values
```lua
Lighting = {ClockTime=14.2, GeographicLatitude=30, Brightness=2.6, ExposureCompensation=0,
  Ambient=rgb(118,122,138), OutdoorAmbient=rgb(150,156,172), EnvironmentDiffuseScale=1,
  EnvironmentSpecularScale=0.25, ShadowSoftness=0.25, LightingStyle=Soft}
Atmosphere = {Density=0.26, Offset=0.05, Color=rgb(214,232,250), Decay=rgb(150,190,235), Glare=0, Haze=0.4}
ColorCorrection "Grade" = {Saturation=0, Contrast=0.03, Brightness=0, Tint=white}  -- +0.22 saturation was judged too saturated
Bloom = {Intensity=0.3, Size=24, Threshold=2}; SunRays = {Intensity=0.035, Spread=0.6}; DepthOfField off
Terrain.Clouds = {Cover=0.55, Density=0.55}
```
- The old grey Atmosphere (Color 199,199,199, Density 0.3) was what made the scene look washed out.

## Studio note
- In Studio, edit-mode `require` of a synced ModuleScript returns a cached old copy: clone the modules into a temp folder and require the clones.

## Related
- [[Visual Style]]
- [[Atmosphere Workflow]]
- [[Classic Stud Style]]: building rules for this look
