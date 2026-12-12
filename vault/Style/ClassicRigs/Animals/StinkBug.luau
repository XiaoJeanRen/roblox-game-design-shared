-- StinkBug (v1, 2026-11-27): Insect template. Flat bright green shield bug: wide body with pointed shoulder
-- spikes, a narrower abdomen tapering to the rear, a dark green triangle plate in the middle of the back, a brown
-- membrane patch at the rear, small head, banded feelers (raw boxes), 3 leg pairs.
return {
	archetype = "Insect",
	name = "StinkBug",
	scale = 1.2,
	palette = { base = "3FAE2A", plate = "143F10", membrane = "6B4424", leg = "2E7A1E", band = "E8D8A0", dark = "2A1C10",
		black = "121010", white = "F6F3EA" },
	body = { len = 1.6, w = 2.4, h = 0.6, float = 0.35 },
	head = { len = 0.5, w = 0.8, h = 0.4, up = 0.05 },
	abdomen = { len = 1.6, w = 2.0, h = 0.5 },
	leg = { pairs = 3, up = 0.4, rise = 25, splay = 25, thick = 0.2, fan = 40, hip = 0.3, color = "leg" },
	add = {
		Body = {
			-- pointed shoulders
			{ "box", { 0.6, 0.3, 0.6 }, on = "body", face = "right", uv = { 0.45, 0.1 }, sink = 0.3, rot = { 0, 45, 0 }, color = "base", mirror = true },
		},
		Abdomen = {
			{ "box", { 1.2, 0.4, 0.5 }, on = "abdomen", face = "back", uv = { 0, 0 }, sink = 0.1, color = "base", name = "rear" },
			{ "box", { 0.5, 0.3, 0.3 }, on = "rear", face = "back", uv = { 0, 0 }, sink = 0.08, color = "base" },
			{ "box", { 0.9, 0.9, 0.14 }, on = "abdomen", face = "top", uv = { 0, 0.15 }, sink = 0.07, rot = { 0, 45, 0 }, color = "plate" },
			{ "box", { 1.4, 0.25, 0.12 }, on = "abdomen", face = "top", uv = { 0, -0.82 }, sink = 0.04, color = "membrane" },
		},
		Head = {
			{ "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- banded feelers
			{ "box", { 0.1, 0.1, 0.6 }, { 0.39, 0.85, -1.39 }, "dark", rot = { 20, -30, 0 }, mirror = true },
			{ "box", { 0.1, 0.1, 0.5 }, { 0.65, 1.04, -1.84 }, "band", rot = { 20, -30, 0 }, mirror = true },
			{ "box", { 0.1, 0.1, 0.42 }, { 0.86, 1.19, -2.2 }, "dark", rot = { 20, -30, 0 }, mirror = true },
		},
	},
}
