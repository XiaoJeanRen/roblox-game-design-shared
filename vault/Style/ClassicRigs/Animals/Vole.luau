-- Vole (v1, 2026-11-27): Hopper template, from a description. Stubby low dark grey-brown body, blunt round head,
-- tiny ears almost hidden in the fur, short legs, very short tail.
return {
	archetype = "Hopper",
	name = "Vole",
	scale = 0.6,
	palette = { base = "4E4034", belly = "9C8C78", pink = "C08C90", nose = "2A2020", white = "FFFFFF", black = "101214" },
	body = { len = 3.0, w = 2.0, h = 1.6, pitch = 4, clear = 0.15 },
	neck = { len = 0.35, w = 1.5, d = 1.3, angle = 10 },
	head = { w = 1.75, h = 1.45, len = 1.4, up = 0.15, fwd = 0.15, muzzle = { w = 1.1, h = 0.75, len = 0.35, v = -0.2 } },
	ear = { len = 0.35, w = 0.4, t = 0.14, uv = { 0.7, -0.35 }, inner = "pink" },
	arm = { thick = 0.3, lean = 4, splay = 3, foot = { len = 0.4, h = 0.2, color = "pink" } },
	leg = { angle = 15, thigh = { len = 0.9, w = 0.6, h = 0.8 }, shin = 0.3, foot = { len = 0.8, w = 0.45, h = 0.22, color = "pink" } },
	tail = { len = 0.7, w = 0.24, t = 0.24, angle = 95 },
	add = {
		Head = {
			{ "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.45 }, color = "white", mat = "smooth", name = "eyepatch", mirror = true },
			{ "box", { 0.3, 0.3, 0.1 }, on = "eyepatch", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.34, 0.22, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, color = "nose", mat = "smooth" },
		},
		Body = {
			{ "box", { 1.3, 1.0, 0.14 }, on = "body", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "belly" },
		},
	},
}
