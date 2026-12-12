-- Beluga (v1, 2026-11-27): Swimmer template, up-down swim. All white chubby body with no dorsal fin (a low back
-- ridge only), a big rounded forehead melon built from stacked boxes on the skull front and top, a short beak under
-- it with a grey smile line that curls up at the corners, small dark eyes, short paddle flippers and a level fluke.
return {
	archetype = "Swimmer",
	name = "Beluga",
	scale = 0.85,
	swim = "updown",
	palette = { base = "DCDED8", line = "45403B", black = "0E0D0C", shine = "FFFFFF" },
	body = { len = 3.8, w = 2.8, h = 2.7, float = 1.4 },
	head = { len = 1.7, w = 2.4, h = 2.2, up = 0.0,
		snout = { len = 0.6, w = 1.3, h = 0.55, v = -0.72, sink = 0.3 } },
	tail = { len = 1.7, w = 2.0, h = 1.9, seg2 = { len = 1.1, w = 1.3, h = 1.1 } },
	fluke = { span = 3.0, len = 1.0, t = 0.25, level = true, fork = 15 },
	fin = { len = 1.0, w = 0.8, t = 0.24, at = 0.2, v = -0.6, droop = 30, sweep = 15 },
	add = {
		Body = {
			-- low back ridge where a dorsal would be
			{ "box", { 0.5, 1.6, 0.2 }, on = "body", face = "top", uv = { 0, -0.2 }, sink = 0.05, color = "base" },
		},
		Head = {
			-- the melon: a bulge on the upper front, a smaller one on it, and a dome on top
			{ "box", { 2.0, 1.2, 0.5 }, on = "skull", face = "front", uv = { 0, 0.3 }, sink = 0.1, color = "base", name = "melon" },
			{ "box", { 1.5, 0.8, 0.3 }, on = "melon", face = "front", uv = { 0, 0.05 }, sink = 0.08, color = "base", name = "melon2" },
			{ "box", { 1.9, 1.3, 0.3 }, on = "skull", face = "top", uv = { 0, 0.25 }, sink = 0.08, color = "base" },
			-- eyes behind the beak corners
			{ "box", { 0.38, 0.38, 0.09 }, on = "skull", face = "right", uv = { 0.35, -0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
			-- smile: a line along the beak side, curling up at the corner on the skull
			{ "box", { 0.6, 0.13, 0.09 }, on = "snout", face = "right", uv = { 0, -0.2 }, color = "line", mat = "smooth", mirror = true },
			{ "box", { 0.13, 0.3, 0.09 }, on = "snout", face = "right", uv = { -0.6, 0.15 }, sink = 0.04, color = "line", mat = "smooth", mirror = true },
			{ "box", { 1.1, 0.13, 0.09 }, on = "snout", face = "front", uv = { 0, -0.2 }, color = "line", mat = "smooth" },
		},
	},
}
