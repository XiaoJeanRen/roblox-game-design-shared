---
type: atmosphere
status: approved (provisional)
project: Game-Design (test place)
lighting-style: Realistic
time-of-day: interior (enclosed, no sun)
mood: dark industrial warehouse, cold fixtures with warm/red accents (Pressure / Doors)
date: 2026-11-17
tags:
  - atmosphere
---

# Warehouse Pressure Test

First scene test for the next game ([[Semi-Realistic Atmosphere Style]] → "The Storage's forms, Pressure's light"). One of three candidate settings (warehouse, lab, ship deck); the warehouse goes first because it's closest to Doors/Pressure and can reuse the crate, duffel, sleeping bag and medkit. Owner hasn't reviewed it yet.

![[Warehouse Pressure Test - pass 1.jpg]]

## Scene
- Game-Design `Workspace.WarehouseTest` at (-200, 0, 100), interior 64 × 44 × 20, enclosed (roof), floor 0.1 above the Baseplate (a coplanar floor z-fought with the Baseplate's grid texture).
- Built by script: `3D-Tests/Scenes/warehouse_build.luau` (re-run rebuilds it). Structure is Studio parts for now: concrete floor with darker bands, diamond-plate strips, dark concrete walls with plinth, steel columns, roof beams, girders, pipes, 4 red ribbed roll-up doors on +X (The Storage), 6 navy lockers, 2 shelving racks, workbench, pallet, and the props from `PropRow`.
- Fixtures (each light has a visible glowing source):
  - cold caged bulkheads (Neon 200,225,255 + PointLight R14 B1.4, shadows)
  - 2 square ceiling panels (SurfaceLight down, R24 B2.2); most of the ceiling stays black
  - amber bulkheads and a small warm lamp over each roll-up door (SpotLight R13 B1.3)
  - a red alarm lamp over a dark steel door
  - an orange-red neon accent strip
  - a yellow tripod floodlight (2 SpotLights R45 B3, shadows) with a fake volumetric beam (3 crossed Beams, transparency 0.82→1, width 1.2→11) and dust particles

## Preset `PressureCold` (Luau)
Script: `3D-Tests/Scenes/warehouse_lighting.luau` (set the global `PRESET` first; `"WarmInterior"` restores [[Warm Interior Test]] from `ServerStorage.LightingBackup_WarmInterior`). Lighting is global, so the preset also darkens the old test room.
```lua
Lighting = { Brightness = 0, Ambient = 18,22,30, OutdoorAmbient = 0,0,0, ExposureCompensation = 0,
	EnvironmentDiffuseScale = 0.2, EnvironmentSpecularScale = 1, GlobalShadows = true, ShadowSoftness = 0.15 }
Atmosphere = { Density = 0.22, Offset = 0, Color = 30,36,48, Decay = 16,20,28, Glare = 0, Haze = 0 }
ColorCorrection = { TintColor = 222,233,255, Saturation = -0.15, Contrast = 0.15, Brightness = 0 }
Bloom = { Intensity = 1, Size = 26, Threshold = 1.0 }
SunRays / DepthOfField disabled
```

## Owner review (2026-11-17)
- Looks good; the Roblox Parts blend in well with the lighting. **Watch Z-fighting.**
- The crates, duffel and sleeping bag don't match an industrial warehouse; it's not a priority, so try other scenes first. (Better fits: metal cases with neon strips, lockers, drums.)
- Wants more **open** scenes too → [[Night Deck Test]].
- Z-fighting: `3D-Tests/Scenes/zfight_check.luau` lists every pair of coplanar same-facing overlapping Part faces; with `ZF_FIX = true` it shrinks the smaller part by 0.012 on that axis. The build scripts run it at the end. The warehouse had 28 pairs (shelf ends, panel grilles, door bottom bars, lamp cages, column/beam), now 0. Dedupe must key on part objects, not names (every column is called `Column`).

## Pass 4 (2026-11-17): judged in Play mode (owner: "a bit too bright in game with all lights on")
- Pass 3 had been tuned from edit-mode captures, which look darker than the game. Now: Ambient 34,40,52 → 18,22,30, Exposure 0.5 → 0, EnvironmentDiffuse 0.3 → 0.2; cold wall lamps R20 B1.9 → R17 B1.5; ceiling panels R30 B3 → R26 B1.7 (Angle 105). Values above are pass 4.
- Play-mode result: the light pools stay on the floor and props; walls, ceiling and corners fall back to dark (between pass 1 and pass 3).
- **Owner: "Just right" (2026-11-17).** Pass 4 is the approved `PressureCold`.

![[Warehouse Pressure Test - pass 4 playtest.jpg]]

## Light events (2026-11-17) (script now scene-generic, see [[Lab Pressure Test]])
Doors/Pressure-style dynamic lighting: `3D-Tests/Scenes/light_events.server.luau`, installed by the build script as `WarehouseTest.LightEvents` (server Script, runs in playtests).
- **Flicker:** every 6–15 s one random fixture stutters for 0.6–1.4 s (light on/off at random brightness; the Neon glow part turns to dark Glass while off).
- **Power outage:** every ~50 s, or when the scene's attribute `TriggerOutage` is set to true. All fixtures stutter for ~1 s and die (fog beams and dust off too), and `Lighting.Ambient` drops to 30%. The red alarm lamp pulses (PointLight 0.4–2.6, range 18) and a red SpotLight beacon on it spins (3 rad/s). After 9 s the fixtures come back one by one, each with a short stutter.
- Verified in a Run playtest: 11 fixtures on → 3 s after the trigger 0 on, beacon on, ambient 30% → all 11 back by 17 s. No script errors.
- First look was an edit-mode recreation, wrongly assuming playtest screenshots were impossible (they only failed in Run mode). **Real playtest captures (Play mode, window in front):** normal view, then 3.5 s into the outage. The rotating beacon floods the room red as it sweeps, turning the cases and tripod into red silhouettes, which is more dramatic than the recreation.

![[Warehouse Pressure Test - playtest view.jpg]]
![[Warehouse Pressure Test - playtest outage.jpg]]
- **Edit-mode screenshots look darker than the player's view** with the same preset and spot (compare pass 3's edit capture with the playtest view). Judge brightness from Play-mode captures; the owner's "too dark" may partly come from the edit-camera views.

