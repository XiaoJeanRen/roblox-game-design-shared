-- Orca (v1, 2026-11-27): Swimmer template, up-down swim. Big chunky black body with a white belly and chin, white
-- oval eye patch behind the eye, very tall straight dorsal with a grey saddle behind it, rounded paddle flippers,
-- white flank patch on the tail, level fluke.
return {
	archetype = "Swimmer",
	name = "Orca",
	scale = 1.0,
	swim = "updown",
	palette = { base = "16181D", white = "F2F4F6", grey = "5E5A54", black = "08090B", shine = "FFFFFF" },
	body = { len = 5.2, w = 2.8, h = 2.6, float = 1.6, belly = { color = "white", h = 0.33 } },
	head = { len = 2.2, w = 2.6, h = 2.2, up = 0.02,
		snout = { len = 0.5, w = 1.6, h = 0.8, v = -0.55, sink = 0.3 } },
	tail = { len = 2.4, w = 2.1, h = 2.0, seg2 = { len = 1.5, w = 1.3, h = 1.1 } },
	fluke = { span = 3.8, len = 1.3, t = 0.3, level = true, fork = 15 },
	fin = { len = 1.7, w = 1.2, t = 0.28, at = 0.2, v = -0.6, droop = 30, sweep = 15 },
	dorsal = { h = 2.8, len = 1.7, t = 0.4, at = 0.42 },
	add = {
		Body = {
			-- grey saddle on the back behind the dorsal
			{ "box", { 2.0, 1.2, 0.12 }, on = "body", face = "top", uv = { 0, -0.55 }, sink = 0.06, color = "grey" },
			-- the saddle runs a little way down each side so it reads from the side
			{ "box", { 1.2, 0.4, 0.1 }, on = "body", face = "right", uv = { -0.55, 0.82 }, sink = 0.05, color = "grey", mirror = true },
		},
		Tail = {
			-- white flank patch sweeping up on the side of the tail
			{ "box", { 1.3, 0.8, 0.12 }, on = "tail", face = "right", uv = { -0.1, -0.35 }, sink = 0.06, color = "white", mirror = true },
		},
		Head = {
			{ "box", { 0.36, 0.36, 0.09 }, on = "skull", face = "right", uv = { 0.5, 0.05 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
			-- white oval eye patch behind and above the eye (two boxes make the oval)
			{ "box", { 1.1, 0.45, 0.12 }, on = "skull", face = "right", uv = { -0.25, 0.45 }, sink = 0.06, color = "white", mat = "smooth", name = "patch", mirror = true },
			{ "box", { 0.75, 0.7, 0.1 }, on = "skull", face = "right", uv = { -0.25, 0.45 }, sink = 0.07, color = "white", mat = "smooth", mirror = true },
			-- white chin and throat
			{ "box", { 2.1, 1.6, 0.12 }, on = "skull", face = "bottom", uv = { 0, 0.05 }, sink = 0.06, color = "white" },
			{ "box", { 1.2, 0.35, 0.1 }, on = "snout", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "white" },
		},
	},
}
