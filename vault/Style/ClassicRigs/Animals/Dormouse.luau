-- Dormouse (v1, 2026-11-27): Hopper template, from a description. Round golden-brown body, very big dark eyes,
-- small round ears, thick bushy tail curled up along the back.
return {
	archetype = "Hopper",
	name = "Dormouse",
	scale = 0.6,
	palette = { base = "9A6A2E", belly = "EEDDB8", tail = "5A3816", pink = "E0A0A8", nose = "6A3A2A", white = "FFFFFF", black = "101214" },
	body = { len = 2.3, w = 2.3, h = 2.3, pitch = 8, clear = 0.2 },
	neck = { len = 0.4, w = 1.4, d = 1.3, angle = 20 },
	head = { w = 1.9, h = 1.7, len = 1.6, up = 0.2, fwd = 0.2, muzzle = { w = 0.8, h = 0.55, len = 0.4, v = -0.35, color = "belly" } },
	ear = { len = 0.65, w = 0.65, t = 0.18, uv = { 0.62, -0.42 }, inner = "pink" },
	arm = { thick = 0.32, lean = 6, splay = 3, foot = { len = 0.4, h = 0.2, color = "pink" } },
	leg = { angle = 20, thigh = { len = 1.1, w = 0.7, h = 1.0 }, shin = 0.38, foot = { len = 0.9, w = 0.5, h = 0.24, color = "pink" } },
	tail = { len = 2.6, w = 0.95, t = 0.85, angle = 155, color = "tail" },
	add = {
		Head = {
			{ "box", { 0.72, 0.72, 0.1 }, on = "skull", face = "front", uv = { 0.52, 0.42 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.2, 0.2, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.26, 0.18, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "nose", mat = "smooth" },
		},
		Body = {
			{ "box", { 1.5, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "belly" },
		},
	},
}
