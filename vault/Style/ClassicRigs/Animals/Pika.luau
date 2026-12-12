-- Pika (v1, 2026-11-27): Hopper template, from a description. Small egg-shaped warm sandy-brown body crouched low,
-- short round ears pressed back against the head with pale rims, no visible tail, short legs, and a bunch of green
-- grass blades held crosswise in its mouth.
return {
	archetype = "Hopper",
	name = "Pika",
	scale = 0.6,
	palette = { base = "B07E48", belly = "E6D2AA", dark = "5A3E26", rim = "F4EEE2", grass = "4F7A22", grass2 = "86B03A", nose = "3A2A20", white = "FFFFFF", black = "101214" },
	body = { len = 2.5, w = 2.2, h = 2.0, pitch = 10, clear = 0.1 },
	neck = { len = 0.55, w = 1.6, d = 1.5, angle = 30 },
	head = { w = 2.0, h = 1.6, len = 1.5, up = 0.2, fwd = 0.25, muzzle = { w = 0.9, h = 0.6, len = 0.4, v = -0.35, color = "belly" } },
	ear = { len = 0.6, w = 0.95, t = 0.22, uv = { 0.72, -0.62 }, color = "dark", rot = { -40, 0, -18 } },
	arm = { thick = 0.38, lean = 6, splay = 3, foot = { len = 0.5, h = 0.2 } },
	leg = { angle = 15, thigh = { len = 1.3, w = 0.75, h = 0.95 }, shin = 0.4, ankleBack = 0.3, foot = { len = 0.95, w = 0.5, h = 0.22, color = "belly" } },
	add = {
		Head = {
			{ "box", { 0.42, 0.44, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.26, 0.18, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "nose", mat = "smooth" },
			-- pale chin
			{ "box", { 1.3, 0.42, 0.14 }, on = "skull", face = "front", uv = { 0, -0.7 }, sink = 0.07, color = "belly" },
			-- the bunch of grass, held crosswise in the mouth: a fan of thick blades, some drooping
			{ "box", { 2.8, 0.16, 0.16 }, on = "muzzle", face = "front", uv = { 0, -0.55 }, sink = 0.14, rot = { 0, 0, 6 }, color = "grass", mat = "smooth", name = "stem" },
			{ "box", { 2.6, 0.15, 0.15 }, on = "muzzle", face = "front", uv = { 0, -0.6 }, sink = 0.19, rot = { 0, 0, -12 }, color = "grass2", mat = "smooth" },
			{ "box", { 2.4, 0.15, 0.15 }, on = "muzzle", face = "front", uv = { 0, -0.5 }, sink = 0.22, rot = { 0, 12, 22 }, color = "grass", mat = "smooth" },
			{ "box", { 2.2, 0.15, 0.15 }, on = "muzzle", face = "front", uv = { 0, -0.65 }, sink = 0.17, rot = { 0, -10, -26 }, color = "grass2", mat = "smooth" },
			{ "box", { 2.5, 0.14, 0.14 }, on = "muzzle", face = "front", uv = { 0, -0.7 }, sink = 0.25, rot = { 0, 6, 34 }, color = "grass2", mat = "smooth" },
			{ "box", { 2.3, 0.14, 0.14 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.27, rot = { 0, -6, -38 }, color = "grass", mat = "smooth" },
			{ "box", { 0.5, 0.36, 0.3 }, on = "muzzle", face = "front", uv = { 0, -0.6 }, sink = 0.12, color = "grass", mat = "smooth" },
		},
		-- pale rim around the top of each round ear
		Ear = {
			{ "box", { 0.62, 0.24, 0.12 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "rim" },
			{ "box", { 0.5, 0.5, 0.08 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.03, color = "base" },
		},
		-- egg shape: rounded caps on top, back and sides of the body box, pale chest
		Body = {
			{ "box", { 1.5, 1.8, 0.3 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.05, color = "base" },
			{ "box", { 1.6, 1.4, 0.35 }, on = "body", face = "back", uv = { 0, 0.05 }, sink = 0.05, color = "base" },
			{ "box", { 1.8, 1.3, 0.25 }, on = "body", face = "right", uv = { 0.05, 0.1 }, sink = 0.05, color = "base", mirror = true },
			{ "box", { 1.3, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
		},
	},
}
