---
type: sop
area: atmosphere
updated: 2026-12-12
---

# Atmosphere Workflow

> How a scene's lighting is made and judged. One note per preset or scene test (template: `Templates/Atmosphere Preset`) in `Atmosphere/`. Each style has its own values: section 2 is the dark semi-realistic look ([[Semi-Realistic Atmosphere Style]], The Storage's forms, Pressure / Doors light); the bright classic stud look is in [[Classic Stud Daylight]]. Studio tool details: [[Studio MCP Know-how]].

## 1. Define the target
- References (game screenshots, film, photos) in `Attachments/`; write the intended feel: time of day, weather, colour temperature, visibility.

## 2. Dark semi-realistic style (Pressure / Doors), from owner-approved scene tests 2026-11-17
Values below are for this style. Other styles get their own preset note (bright stud style: [[Classic Stud Daylight]]).
- **Dark base, every light from a visible fixture.** Indoors: `Brightness` 0 and no sun. Each light sits in a Neon part (lamp lens, panel, strip) so the source glows with Bloom, and lights only a pool around it.
- **A faint cold ambient fill**, not black (indoors `Ambient` ≈ 18,22,30), so dark areas keep their shapes. Pure black ambient is too dark.
- **Cold key, warm/red accents:** blue-white fixtures (≈ 200,225,255) against amber lamps, red alarm lamps, orange neon strips, a teal tank. Saturated colour only on light sources and one accent prop.
- **A light, slightly glossy floor** catches the pools so the floor reads in the dark; walls and ceilings stay dark.
- Grading: blue tint (TintColor ≈ 220,233,255), Saturation -0.1 to -0.2, Contrast +0.15, Bloom ≈ 1 / Size 24–30 / Threshold ≈ 1.
- Outdoors at night: moonlight `Brightness` ≈ 1.6, `OutdoorAmbient` ≈ 84,98,124, exposure ≈ +0.45, a lighter fog colour, so silhouettes separate from the sky. Darker versions read as pure black. (Unverified, seen once: [[Night Deck Test]].)
- Fake volumetric beams for floodlights: 1–3 Beams from the lens (transparency 0.82 → 1, width 1 → 11–14) plus dust particles.
- Approved presets: [[Warehouse Pressure Test]] (`PressureCold`, pass 4), [[Night Deck Test]] (`NightDeck`, pass 2), [[Lab Pressure Test]] (`LabCold`). Older: [[Warm Interior Test]]. Other style: [[Classic Stud Daylight]].

## 3. Build and tune in Studio
- New places use `Lighting.LightingStyle` (Soft / Realistic) + `PrioritizeLightingQuality`; never the legacy `Lighting.Technology`.
- Properties:
  - Lighting: ClockTime, Brightness, Ambient, OutdoorAmbient, EnvironmentDiffuseScale, EnvironmentSpecularScale, ExposureCompensation
  - Atmosphere: Density, Offset, Color, Decay, Glare, Haze
  - Sky: skybox, sun and moon
  - Post: Bloom, ColorCorrection, SunRays, DepthOfField
  - Coming (Pending in release 748, unverified): `ColorCorrectionEffect.ColorLutContent` + `ColorLutIntensity` grade the
    whole image with a 1024x32 lookup texture, and a Realistic Light Attenuation Mode. Once Live, test a LUT made from an
    approved preset's grade. Status: [[Roblox Updates]].
  - Local lights: PointLight / SpotLight / SurfaceLight with Shadows on, attached to visible fixtures
- Scene tests are built by scripts in `3D-Tests/Scenes/` (`warehouse_build`, `deck_build`, `lab_build`), served on localhost and run through robloxstudio `execute_luau`. Presets live in `warehouse_lighting.luau` (global `PRESET` = PressureCold / NightDeck / LabCold / WarmInterior). Lighting is global per place, so switch the preset when you look at another scene.
- **No Z-fighting** (owner rule): the build scripts run `zfight_check.luau` with `ZF_FIX` in a loop until 0 hits. Never build a floor flush with the Baseplate.
- **Judge brightness from Play-mode screenshots**, not edit-mode captures (they look darker than the game). The owner judges the result; tune in small steps, and if one step barely changes anything, make the next one bigger.
- Props for scenes follow [[3D Model Workflow]] (example: [[Industrial Props Claude]]).

## 4. Light events (Doors / Pressure style)
- `3D-Tests/Scenes/light_events.server.luau`: a scene-generic server Script, added by the build scripts as `<Scene>.LightEvents`.
  - Random **flicker** every 6–15 s.
  - **Power outage** every ~50 s or when the scene attribute `TriggerOutage` is set to true: fixtures stutter and die, `Lighting.Ambient` drops to 30%, the alarm pulses with a spinning red beacon, and after 9 s the fixtures return one by one.
- Marking: a part with attribute `Alarm = true` is the alarm lamp; anything under `OutageKeep = true` stays lit (emergency / self-powered: a glowing tank, a keypad). All other lights in the scene are fixtures.

## 5. Save as preset
- Write the final values as a Luau table in the preset note so they can be applied to any place, plus Play-mode screenshots (player view, wide view). Mark the owner's verdict and the approved pass.

## Performance
- Measured once on the owner's PC: up to ~20 shadow-casting local lights and ~850 parts cost 2–5 ms GPU; shadows
  added ≤ ~1 ms (data: [[Warehouse Pressure Test]]). Phones / low-end GPUs untested.
- Rule (unverified on phones): shadows only on lights players stand near.
- Measurement traps (window focus throttling, streaming, timeouts): [[Studio MCP Know-how]].

## Open questions
- [ ] Should presets also live as a code module in projects (e.g. `ReplicatedStorage.Shared.AtmospherePresets`)?

## Changelog
- 2026-12-12: header made style-neutral: no single target style; each style points to its preset note.
- 2026-11-16: Draft created.
- 2026-11-17: Principles from the three approved scene tests; scene scripts, presets, Z-fight rule, Play-mode judging, light events, performance. Tool traps moved to [[Studio MCP Know-how]].
- 2026-11-24: principles labelled as the dark style; one-off values and the GPU table moved to the test notes.
- 2026-11-24: noted upcoming LUT color grading and light attenuation mode (release 748, pending).

## Related
- [[Visual Style]]
- [[Semi-Realistic Atmosphere Style]]
- [[Warehouse Pressure Test]]
- [[Night Deck Test]]
- [[Lab Pressure Test]]
- [[Warm Interior Test]]
- [[Studio MCP Know-how]]: Studio tool rules (Tools)
