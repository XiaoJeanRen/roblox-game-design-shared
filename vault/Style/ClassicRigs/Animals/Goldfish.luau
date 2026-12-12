-- Goldfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Small, short and fat shiny orange-gold body with a
-- gold belly, big bulging eyes on stalk-like rings, a small round mouth, and a long flowing double (forked, wide)
-- tail plus long drooping fins in paler orange. Rounder and plainer than the patchy Koi.
return {
	archetype = "Swimmer",
	name = "Goldfish",
	scale = 0.75,
	palette = { base = "E8760E", belly = "F2B22A", fin = "E58A3A", lips = "C85A10", black = "0E0B08", ring = "F5C842", shine = "FFFFFF" },
	body = { len = 2.2, w = 1.7, h = 2.0, float = 1.7, belly = { color = "belly", h = 0.35 } },
	head = { len = 1.0, w = 1.5, h = 1.6, up = 0.02,
		snout = { len = 0.35, w = 0.7, h = 0.6, v = -0.2, sink = 0.3, color = "lips" } },
	tail = { len = 0.7, w = 0.9, h = 1.1 },
	fluke = { span = 3.8, len = 2.3, t = 0.14, fork = 38, color = "fin" },
	fin = { len = 1.3, w = 0.8, t = 0.12, at = 0.25, v = -0.6, droop = 40, sweep = 35, color = "fin" },
	dorsal = { h = 1.0, len = 1.4, t = 0.14, at = 0.5, shape = "box", color = "fin" },
	add = {
		Body = {
			-- long trailing anal fins under the rear (paired, as on a fancy goldfish)
			{ "box", { 0.12, 1.3, 0.6 }, on = "body", face = "bottom", uv = { 0, -0.5 }, sink = 0.05, color = "fin" },
		},
		Head = {
			-- bulging eyes: a thick gold ring standing out of the side, black pupil, shine
			{ "box", { 0.78, 0.78, 0.36 }, on = "skull", face = "right", uv = { 0.2, 0.35 }, color = "ring", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.48, 0.48, 0.09 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "pupil", face = "right", uv = { 0.35, 0.4 }, sink = 0.03, color = "shine", mat = "smooth", mirror = true },
			-- small round mouth
			{ "box", { 0.3, 0.24, 0.09 }, on = "snout", face = "front", uv = { 0, -0.1 }, color = "black", mat = "smooth" },
		},
	},
}
