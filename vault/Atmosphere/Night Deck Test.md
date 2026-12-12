---
type: atmosphere
status: approved (provisional)
project: Game-Design (test place)
lighting-style: Realistic
time-of-day: night (ClockTime 0.5)
mood: open cargo-ship deck at sea, night fog, sodium and cold LED fixtures
date: 2026-11-17
tags:
  - atmosphere
---

# Night Deck Test

Second scene test and the first **open** one (owner, 2026-11-17: try more open scenes besides the enclosed [[Warehouse Pressure Test]]). Same rule as the warehouse: dark base, every light from a visible fixture; outdoors, the night sky and fog give a faint fill so silhouettes read. Owner hasn't reviewed it yet.

![[Night Deck Test - pass 1 bow.jpg]]
![[Night Deck Test - pass 1 walkway.jpg]]

## Scene
- Game-Design `Workspace.DeckTest` at (-1400, 0, 100), **off the Baseplate** (it ends at |x| = 1024) on a 700 × 700 Terrain water block. Bow +X, port -Z, starboard +Z.
- Built by `3D-Tests/Scenes/deck_build.luau` (837 parts):
  - Hull 140 × 36, deck 8 above the water, red boot top, pointed bow
  - Deck plating, diamond-plate walkways, faded yellow safety lines, bulwark and railings
  - 16 corrugated shipping containers in 8 stacks of 1–3 (desaturated rust, blue, green, grey, ochre)
  - Hatch, winch and bollards
  - White superstructure with a wheelhouse (a few windows lit warm, the rest dark glass), funnel with a red band, orange lifeboat on davits (the one saturated accent)
- Fixtures:
  - yellow mast with 4 sodium floodlights (SpotLight R50 B2.4, shadows) and fake fog beams
  - 2 cold floodlights on the bridge front aimed at the containers
  - 8 cold caged deck lamps on the railing (R10)
  - an amber lamp over the bridge door
  - navigation lights: port red, starboard green, white masthead

## Preset `NightDeck` (in `3D-Tests/Scenes/warehouse_lighting.luau`)
```lua
Lighting = { ClockTime = 0.5, Brightness = 1.6, Ambient = 0,0,0, OutdoorAmbient = 84,98,124, ExposureCompensation = 0.45,
	EnvironmentDiffuseScale = 0.8, EnvironmentSpecularScale = 0.8, GlobalShadows = true, ShadowSoftness = 0.2 }
Atmosphere = { Density = 0.36, Offset = 0.3, Color = 112,128,150, Decay = 60,72,92, Glare = 0, Haze = 2.6 }
Sky = { StarCount = 300, MoonAngularSize = 9 }
ColorCorrection = { TintColor = 215,228,255, Saturation = -0.2, Contrast = 0.15 }
Bloom = { Intensity = 0.9, Size = 30, Threshold = 0.95 }
Terrain water = { WaterColor = 18,32,42, WaterReflectance = 0.55, WaterTransparency = 0.15, WaveSize = 0.5, WaveSpeed = 6 }
```

## Pass 1 (2026-11-17)
- First try (Brightness 0.35, OutdoorAmbient 26,32,44, darker fog): containers were pure black, fog invisible. Raising moonlight / sky fill, a lighter fog colour and the bridge floods fixed readability.
- Reads as a night ship: mast beams, container silhouettes, lamp pools on the walkways, lit bridge windows, fog line at the horizon.
- Open:
  - [ ] Owner review (playtest walk)
  - [ ] The sky is a flat navy; the fog doesn't glow around the lights. Try a custom night skybox, higher Haze, or rain particles.
  - [ ] The sea shows little reflection. Check from deck height in a playtest.
  - [ ] ~20 shadow-casting lights: performance check
  - [ ] Container sides along the walkways stay very dark; maybe a few small lamps on the stacks

## Pass 2 (2026-11-17): brighter outside (owner: "can the outside be brighter?")
- Moonlight Brightness 0.7 → 1.6, OutdoorAmbient 46,56,74 → 84,98,124, Exposure 0.15 → 0.45, EnvironmentDiffuse 0.5 → 0.8, lighter fog (112,128,150 / decay 60,72,92), slightly lighter water. Values above are pass 2.
- Result: the sky is a readable blue night, and the bridge, mast, containers and railings separate from the sky; the lamp pools still stand out.

![[Night Deck Test - pass 2 brighter.jpg]]

## Play-mode check (2026-11-17)
- Pass 2 was tuned from edit-mode captures; re-checked in a Play-mode playtest. The player view matches the approved look closely (readable blue night sky, silhouettes, walkway pools), so no change was needed.

![[Night Deck Test - playtest view.jpg]]

## Owner verdict (2026-11-17)
- "This is the feeling I want." Pass 2 is accepted for now; values may be retuned once the game's direction (lab / deck / warehouse) is decided.

## Related
- [[Warehouse Pressure Test]]
- [[Atmosphere Workflow]]
- [[Semi-Realistic Atmosphere Style]]
- [[Visual Style]]
