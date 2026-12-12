-- Tick (v1, 2026-11-27): Insect template. Tiny pointed head (mouthparts and two short palps) on a narrow front,
-- a big flat red-brown teardrop body widening to the back (stepped side boxes round the rear), a darker shield
-- plate on the front of the back, and four short leg pairs bunched on the front half.
local abd = {
	-- rounded rear of the teardrop
	{ "box", { 1.9, 0.62, 0.7 }, { 0, -0.04, 1.3 }, "base", rel = "abdomen", name = "rear1" },
	{ "box", { 1.1, 0.54, 0.5 }, { 0, -0.06, 1.8 }, "base", rel = "abdomen" },
	-- groove lines on the back
	{ "box", { 0.12, 1.4, 0.12 }, on = "abdomen", face = "top", uv = { 0, 0.05 }, sink = 0.05, color = "groove" },
	{ "box", { 0.12, 1.1, 0.12 }, on = "abdomen", face = "top", uv = { 0.45, -0.1 }, sink = 0.06, color = "groove", rot = { 0, 12, 0 }, mirror = true },
}

return {
	archetype = "Insect",
	name = "Tick",
	scale = 1.0,
	palette = { base = "5E2214", shield = "2A120A", groove = "3E160C", head = "2A140C", leg = "6A3A26", black = "0E0C0C", white = "F6F3EA" },
	body = { len = 1.3, w = 1.7, h = 0.6, float = 0.35 },
	head = { len = 0.55, w = 0.6, h = 0.3, up = -0.1, color = "head" },
	abdomen = { len = 2.2, w = 2.6, h = 0.72, up = 0.15 },
	leg = { pairs = 4, up = 0.75, rise = 25, splay = 35, thick = 0.2, yaws = { 50, 20, -25, -55 }, at = { 0.1, 0.4, 0.7, 0.95 }, hip = 0.3, color = "leg" },
	add = {
		Body = {
			-- dark shield plate behind the head
			{ "box", { 1.3, 1.1, 0.14 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.05, color = "shield", name = "shield" },
		},
		Head = {
			-- mouthparts and palps
			{ "box", { 0.22, 0.18, 0.45 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "head", mat = "smooth" },
			{ "box", { 0.14, 0.16, 0.4 }, on = "skull", face = "front", uv = { 0.7, 0 }, sink = 0.05, color = "leg", mirror = true },
			{ "box", { 0.12, 0.12, 0.1 }, on = "skull", face = "top", uv = { 0.5, 0.2 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
		},
		Abdomen = abd,
	},
}
