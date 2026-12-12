-- Hamster (v1, 2026-11-27): Hopper template, from a description. Round and chubby (body nearly as wide as long),
-- two-tone golden coat with a white belly, lower flanks and muzzle, puffed white cheek pouches, tiny round ears,
-- black bead eyes, pink nose and feet, only a stub of a tail.
return {
	archetype = "Hopper",
	name = "Hamster",
	scale = 0.7,	palette = { base = "D2852E", white = "F6F0E4", pink = "F0A0B4", nose = "E8708E", black = "101214", shine = "FFFFFF" },
	body = { len = 2.5, w = 2.5, h = 2.2, pitch = 14 },
	neck = { len = 0.6, w = 2.0, d = 1.8, angle = 25 },
	head = { w = 2.2, h = 1.8, len = 1.7, up = 0.15, fwd = 0.2, muzzle = { w = 1.0, h = 0.6, len = 0.4, v = -0.45, color = "white" } },
	ear = { len = 0.45, w = 0.5, t = 0.2, uv = { 0.6, -0.4 }, inner = "pink" },
	arm = { thick = 0.4, lean = 8, splay = 4, foot = { len = 0.5, h = 0.22, color = "pink" } },
	leg = { angle = 20, thigh = { len = 1.4, w = 0.75, h = 1.1 }, shin = 0.42, foot = { len = 1.0, w = 0.55, h = 0.26, color = "pink" } },
	tail = { len = 0.5, w = 0.35, t = 0.35, angle = 110 },
	add = {
		Head = {
			{ "box", { 0.42, 0.44, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.13, 0.1 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "shine", mat = "smooth", mirror = true },
			{ "box", { 0.32, 0.24, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, color = "nose", mat = "smooth" },
			-- cheek pouches: puffed white blocks low on the sides of the head
			{ "box", { 1.2, 0.95, 0.42 }, on = "skull", face = "right", uv = { 0.2, -0.45 }, sink = 0.12, color = "white", name = "cheek", mirror = true },
			-- white blaze down the face between the eyes
			{ "box", { 0.4, 0.7, 0.14 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "white" },
		},
		Body = {
			{ "box", { 1.8, 1.7, 0.16 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "white" },
			{ "box", { 2.1, 0.8, 0.16 }, on = "body", face = "right", uv = { 0, -0.55 }, sink = 0.07, color = "white", mirror = true },
		},
	},
}