- Ideas next: sound (hum stops, breaker clunk, alarm), outage tied to gameplay (a monster event), flashlight for the player during outages, the strips on the cases could fade too.

## Pass 3 (2026-11-17): brighter (owner: "still too dark even inside the building")
- Ambient 0,0,0 → 34,40,52 (a faint cold fill, so dark areas keep their shapes), Exposure 0 → 0.5, EnvironmentDiffuse 0.15 → 0.3, thinner indoor haze (Density 0.32 → 0.22, lighter colour). Values above are pass 3.
- Fixtures: cold wall lamps R14 B1.4 → R20 B1.9; ceiling panels R24 B2.2 → R30 B3 (Angle 110) plus a third panel over the lockers.
- Result: the floor and props read clearly (case handles, bumpers, strips), and the ceiling and corners still fall off to dark. The floor under the panels is close to too bright; if the owner wants it darker again, lower the panels before the ambient.

![[Warehouse Pressure Test - pass 3 brighter.jpg]]

## Pass 2 (2026-11-17): industrial props
- The crates, duffel, sleeping bag and medkit were replaced by [[Industrial Props Claude]] (5 supply cases, 4 steel drums), and the Part-built wall lamps by the Blender lamp model. Rebuilt with 0 Z-fighting hits; preset `PressureCold` re-applied.

## Pass 1 (2026-11-17)
- Reads like Pressure: black ceiling and corners, cold pools on a light blue-grey floor, the floodlight beam landing on the red doors, red/amber accents.
- Fixed in pass 1: grid on the floor (coplanar with the Baseplate); floodlight aimed at a wall; roll-up doors unreadable in the dark (lamp over each door).
- Open:
  - [ ] Owner review in Studio (walk it in a playtest; judge brightness from Play-mode screenshots, not edit captures)
  - [ ] Beam edges look like flat planes from some angles (try a texture on the Beams or a soft cone mesh)
  - [ ] Replace the block-out parts with Claude + Blender models split per material (doors, lockers, shelving, fixtures) once the look is approved
  - [ ] Performance: ~14 shadow-casting lights; check on low graphics / mobile
  - [ ] Lab and ship deck scenes next

## Performance (2026-11-17, owner's PC; moved from [[Atmosphere Workflow]] 2026-11-24)
Play-mode `Stats.RenderGPUFrameTime`, ms (two readings), 60 fps cap:

| Scene | Lights on client | All shadows | Shadows off | Lights off |
|---|---|---|---|---|
| Warehouse | 13 of 16 | 3.0 / 4.0 | 2.2 / 2.6 | 3.3 / 3.4 |
| Night deck ([[Night Deck Test]]) | 22 (19 shadowed) | 4.4 / 4.1 | 5.1 / 5.1 | 4.9 / 4.9 |

## Related
- [[Atmosphere Workflow]]
- [[Semi-Realistic Atmosphere Style]]
- [[Warm Interior Test]]
- [[Visual Style]]
