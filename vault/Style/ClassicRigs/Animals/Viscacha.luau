-- Viscacha (v1, 2026-11-27): Hopper template, from a description. Grey rabbit-like rodent with a bold black stripe
-- across the face under the eyes, very long drooping black whiskers, medium rabbit ears, a yellowish belly, and a
-- long tail whose end curls up (a box pointing up at the tail tip, with a dark tip).
return {
	archetype = "Hopper",
	name = "Viscacha",
	scale = 0.66,
	palette = { base = "6E6964", belly = "D9C278", dark = "3C3834", stripe = "121212", pale = "CFCAC2", white = "FFFFFF", black = "101214" },
	body = { len = 3.0, w = 2.2, h = 2.1, pitch = 26, clear = 0.15 },
	neck = { len = 0.7, w = 1.5, d = 1.4, angle = 25 },
	head = { w = 1.9, h = 1.5, len = 1.7, up = 0.2, fwd = 0.25, muzzle = { w = 1.1, h = 0.7, len = 0.5, v = -0.3, color = "pale" } },
	ear = { len = 1.4, w = 0.6, t = 0.16, uv = { 0.85, -0.55 }, inner = "dark", rot = { -12, 0, 18 } },
	arm = { thick = 0.36, lean = 10, splay = 3, foot = { len = 0.45, h = 0.18, color = "dark" } },
	leg = { angle = 28, thigh = { len = 1.8, w = 0.8, h = 1.1 }, shin = 0.45, ankleBack = 0.4,
		foot = { len = 1.5, w = 0.5, h = 0.24, out = 0.15, color = "dark" } },
	tail = { len = 2.4, w = 0.4, t = 0.4, angle = 80 },
	add = {
		Head = {
			-- bold black stripe across the face just under the eyes, wrapping onto the cheeks
			{ "box", { 1.7, 0.34, 0.14 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "stripe", name = "stripe" },
			{ "box", { 0.9, 0.34, 0.14 }, on = "skull", face = "right", uv = { -0.5, -0.05 }, sink = 0.07, color = "stripe", mirror = true },
			{ "box", { 0.36, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.48 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.34, 0.22, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "stripe", mat = "smooth" },
			-- very long drooping whiskers out of each side of the muzzle
			{ "box", { 1.8, 0.08, 0.08 }, on = "muzzle", face = "front", uv = { 2.4, -0.6 }, sink = 0.03, rot = { 0, 0, -22 }, color = "stripe", mat = "smooth", mirror = true },
			{ "box", { 1.7, 0.08, 0.08 }, on = "muzzle", face = "front", uv = { 2.2, -1.1 }, sink = 0.02, rot = { 0, 0, -36 }, color = "stripe", mat = "smooth", mirror = true },
		},
		Ear = {
			{ "box", { 0.46, 0.14, 0.2 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "dark" },
		},
		Body = {
			{ "box", { 1.3, 2.2, 0.16 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
			{ "box", { 1.3, 1.3, 0.14 }, on = "body", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "belly" },
		},
		-- the tail end curls up: an upright piece at the tip, then a dark tuft
		Tail = {
			{ "box", { 0.44, 0.44, 1.1 }, rel = "tail", at = { 0, -1.0, 0.5 }, color = "base", name = "curl" },
			{ "box", { 0.5, 0.5, 0.4 }, rel = "curl", at = { 0, 0, 0.45 }, color = "dark" },
		},
	},
}
