-- Ladybug (v1, 2026-11-27): Insect template. Round red dome shell (abdomen + a raised top layer) with black spots
-- and a black centre line, small black thorax and head with white cheek marks, short feelers, short black legs.
local abd = {
	{ "box", { 2.0, 2.0, 0.45 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.05, color = "red", name = "dome" },
	{ "box", { 0.1, 1.96, 0.14 }, on = "dome", face = "top", uv = { 0, 0 }, sink = 0.07, color = "black" },
	{ "box", { 0.5, 0.5, 0.12 }, on = "dome", face = "top", uv = { 0.5, 0.45 }, sink = 0.04, color = "black", mirror = true },
	{ "box", { 0.42, 0.42, 0.12 }, on = "dome", face = "top", uv = { 0.45, -0.5 }, sink = 0.04, color = "black", mirror = true },
	{ "box", { 0.5, 0.45, 0.12 }, on = "abdomen", face = "right", uv = { 0.1, 0.1 }, sink = 0.04, color = "black", mirror = true },
	{ "box", { 0.4, 0.4, 0.12 }, on = "abdomen", face = "back", uv = { 0, 0.1 }, sink = 0.04, color = "black" },
}
return {
	archetype = "Insect",
	name = "Ladybug",
	scale = 0.9,
	palette = { base = "141012", red = "D21F1A", black = "141012", eye = "3A3540", white = "F6F3EA" },
	body = { len = 0.9, w = 1.7, h = 0.85, float = 0.35 },
	head = { len = 0.75, w = 1.15, h = 0.6, up = -0.1, feelers = { len = 0.55, t = 0.12, lean = 45, splay = 30 } },
	abdomen = { len = 2.5, w = 2.4, h = 1.1, up = 0.2, color = "red" },
	leg = { pairs = 3, up = 0.35, rise = 10, splay = 35, thick = 0.2, fan = 40, hip = 0.3 },
	add = {
		Head = {
			{ "box", { 0.24, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.78, -0.3 }, color = "white", name = "cheek", mirror = true },
			{ "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "front", uv = { 0.3, 0.35 }, sink = 0.06, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.35, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Body = {
			{ "box", { 0.35, 0.5, 0.14 }, on = "body", face = "top", uv = { 0.72, 0.1 }, sink = 0.07, color = "white", mirror = true },
		},
		Abdomen = abd,
	},
}
