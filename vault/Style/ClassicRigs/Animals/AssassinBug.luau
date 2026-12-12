-- AssassinBug (v1, 2026-11-27): Insect template. Long dark bug: narrow head on a thin neck, curved stabbing beak
-- tucked under the head, long legs, a red-orange rim around the flat abdomen, long feelers (raw boxes).
return {
	archetype = "Insect",
	name = "AssassinBug",
	scale = 1.2,
	palette = { base = "2A2220", rim = "C2461A", leg = "3A2E28", beak = "5A3A26", black = "121010", eyepatch = "C8B890",
		white = "F6F3EA" },
	body = { len = 1.3, w = 1.3, h = 0.55, float = 0.6 },
	head = { len = 1.0, w = 0.5, h = 0.4, up = 0.2 },
	abdomen = { len = 2.4, w = 1.7, h = 0.45 },
	leg = { pairs = 3, up = 0.7, rise = 35, splay = 30, thick = 0.14, fan = 45, hip = 0.3, color = "leg" },
	add = {
		Abdomen = {
			-- red-orange rim (wrap band slightly bigger than the host, flatter)
			{ "box", { 1.78, 0.25, 2.2 }, rel = "abdomen", { 0, -0.05, 0 }, "rim" },
			{ "box", { 1.2, 1.6, 0.12 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.05, color = "beak" },
		},
		Head = {
			{ "box", { 0.18, 0.18, 0.14 }, on = "skull", face = "right", uv = { 0.25, 0.1 }, sink = 0.04, color = "eyepatch", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- curved beak under the head: two tilted pieces
			{ "box", { 0.14, 0.7, 0.14 }, on = "skull", face = "bottom", uv = { 0, 0.35 }, sink = 0.04, rot = { 35, 0, 0 }, color = "beak", mat = "smooth", name = "beak1" },
			{ "box", { 0.1, 0.35, 0.1 }, on = "skull", face = "bottom", uv = { 0, 0.05 }, sink = 0.2, rot = { -30, 0, 0 }, color = "beak", mat = "smooth" },
			-- feelers
			{ "box", { 0.08, 0.08, 0.8 }, { 0.3, 0.9, -1.6 }, "leg", rot = { 25, -25, 0 }, mirror = true },
		},
	},
}
