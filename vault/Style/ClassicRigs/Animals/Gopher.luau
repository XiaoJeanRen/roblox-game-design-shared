-- Gopher (v1, 2026-11-27): Hopper template, from a description. Stocky low burrower, wide head with big bulging
-- cheek pouches, two big orange front teeth, tiny eyes and ears, large pale front claws, short nearly bare pink tail.
return {
	archetype = "Hopper",
	name = "Gopher",
	scale = 0.65,
	palette = { base = "5A3E28", belly = "8C6A4A", pouch = "6E5034", teeth = "D8821E", pink = "B88070", claw = "E0D2B8", black = "101214", white = "FFFFFF", nose = "2A1E18" },
	body = { len = 3.0, w = 2.4, h = 2.0, pitch = 6 },
	neck = { len = 0.4, w = 2.0, d = 1.8, angle = 10 },
	head = { w = 2.3, h = 1.6, len = 1.6, up = 0.2, fwd = 0.2, muzzle = { w = 1.0, h = 0.65, len = 0.45, v = -0.3 } },
	ear = { len = 0.3, w = 0.35, t = 0.18, uv = { 0.75, -0.3 }, inner = "pink", rot = { -6, 0, 0 } },
	arm = { thick = 0.6, lean = 4, splay = 6, foot = { len = 0.7, w = 0.85, h = 0.24, color = "base" }, toes = { n = 3, w = 0.16, len = 0.5, color = "claw" } },
	leg = { angle = 14, thigh = { len = 1.1, w = 0.85, h = 1.0 }, shin = 0.45, foot = { len = 0.9, w = 0.6, h = 0.24, color = "pink" } },
	tail = { len = 0.9, w = 0.3, t = 0.3, angle = 110, color = "pink" },
	add = {
		Head = {
			-- tiny eyes high on the skull
			{ "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			-- bulging cheek pouches standing out of the skull sides
			{ "box", { 1.0, 0.9, 0.45 }, on = "skull", face = "right", uv = { 0.35, -0.4 }, sink = 0.1, color = "pouch", mirror = true },
			{ "box", { 0.32, 0.2, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, color = "nose", mat = "smooth" },
			-- two big orange front teeth hanging below the muzzle
			{ "box", { 0.2, 0.5, 0.14 }, on = "muzzle", face = "front", uv = { 0.28, -0.75 }, sink = 0.05, color = "teeth", mat = "smooth", mirror = true },
		},
		Body = {
			{ "box", { 1.7, 2.3, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
		},
	},
}
