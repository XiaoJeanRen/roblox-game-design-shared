-- Degu (v1, 2026-11-27): Hopper template, from a description. Slim brown rodent: narrow body longer than tall,
-- yellow ring around each eye, large rounded ears, long thin tail ending in a black brush tip.
return {
	archetype = "Hopper",
	name = "Degu",
	scale = 0.6,
	palette = { base = "4E3826", belly = "A89070", ring = "C8A030", pink = "B08878", black = "101214", white = "FFFFFF", nose = "2A2018" },
	body = { len = 3.2, w = 1.8, h = 1.8, pitch = 12 },
	neck = { len = 0.5, w = 1.4, d = 1.3, angle = 20 },
	head = { w = 1.7, h = 1.4, len = 1.7, up = 0.2, fwd = 0.2, muzzle = { w = 0.8, h = 0.55, len = 0.5, v = -0.35 } },
	ear = { len = 0.95, w = 0.9, t = 0.18, uv = { 0.7, -0.5 }, inner = "pink", rot = { -8, 0, 0 } },
	arm = { thick = 0.35, lean = 8, splay = 4, foot = { len = 0.45, h = 0.2, color = "pink" } },
	leg = { angle = 20, thigh = { len = 1.2, w = 0.65, h = 1.0 }, shin = 0.38, foot = { len = 1.0, w = 0.45, h = 0.22, color = "pink" } },
	tail = { len = 3.6, w = 0.3, t = 0.3, angle = 82, color = "base" },
	add = {
		Head = {
			{ "box", { 0.5, 0.5, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.3 }, sink = 0.04, color = "ring", name = "ring", mirror = true },
			{ "box", { 0.3, 0.32, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.26, 0.18, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, color = "nose", mat = "smooth" },
		},
		Ear = {
			{ "box", { 0.6, 0.16, 0.2 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "base" },
		},
		Body = {
			{ "box", { 1.2, 2.4, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
		},
		Tail = {
			{ "box", { 0.5, 0.9, 0.5 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "black" },
		},
	},
}
