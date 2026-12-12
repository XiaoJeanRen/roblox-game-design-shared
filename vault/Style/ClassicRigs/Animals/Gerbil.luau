-- Gerbil (v1, 2026-11-27): Hopper template, from a description. Sandy body, pale belly, small round ears,
-- big hind feet, long thin tail ending in a dark tuft.
return {
	archetype = "Hopper",
	name = "Gerbil",
	scale = 0.6,
	palette = { base = "A87A4A", belly = "F2E6D0", pink = "D98A9C", nose = "C86A80", tuft = "3A2A1E", white = "FFFFFF", black = "101214" },
	body = { len = 2.4, w = 1.8, h = 1.7, pitch = 22, clear = 0.35 },
	neck = { len = 0.55, w = 1.2, d = 1.1, angle = 28 },
	head = { w = 1.5, h = 1.3, len = 1.6, up = 0.25, fwd = 0.25, muzzle = { w = 0.75, h = 0.58, len = 0.6, v = -0.3 } },
	ear = { len = 0.6, w = 0.6, t = 0.18, uv = { 0.65, -0.4 }, inner = "pink" },
	arm = { thick = 0.3, lean = 10, splay = 3, foot = { len = 0.4, h = 0.2, color = "belly" } },
	leg = { angle = 35, thigh = { len = 1.5, w = 0.6, h = 1.0 }, shin = 0.32, foot = { len = 1.8, w = 0.55, h = 0.24, out = 0.1, color = "belly" } },
	tail = { len = 3.8, w = 0.2, t = 0.2, angle = 100 },
	add = {
		Head = {
			{ "box", { 0.45, 0.45, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.28, 0.22, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, color = "nose", mat = "smooth" },
			{ "box", { 0.5, 0.05, 0.1 }, on = "muzzle", face = "right", uv = { 0.5, 0.05 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
		},
		Body = {
			{ "box", { 1.1, 1.3, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
		},
		Tail = {
			{ "box", { 0.46, 0.46, 0.9 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.25, color = "tuft" },
		},
	},
}
