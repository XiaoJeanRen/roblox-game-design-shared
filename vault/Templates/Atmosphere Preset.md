---
type: atmosphere
status: draft
project:
lighting-style: Realistic
time-of-day:
mood:
date: "{{date}}"
tags:
  - atmosphere
---

# {{title}}

## Target feel
- References: ![[ ]]
- Description:

## Values (Luau)
```lua
return {
	Lighting = {
		ClockTime = 14,
		Brightness = 2,
		Ambient = Color3.fromRGB(0, 0, 0),
		OutdoorAmbient = Color3.fromRGB(70, 70, 70),
		ExposureCompensation = 0,
	},
	Atmosphere = {
		Density = 0.3,
		Offset = 0.25,
		Color = Color3.fromRGB(199, 199, 199),
		Decay = Color3.fromRGB(106, 112, 125),
		Glare = 0,
		Haze = 0,
	},
	ColorCorrection = {},
	Bloom = {},
	SunRays = {},
}
```

## Screenshots
- Player view / wide view:

## Notes

## Related
- [[Visual Style]]
