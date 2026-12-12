---
type: atmosphere
status: draft
project: Game-Design (test place)
lighting-style: Realistic
time-of-day: interior (ClockTime irrelevant, enclosed room)
mood: warm hotel/workshop interior, lamp-lit
date: 2026-11-16
tags:
  - atmosphere
---

# Warm Interior Test

First working preset from the diagnosis in [[Semi-Realistic Atmosphere Style]] (step C2). Built in the Game-Design place, `Workspace.TestRoom` (64×44×16 room, door opening on the -Z wall). Owner has not reviewed it yet.

## Target feel
- References: ref-01 to ref-04 (warm hotel lobby)
- Dark base, warm pools of light from pendant lamps and wall sconces, wood everywhere.

## Values (Luau)
```lua
return {
	Lighting = {
		LightingStyle = Enum.LightingStyle.Realistic,
		PrioritizeLightingQuality = true,
		ClockTime = 12, -- irrelevant indoors
		Brightness = 2,
		Ambient = Color3.fromRGB(0, 0, 0),          -- key change vs an earlier game (was 213,254,255)
		OutdoorAmbient = Color3.fromRGB(35, 35, 40), -- was 128,128,128
		ExposureCompensation = 0.3,
		GlobalShadows = true,
		ShadowSoftness = 0.2,
	},
	Atmosphere = { Density = 0.3, Offset = 0.306, Color = Color3.fromRGB(199, 199, 199), Decay = Color3.fromRGB(92, 60, 40), Glare = 0, Haze = 0.5 },
	ColorCorrection = { TintColor = Color3.fromRGB(255, 236, 214), Saturation = -0.1, Contrast = 0.1, Brightness = 0 },
	Bloom = { Intensity = 0.8, Size = 30, Threshold = 1.2 },
	SunRays = { Intensity = 0.01, Spread = 0.1 },
}
```

## Light fixtures (in the room)
- 6 pendant lamps (grid 18 studs apart, 2.5 studs under ceiling): Neon bulb `255,190,120` + PointLight Range 20, Brightness 1.6, Shadows on; dark metal shade.
- 8 wall sconces at 9 studs high: Neon bulb `255,200,140` + PointLight Range 12, Brightness 1.2, Shadows on.
- Iteration notes: Range 24 / Brightness 1.6 with light walls → washed out, no light pools. Range 16 / Brightness 0.9 → good pools on light walls, but too dark once walls became dark wood. Dark surfaces need more light + sconces to light the walls themselves.

## Surfaces
- Floor: WoodPlanks `105,70,45`; ceiling: WoodPlanks `80,55,38` + beams Wood `55,34,22`
- Walls: Plaster `70,45,38`; wainscot panel (5 studs) Wood `85,52,32`; chair rail, skirting, crown and door frame in darker Wood

## Open
- [ ] Owner review in Studio
- [ ] Performance: 14 shadow-casting lights in one room; check on mobile / low graphics
- [ ] Try MaterialVariants (custom wood / wallpaper textures) instead of built-in materials

## Related
- [[Visual Style]]
- [[Atmosphere Workflow]]
- [[Material Library]]
