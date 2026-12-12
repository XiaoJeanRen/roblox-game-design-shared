-- Antlion (v1, 2026-11-27): Insect template, the larva. Fat rounded sandy-brown abdomen much wider than the small
-- flat head, two huge curved smooth pincer jaws reaching forward from the head, short stubby legs, dark spot rows.
return {
	archetype = "Insect",
	name = "Antlion",
	scale = 1.0,
	palette = { base = "6E5230", belly = "4E3A1E", dark = "3E2A16", jaw = "2A1A0E", eye = "1A1210", white = "F6F3EA" },
	body = { len = 1.0, w = 1.5, h = 0.8, float = 0.25 },
	head = { len = 0.8, w = 1.1, h = 0.5, up = -0.1, feelers = { len = 0.3, t = 0.08, lean = 60, splay = 30 } },
	abdomen = { len = 2.6, w = 2.6, h = 1.7, up = 0.3 },
	leg = { pairs = 3, up = 0.3, rise = 10, splay = 40, thick = 0.24, fan = 30, hip = 0.25 },
	add = {
		Head = {
			-- pincer jaws: a long base reaching forward, then a tip curving inward
			{ "box", { 0.2, 0.18, 1.3 }, on = "skull", face = "front", uv = { 1.0, 0 }, sink = 0.05, color = "jaw", mat = "smooth", name = "jawR" },
			{ "box", { 0.2, 0.18, 1.3 }, on = "skull", face = "front", uv = { -1.0, 0 }, sink = 0.05, color = "jaw", mat = "smooth", name = "jawL" },
			{ "box", { 0.8, 0.16, 0.2 }, on = "jawR", face = "front", uv = { 0.6, 0 }, sink = 0.19, color = "jaw", mat = "smooth" },
			{ "box", { 0.8, 0.16, 0.2 }, on = "jawL", face = "front", uv = { -0.6, 0 }, sink = 0.19, color = "jaw", mat = "smooth" },
			{ "box", { 0.18, 0.18, 0.12 }, on = "skull", face = "top", uv = { 0.3, -0.25 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "top", uv = { 0, 0.3 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Abdomen = {
			{ "box", { 0.3, 0.3, 0.12 }, on = "abdomen", face = "top", uv = { 0.4, 0.3 }, sink = 0.05, color = "dark", mirror = true },
			{ "box", { 0.3, 0.3, 0.12 }, on = "abdomen", face = "top", uv = { 0.4, -0.2 }, sink = 0.06, color = "dark", mirror = true },
			{ "box", { 0.2, 1.6, 0.14 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
			{ "box", { 2.0, 0.8, 0.12 }, on = "abdomen", face = "right", uv = { 0, -0.3 }, sink = 0.05, color = "belly", mirror = true },
		},
	},
}
