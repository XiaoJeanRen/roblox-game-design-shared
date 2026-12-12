-- Crab (v1, 2026-11-27): Insect template, no head or abdomen. Wide flat orange-red shell with a raised top plate,
-- four leg pairs pointing out sideways, two big pincer arms (`claw`), eyes on stalks, pale belly.
return {
	archetype = "Insect",
	name = "Crab",
	scale = 0.9,
	palette = { base = "E0471F", belly = "F4B67A", tip = "3A1A14", black = "141012", white = "F6F3EA" },
	body = { len = 2.2, w = 3.6, h = 0.9, float = 0.7 },
	leg = { pairs = 4, up = 1.0, rise = 30, splay = 30, thick = 0.3, yaws = { 22, 5, -12, -30 }, at = { 0.38, 0.56, 0.74, 0.92 }, hip = 0.4 },
	claw = { len = 1.1, thick = 0.42, yaw = 15, size = { 1.45, 1.0, 1.0 }, fore = { len = 1.0, yaw = 80 } },
	add = {
		Body = {
			{ "box", { 3.2, 1.8, 0.25 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.05, color = "base", name = "plate" },
			{ "box", { 3.0, 1.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
			{ "box", { 0.16, 0.16, 0.6 }, on = "plate", face = "top", uv = { 0.18, 0.9 }, sink = 0.1, color = "base", name = "stalk", mirror = true },
			{ "box", { 0.34, 0.34, 0.34 }, on = "stalk", face = "top", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.7, 0.14, 0.12 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "tip", mat = "smooth" },
		},
	},
}
