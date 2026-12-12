-- Treehopper (v1, 2026-11-27): Insect template. Small dark green bug whose thorax carries a tall pale-green
-- thorn helmet: a hump on the body top, then a long smooth spike rising up and leaning back, with a dark tip.
-- Big red eyes on a short wide head, short pale legs.
return {
	archetype = "Insect",
	name = "Treehopper",
	scale = 0.85,
	palette = { base = "3A5A1C", helm = "86AD3E", tip = "2A1E10", leg = "B9C77A", eye = "B3261E", white = "F6F3EA" },
	body = { len = 1.4, w = 1.5, h = 0.9, float = 0.3 },
	head = { len = 0.7, w = 1.3, h = 0.7, up = 0.05, feelers = { len = 0.3, t = 0.08, lean = 30, splay = 20 } },
	abdomen = { len = 1.6, w = 1.4, h = 0.8, up = 0.1 },
	leg = { pairs = 3, up = 0.35, rise = 30, splay = 30, thick = 0.2, fan = 35, hip = 0.3, color = "leg" },
	add = {
		Head = {
			{ "box", { 0.4, 0.4, 0.14 }, on = "skull", face = "right", uv = { -0.15, 0.1 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.35 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Body = {
			{ "box", { 1.35, 2.4, 0.75 }, on = "body", face = "top", uv = { 0, -0.1 }, sink = 0.05, color = "helm", name = "hump" },
			{ "box", { 0.6, 0.6, 2.0 }, { 0, 2.45, 0.6 }, "helm", rot = { -60, 0, 0 }, mat = "smooth" },
			{ "box", { 0.34, 0.34, 0.6 }, { 0, 3.35, 1.2 }, "tip", rot = { -60, 0, 0 }, mat = "smooth" },
		},
	},
}
