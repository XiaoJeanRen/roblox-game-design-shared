-- Quokka (v1, 2026-11-27): Hopper template, from a description. Small round chubby warm-brown body, a pale face
-- with a wide smiling mouth line and a black nose, short round ears with dark rims, short arms, and a short thin tail.
return {
	archetype = "Hopper",
	name = "Quokka",
	scale = 0.62,
	palette = { base = "7A5232", face = "D2AE84", belly = "C8A47A", dark = "3E2A1A", nose = "141010", white = "FFFFFF", black = "101214" },
	body = { len = 2.6, w = 2.5, h = 2.4, pitch = 28, clear = 0.15 },
	neck = { len = 0.6, w = 1.7, d = 1.6, angle = 20 },
	head = { w = 2.1, h = 1.75, len = 1.6, up = 0.25, fwd = 0.25, muzzle = { w = 1.3, h = 0.75, len = 0.45, v = -0.35, color = "face" } },
	ear = { len = 0.5, w = 0.85, t = 0.2, uv = { 0.75, -0.5 }, inner = "dark", rot = { -10, 0, 22 } },
	arm = { thick = 0.42, lean = 10, splay = 3, foot = { len = 0.5, h = 0.2, color = "dark" } },
	leg = { angle = 25, thigh = { len = 1.5, w = 0.85, h = 1.15 }, shin = 0.45, ankleBack = 0.35, foot = { len = 1.3, w = 0.55, h = 0.24, color = "dark" } },
	tail = { len = 1.2, w = 0.3, t = 0.3, angle = 70 },
	add = {
		Head = {
			-- pale face panel
			{ "box", { 1.7, 1.1, 0.14 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "face", name = "facep" },
			{ "box", { 0.4, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.46, 0.28, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "nose", mat = "smooth" },
			-- wide smile: a flat middle line with corners turned up
			{ "box", { 0.7, 0.09, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, color = "nose", mat = "smooth" },
			{ "box", { 0.3, 0.09, 0.1 }, on = "muzzle", face = "front", uv = { 0.62, -0.28 }, rot = { 0, 0, 30 }, color = "nose", mat = "smooth", mirror = true },
		},
		Ear = {
			{ "box", { 0.5, 0.14, 0.12 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "dark" },
		},
		Body = {
			-- round, chubby: caps on top, back and sides, pale belly
			{ "box", { 1.8, 1.9, 0.3 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.05, color = "base" },
			{ "box", { 1.9, 1.7, 0.3 }, on = "body", face = "back", uv = { 0, 0 }, sink = 0.05, color = "base" },
			{ "box", { 1.9, 1.7, 0.25 }, on = "body", face = "right", uv = { 0.05, 0.05 }, sink = 0.05, color = "base", mirror = true },
			{ "box", { 1.5, 1.6, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
		},
	},
}
