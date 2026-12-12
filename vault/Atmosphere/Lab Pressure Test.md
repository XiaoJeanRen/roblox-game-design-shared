---
type: atmosphere
status: draft
project: Game-Design (test place)
lighting-style: Realistic
time-of-day: interior (enclosed, no sun)
mood: underground lab, cold fluorescent panels, teal specimen tank, deep blue panels (Pressure)
date: 2026-11-17
tags:
  - atmosphere
---

# Lab Pressure Test

Third scene test (after [[Warehouse Pressure Test]] and [[Night Deck Test]]), so all three candidate settings exist. Built from the Pressure interiors (`ref-pressure-01/06`): deep blue wall panels, square recessed ceiling lights, bulkhead door with keypad and red lamp, desk lamps. Owner hasn't reviewed it yet. Screenshots are from a Play-mode playtest.

![[Lab Pressure Test - room.jpg]]
![[Lab Pressure Test - tank.jpg]]

## Scene
- Game-Design `Workspace.LabTest` at (-200, 0, -100), interior 48 × 32 × 14, enclosed. Script `3D-Tests/Scenes/lab_build.luau` (284 parts), 0 Z-fighting.
- Front section:
  - glossy 4 × 4 floor tiles with dark joints
  - deep blue-grey walls with a darker lower band, rail and panel seams
  - two lab benches: white cabinets, black glossy tops, glowing blue monitors, beakers, a desk lamp with a warm spot
  - lockers, a ceiling pipe run
  - security door on -Z: light frame, dark barred door, glowing keypad, cyan room sign, red warning lamp, hazard stripes
- Glass partition at z = 6 with a doorway: low wall, metal mullions, panes of transparent SmoothPlastic (not Glass, see [[Wearable Gear Workflow]] lens rule).
- Back section: **containment tank** (hero) with a glowing teal liquid (Neon + PointLight R18), glass shell, rings, struts and a cap pipe, hazard stripes; two supply cases.
- Fixtures: 3 recessed ceiling panels (SurfaceLight R20, B1.6 front / B1.0 back), 2 cold Blender wall lamps ([[Industrial Props Claude]]), monitor and keypad glows, warning lamp.

## Preset `LabCold` (in `warehouse_lighting.luau`)
```lua
Lighting = { Brightness = 0, Ambient = 20,26,34, OutdoorAmbient = 0,0,0, ExposureCompensation = 0,
	EnvironmentDiffuseScale = 0.25, EnvironmentSpecularScale = 1, GlobalShadows = true, ShadowSoftness = 0.15 }
Atmosphere = { Density = 0.18, Color = 28,40,50, Decay = 14,24,28, Haze = 0, Glare = 0 }
ColorCorrection = { TintColor = 220,238,250, Saturation = -0.1, Contrast = 0.15 }
Bloom = { Intensity = 1, Size = 24, Threshold = 1.0 }
```

## Pass 1 (2026-11-17)
- Reads like a Pressure lab: deep blue panels, glass partition with the glowing tank behind it, benches with monitor glow, hazard stripes at the door. The tank tints the back room and the glass frames teal.
- **Playtest capture trap:** the first frame after teleporting into freshly streamed content was black except the Neon surfaces, because lighting wasn't computed yet. Wait ~4 s after the content arrives before capturing.
- Z-fight fix now loops until 0 (one pass left 21 pairs: shrinking a part made new coincidences with rails and wall seams). All three build scripts loop up to 6 passes.
- Open:
  - [ ] Owner review
  - [ ] Monitor screens are very saturated (60,140,220 Neon); maybe darker with a texture
  - [ ] Light events (flicker/outage) could be reused here; the tank stays lit during an outage as the only light

## Light events + pass 2 (2026-11-17)
- Owner: "looks good". `light_events.server.luau` is now **scene-generic**: fixtures are all lights in the scene, except the part with attribute `Alarm` (pulses and gets the spinning beacon; fallback `Lights.AlarmLamp.Dome`) and anything under an `OutageKeep` attribute (emergency / self-powered lights stay on). The alarm restores its own original range, brightness, colour and CFrame. The warehouse and lab both use it (`LabTest.LightEvents`).
- Lab marks: the tank liquid and keypad have `OutageKeep`, the door's warning lamp has `Alarm`. Monitor screens toned down to Neon 30,85,140.
- Playtest outage (3.5 s after the trigger): 9 lights off, 3 on (tank, keypad, alarm). The tank's teal light through the glass is the only room light, and the red beacon sweeps the floor by the door. Very strong.

![[Lab Pressure Test - power outage.jpg]]

## Related
- [[Warehouse Pressure Test]]
- [[Night Deck Test]]
- [[Atmosphere Workflow]]
- [[Semi-Realistic Atmosphere Style]]
- [[Visual Style]]
