-- Rabbit (v1, 2026-11-27): Hopper template, from a description. White, long upright ears with pink inners (own
-- bones, they flop in the hop), round puff tail, small front legs, long hind feet.
return {
	archetype = "Hopper",
	name = "Rabbit",
	scale = 0.7,
	palette = { base = "EEEAE2", pink = "F2B8C6", nose = "E88AA5", white = "FFFFFF", black = "14161C" },
	body = { len = 3.0, w = 2.2, h = 2.2, pitch = 18 },
	neck = { len = 0.9, w = 1.6, d = 1.6, angle = 25 },
	head = { w = 2.0, h = 1.9, len = 2.0, up = 0.4, fwd = 0.25, muzzle = { w = 1.1, h = 0.7, len = 0.5, v = -0.4, color = "white" } },
	ear = { len = 2.4, w = 0.6, t = 0.3, uv = { 0.5, -0.5 }, inner = "pink" },
	arm = { thick = 0.55, lean = 8, splay = 3, foot = { len = 0.8, h = 0.3 } },
	leg = { angle = 25, thigh = { len = 1.9, w = 0.8, h = 1.5 }, shin = 0.5, foot = { len = 1.9, w = 0.7, h = 0.4 } },
	tail = { len = 0.8, w = 0.8, t = 0.8, angle = 100, color = "white" },
	add = {
		Head = {
			{ "box", { 0.4, 0.45, 0.08 }, on = "skull", face = "right", uv = { 0.25, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.13, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.32, 0.22, 0.08 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "nose", mat = "smooth" },
			{ "box", { 0.3, 0.32, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.75 }, color = "white", mat = "smooth" },
		},
		Body = {
			{ "box", { 1.3, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "white" },
		},
	},
}
