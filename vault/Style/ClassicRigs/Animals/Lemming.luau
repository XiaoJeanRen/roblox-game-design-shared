-- Lemming (v1, 2026-11-27): Hopper template, from a description. Very small round ball: body about as long as wide
-- and tall, black head and shoulders, yellow-brown back, pale belly, tiny ears hidden in the fur, a stub of a tail.
return {
	archetype = "Hopper",
	name = "Lemming",
	scale = 0.5,
	palette = { base = "6A4C22", black = "1C1A18", belly = "D8CCB0", pink = "B08070", eyeb = "000000", white = "FFFFFF", patch = "6A6058" },
	body = { len = 2.4, w = 2.5, h = 2.3, pitch = 10 },
	neck = { len = 0.4, w = 2.0, d = 1.8, angle = 15, color = "black" },
	head = { w = 2.1, h = 1.7, len = 1.5, up = 0.2, fwd = 0.2, color = "black", muzzle = { w = 0.9, h = 0.55, len = 0.35, v = -0.4, color = "black" } },
	ear = { len = 0.3, w = 0.35, t = 0.18, uv = { 0.72, -0.3 }, inner = "base", color = "black", rot = { -6, 0, 0 } },
	arm = { thick = 0.4, lean = 6, splay = 4, color = "black", foot = { len = 0.45, h = 0.2, color = "black" } },
	leg = { angle = 18, thigh = { len = 1.1, w = 0.75, h = 1.0 }, shin = 0.4, foot = { len = 0.8, w = 0.5, h = 0.22, color = "black" } },
	tail = { len = 0.35, w = 0.4, t = 0.35, angle = 120, color = "base" },
	add = {
		Head = {
			{ "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.3 }, sink = 0.04, color = "patch", name = "ring", mirror = true },
			{ "box", { 0.26, 0.28, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "eyeb", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.26, 0.18, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, color = "pink", mat = "smooth" },
		},
		Body = {
			-- black shoulder cape wrapping the front of the body
			{ "box", { 2.58, 1.0, 2.38 }, rel = "body", at = { 0, 0, -0.75 }, color = "black" },
			{ "box", { 1.6, 1.2, 0.14 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "belly" },
		},
	},
}
