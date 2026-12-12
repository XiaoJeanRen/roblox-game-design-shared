-- Cockroach (v1, 2026-11-27): Insect template. Flat, wide, glossy red-brown oval: a tan shield plate (pronotum) with
-- a dark centre reaching forward over a small dark head, wide wing covers with a seam and shine lines, a narrower
-- tail step for the oval end, two short tail prongs, long feelers sweeping out and back (raw boxes), and spiny
-- legs sprawled low and wide.
local function legAdd()
	return {
		{ "box", { 0.07, 0.07, 0.22 }, on = "lower", face = "top", uv = { 0.3, 0 }, sink = 0.04, rot = { 0, 0, 0 }, color = "spine" },
		{ "box", { 0.07, 0.07, 0.22 }, on = "lower", face = "top", uv = { -0.3, 0 }, sink = 0.04, color = "spine" },
	}
end

return {
	archetype = "Insect",
	name = "Cockroach",
	scale = 0.9,
	palette = { base = "461A0A", wing = "5A200C", shine = "8E3E1C", tan = "C8935A", dark = "26100A", leg = "3A160A", spine = "1E0E08",
		black = "0E0A08", white = "F6F3EA" },
	body = { len = 1.2, w = 2.0, h = 0.5, float = 0.35 },
	head = { len = 0.5, w = 0.8, h = 0.45, up = -0.25, color = "dark" },
	abdomen = { len = 2.6, w = 2.2, h = 0.55, up = 0.11, color = "wing" },
	leg = { pairs = 3, up = 0.9, rise = 10, splay = 55, thick = 0.18, yaws = { 45, 0, -45 }, at = { 0.15, 0.55, 0.95 }, hip = 0.3, color = "leg" },
	add = {
		Body = {
			{ "box", { 2.1, 0.16, 1.3 }, { 0, 0.3, -0.25 }, "tan", rel = "body", name = "shield" },
			{ "box", { 1.5, 0.14, 0.3 }, { 0, -0.01, -0.75 }, "tan", rel = "shield" },
			{ "box", { 1.4, 0.85, 0.12 }, on = "shield", face = "top", uv = { 0, 0.05 }, sink = 0.05, color = "dark" },
		},
		Head = {
			{ "box", { 0.28, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.1 }, color = "tan", mat = "smooth", name = "patch", mirror = true },
			{ "box", { 0.18, 0.2, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.06, 0.06, 0.09 }, on = "eye", face = "front", uv = { -0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- feelers: forward-out first, then a long piece reaching further forward
			{ "box", { 0.09, 0.09, 1.2 }, { 0.52, 0.75, -1.415 }, "leg", rot = { -14.5, 152.4, 0 }, mirror = true },
			{ "box", { 0.07, 0.07, 2.6 }, { 1.245, 1.055, -3.14 }, "leg", rot = { -6.9, 159.4, 0 }, mirror = true },
		},
		Abdomen = {
			{ "box", { 1.4, 0.44, 0.6 }, { 0, -0.02, 1.5 }, "wing", rel = "abdomen", name = "tip" },
			{ "box", { 0.08, 2.3, 0.14 }, on = "abdomen", face = "top", uv = { 0, 0.05 }, sink = 0.07, color = "dark" },
			{ "box", { 0.12, 1.6, 0.12 }, on = "abdomen", face = "top", uv = { 0.5, 0.1 }, sink = 0.05, color = "shine", mirror = true },
			-- short tail prongs
			{ "box", { 0.1, 0.1, 0.6 }, { 0.52, 0.68, 3.37 }, "tan", rot = { -5.7, 23.7, 0 }, mirror = true },
		},
		LegA = legAdd(),
		LegB = legAdd(),
		LegC = legAdd(),
	},
}
