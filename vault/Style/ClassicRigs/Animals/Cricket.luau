-- Cricket (v1, 2026-11-27): Insect template. Black-brown and low, a big rounded head with pale-ringed eyes and a
-- tan brow band, very long thin feelers sweeping back over the body, short brown wing covers on the front of the
-- abdomen, two tail prongs (cerci), and big bent hind legs: a thick thigh rising back to a knee above the abdomen and
-- a shin folding down to the ground (raw boxes in add.LegC, written for the +X side). Darker, rounder and lower
-- than the Grasshopper.
return {
	archetype = "Insect",
	name = "Cricket",
	scale = 1.0,
	palette = { base = "2A1A12", wing = "5A3620", dark = "120C0A", tan = "C89A5A", black = "0E0A08", white = "F6F3EA", patch = "D8C49A" },
	body = { len = 1.3, w = 1.3, h = 0.9, float = 0.45 },
	head = { len = 1.2, w = 1.45, h = 1.2, up = 0.1, color = "dark" },
	abdomen = { len = 2.0, w = 1.4, h = 0.8, up = 0 },
	leg = { pairs = 3, up = 0.5, rise = 30, splay = 25, thick = 0.22, yaws = { 35, 5, -30 }, at = { 0.2, 0.6, 0.95 }, hip = 0.35, color = "dark" },
	add = {
		Head = {
			-- rounding: a smaller cap on the top and the front
			{ "box", { 1.15, 0.9, 0.14 }, on = "skull", face = "top", uv = { 0, 0 }, sink = 0.05, color = "dark", name = "cap" },
			{ "box", { 0.8, 0.12, 0.14 }, on = "skull", face = "front", uv = { 0, 0.55 }, sink = 0.05, color = "tan" },
			{ "box", { 0.5, 0.5, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.3 }, color = "patch", mat = "smooth", name = "patch", mirror = true },
			{ "box", { 0.34, 0.36, 0.1 }, on = "patch", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.16, 0.16, 0.4 }, on = "skull", face = "front", uv = { 0.35, -0.65 }, sink = 0.1, rot = { 30, 0, 0 }, color = "tan", mat = "smooth", mirror = true },
			-- feelers: a short piece forward-out-up, then a very long one sweeping out and back past the body
			{ "box", { 0.1, 0.1, 0.8 }, { 0.45, 1.74, -1.6 }, "dark", rot = { -36.9, 141.1, 0 }, mirror = true },
			{ "box", { 0.08, 0.08, 5.0 }, { 1.47, 1.68, 0.49 }, "dark", rot = { 6.9, 19.35, 0 }, mirror = true },
		},
		Body = {
			{ "box", { 1.38, 0.3, 1.1 }, { 0, 0.33, 0 }, "base", rel = "body", name = "saddle" },
			{ "box", { 0.9, 0.12, 0.14 }, on = "saddle", face = "right", uv = { 0, -0.2 }, sink = 0.05, color = "tan", mirror = true },
		},
		Abdomen = {
			-- short wing covers over the front of the abdomen, with dark veins
			{ "box", { 1.48, 0.5, 1.2 }, { 0, 0.26, -0.35 }, "wing", rel = "abdomen", name = "wings" },
			{ "box", { 0.08, 1.0, 0.14 }, on = "wings", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
			{ "box", { 0.08, 0.9, 0.12 }, on = "wings", face = "top", uv = { 0.55, 0 }, sink = 0.05, color = "dark", mirror = true },
			-- tail prongs
			{ "box", { 0.12, 0.12, 1.0 }, { 0.51, 1.02, 2.67 }, "tan", rot = { -8, 19.3, 0 }, mirror = true },
		},
		LegC = {
			{ "box", { 0.42, 0.52, 1.8 }, { 0.775, 1.275, 1.15 }, "base", rot = { -35.2, 15, 0 }, name = "thigh" },
			{ "box", { 0.12, 0.6, 0.14 }, on = "thigh", face = "right", uv = { 0.25, 0 }, sink = 0.05, color = "tan" },
			{ "box", { 0.12, 0.6, 0.14 }, on = "thigh", face = "right", uv = { -0.25, 0 }, sink = 0.05, color = "tan" },
			{ "box", { 0.2, 0.2, 1.95 }, { 0.975, 0.925, 2.2 }, "dark", rot = { 64, 3.5, 0 } },
			{ "box", { 0.28, 0.16, 0.6 }, { 1.0, 0.12, 2.85 }, "dark" },
		},
	},
}
