-- Horse (v3, 2026-11-26): Quadruped template. Proportions are the numbers; features sit on faces with `on`.
return {
	archetype = "Quadruped",
	name = "Horse",
	scale = 0.7,
	palette = { base = "B9733C", dark = "4A2C17", muzzle = "DDA76C", hoof = "2B2420", white = "FFFFFF", eye = "2A1A10" },
	body = { len = 4.0, w = 2.2, h = 2.4, chest = true, rump = true },
	leg = { len = 3.0, thick = 1.0, knee = true, hoofH = 0.5, hind = { thick = 1.05, depth = 1.3, lean = 12 } },
	neck = { len = 3.2, w = 1.5, d = 2.2, angle = 32 },
	head = { w = 1.5, h = 1.7, len = 2.8, pitch = 28, muzzle = { w = 1.3, h = 1.35, len = 1.0, color = "muzzle" } },
	tail = { len = 2.6, thick = 0.6, angle = 25, color = "dark", tuft = { thick = 0.76, len = 1.1 } },
	add = {
		Neck = {
			{ "box", { 0.4, 1.3, 1.3 }, on = "neck", face = "back", uv = { 0, -0.5 }, sink = 0.65, rot = { 45, 0, 0 }, color = "dark" },
			{ "box", { 0.4, 1.3, 1.3 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.65, rot = { 45, 0, 0 }, color = "dark" },
			{ "box", { 0.4, 1.3, 1.3 }, on = "neck", face = "back", uv = { 0, 0.7 }, sink = 0.65, rot = { 45, 0, 0 }, color = "dark" },
		},
		Head = {
			{ "box", { 0.22, 0.24, 0.1 }, on = "muzzle", face = "front", uv = { 0.55, 0.4 }, color = "eye", mat = "smooth", mirror = true },
			{ "box", { 0.4, 0.6, 0.1 }, on = "skull", face = "top", uv = { 0.62, 0.15 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.16, 0.08 }, on = "eye", face = "top", uv = { 0.4, 0.5 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.46, 0.46, 0.1 }, on = "skull", face = "top", uv = { 0, 0.62 }, spin = 45, color = "white", mat = "smooth" },
			{ "box", { 0.44, 1.0, 1.0 }, on = "skull", face = "top", uv = { 0, -0.85 }, sink = 0.5, rot = { 45, 0, 0 }, color = "dark" },
			{ "box", { 0.34, 0.5, 0.8 }, on = "skull", face = "top", uv = { 0.62, -0.75 }, sink = 0.15, color = "base", mirror = true },
		},
	},
}
