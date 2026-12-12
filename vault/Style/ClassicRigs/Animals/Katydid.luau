-- Katydid (v1, 2026-11-27): Insect template. Leaf-green bush cricket: tall leaf-shaped wing plates standing up
-- along both abdomen sides like a roof, a dark vein ridge on top, very long thin feelers, big side eyes and long
-- hind legs (raw boxes in add.LegC, same geometry as the Grasshopper's, written for the +X side).
return {
	archetype = "Insect",
	name = "Katydid",
	scale = 0.95,
	palette = { base = "4C9A1E", wing = "2F6E12", vein = "1C4208", light = "C8DA5A", eye = "4A2A10", white = "F6F3EA", mouth = "6A4A1E" },
	body = { len = 1.4, w = 1.0, h = 0.9, float = 0.7 },
	head = { len = 0.8, w = 0.85, h = 1.0, up = 0.15, feelers = { len = 3.2, t = 0.07, lean = 30, splay = 25 } },
	abdomen = { len = 3.0, w = 0.85, h = 0.7, up = 0 },
	leg = { pairs = 3, up = 0.55, rise = 35, splay = 25, thick = 0.18, yaws = { 35, 10, -30 }, at = { 0.2, 0.6, 0.95 }, hip = 0.35 },
	add = {
		Head = {
			{ "box", { 0.45, 0.5, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.45, 0.28, 0.14 }, on = "skull", face = "front", uv = { 0, -0.7 }, sink = 0.05, color = "mouth", mat = "smooth" },
		},
		Abdomen = {
			-- leaf wings: tall plates on each side, rising well above the back, pointed rear tip
			{ "box", { 3.3, 1.7, 0.12 }, on = "abdomen", face = "right", uv = { -0.05, 0.55 }, sink = 0.04, color = "wing", name = "wing", mirror = true },
			{ "box", { 3.0, 0.1, 0.14 }, on = "wing", face = "right", uv = { 0, 0.1 }, sink = 0.06, color = "vein", mirror = true },
			{ "box", { 0.1, 1.2, 0.14 }, on = "wing", face = "right", uv = { -0.2, 0 }, sink = 0.06, color = "vein", mirror = true },
			{ "box", { 0.1, 1.0, 0.14 }, on = "wing", face = "right", uv = { 0.25, 0 }, sink = 0.06, color = "vein", mirror = true },
			{ "box", { 0.3, 2.9, 0.22 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.05, color = "light" },
		},
		Body = {
			{ "box", { 1.16, 0.4, 1.0 }, { 0, 0.35, -0.1 }, "base", rel = "body", name = "saddle" },
			{ "box", { 0.9, 0.14, 0.12 }, on = "saddle", face = "right", uv = { 0, -0.5 }, sink = 0.05, color = "light", mirror = true },
		},
		LegC = {
			{ "box", { 0.36, 0.5, 2.7 }, { 0.6, 1.9075, 1.515 }, "base", rot = { -44.5, 12.7, 0 }, name = "thigh" },
			{ "box", { 0.18, 0.18, 2.85 }, { 0.825, 1.46, 1.95 }, "vein", rot = { -71.5, -3.2, 0 } },
			{ "box", { 0.26, 0.14, 0.6 }, { 0.86, 0.12, 1.42 }, "vein" },
		},
	},
}
