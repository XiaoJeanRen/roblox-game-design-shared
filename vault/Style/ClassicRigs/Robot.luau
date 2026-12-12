-- Robot (v1, 2026-11-26): Biped template, a non-animal theme. Upright body, knee legs, arms with hands, neon details.
return {
	archetype = "Biped",
	name = "Robot",
	scale = 0.8,
	palette = { base = "9AA6B5", dark = "4B5563", accent = "FF8A1F", glow = "33E1FF", black = "14161C" },
	body = { w = 2.8, h = 2.8, d = 1.7, lean = 0, hipAt = 0.05 },
	leg = { len = 2.6, thick = 1.0, depth = 1.1, knee = true, footLen = 1.6, footH = 0.5, color = "dark", foot = "accent" },
	neck = { len = 0.8, w = 0.9, d = 0.9, angle = 0, color = "dark" },
	head = { w = 2.3, h = 1.8, len = 1.9, up = 0.35, fwd = 0 },
	arm = { len = 2.8, thick = 0.85, depth = 0.9, at = 0.9, hand = { size = 1.0, color = "dark" } },
	add = {
		Body = {
			{ "box", { 1.7, 1.1, 0.14 }, on = "body", face = "front", uv = { 0, 0.35 }, sink = 0.07, color = "dark", name = "panel" },
			{ "box", { 0.3, 0.3, 0.1 }, on = "panel", face = "front", uv = { -0.55, 0 }, color = "glow", mat = "neon" },
			{ "box", { 0.3, 0.3, 0.1 }, on = "panel", face = "front", uv = { 0, 0 }, color = "accent", mat = "smooth" },
			{ "box", { 2.9, 0.4, 1.8 }, { 0, 2.7, 0 }, "accent" },
		},
		Head = {
			{ "box", { 1.8, 0.55, 0.12 }, on = "skull", face = "front", uv = { 0, 0.15 }, color = "black", mat = "smooth", name = "visor" },
			{ "box", { 0.36, 0.3, 0.08 }, on = "visor", face = "front", uv = { 0.5, 0 }, color = "glow", mat = "neon", mirror = true },
			{ "box", { 0.16, 0.16, 0.9 }, on = "skull", face = "top", uv = { 0.6, -0.3 }, sink = 0.1, color = "dark", name = "ant" },
			{ "ball", { 0.36 }, on = "ant", face = "top", uv = { 0, 0 }, sink = 0.1, color = "accent", mat = "smooth" },
			{ "box", { 0.3, 0.9, 0.3 }, on = "skull", face = "right", uv = { 0, 0 }, sink = 0.1, color = "dark", mirror = true },
		},
		Arm = {
			{ "box", { 1.0, 0.5, 0.2 }, on = "arm", face = "right", uv = { 0, 0.75 }, sink = 0.1, color = "accent" },
		},
	},
}
