-- Grasshopper (v1, 2026-11-27): Insect template. Green, long abdomen, tall head with big side eyes and short
-- feelers, raised saddle (pronotum) on the thorax, dark folded wing covers along the back. Three leg pairs: the
-- template legs are small; the rear pair gets a big thigh rising up-back to a knee high above the back and a shin
-- folding down to the ground (raw-coordinate boxes in add.LegC, written for the +X side).
local abd = {}
for i = 0, 2 do
	table.insert(abd, { "box", { 0.95, 0.8, 0.1 }, { 0, 0, -0.2 + i * 0.55 }, "dark", rel = "abdomen" })
end
table.insert(abd, { "box", { 0.56, 2.7, 0.16 }, on = "abdomen", face = "top", uv = { 0.58, 0.05 }, sink = 0.05, color = "wing", mirror = true })
table.insert(abd, { "box", { 0.08, 2.86, 0.24 }, on = "abdomen", face = "top", uv = { 0, 0.05 }, sink = 0.09, color = "dark" })

return {
	archetype = "Insect",
	name = "Grasshopper",
	scale = 1.0,
	palette = { base = "3E7A16", wing = "2C5410", dark = "1E3A0C", light = "B5CC3A", eye = "3A2614", white = "F6F3EA", mouth = "6A4A1E" },
	body = { len = 1.4, w = 1.0, h = 0.9, float = 0.7 },
	head = { len = 0.8, w = 0.9, h = 1.1, up = 0.15, feelers = { len = 0.9, t = 0.1, lean = 50, splay = 25 } },
	abdomen = { len = 3.0, w = 0.85, h = 0.7, up = 0 },
	leg = { pairs = 3, up = 0.55, rise = 35, splay = 25, thick = 0.2, yaws = { 35, 10, -30 }, at = { 0.2, 0.6, 0.95 }, hip = 0.35 },
	add = {
		Head = {
			{ "box", { 0.5, 0.55, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.5, 0.3, 0.14 }, on = "skull", face = "front", uv = { 0, -0.7 }, sink = 0.05, color = "mouth", mat = "smooth" },
			{ "box", { 0.6, 0.14, 0.12 }, on = "skull", face = "front", uv = { 0, 0.35 }, sink = 0.05, color = "light" },
		},
		Body = {
			{ "box", { 1.16, 0.4, 1.0 }, { 0, 0.35, -0.1 }, "base", rel = "body", name = "saddle" },
			{ "box", { 1.0, 0.14, 0.12 }, on = "saddle", face = "right", uv = { 0, -0.5 }, sink = 0.05, color = "light", mirror = true },
		},
		Abdomen = abd,
		LegC = {
			{ "box", { 0.42, 0.55, 2.7 }, { 0.6, 1.9075, 1.515 }, "base", rot = { -44.5, 12.7, 0 }, name = "thigh" },
			{ "box", { 0.12, 0.6, 0.14 }, on = "thigh", face = "right", uv = { 0.2, 0 }, sink = 0.05, color = "dark" },
			{ "box", { 0.12, 0.6, 0.14 }, on = "thigh", face = "right", uv = { -0.3, 0 }, sink = 0.05, color = "dark" },
			{ "box", { 0.22, 0.22, 2.85 }, { 0.825, 1.46, 1.95 }, "dark", rot = { -71.5, -3.2, 0 } },
			{ "box", { 0.3, 0.16, 0.65 }, { 0.86, 0.12, 1.42 }, "dark" },
		},
	},
}
