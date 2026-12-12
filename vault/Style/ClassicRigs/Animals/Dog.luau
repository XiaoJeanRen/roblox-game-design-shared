-- Dog (v1, 2026-11-27, Opus batch): Quadruped template. Medium tan dog, cream muzzle / chest / paws,
-- dark brown floppy ears and back saddle, black nose, pink tongue, red collar with a gold tag, raised tail.
return {
	archetype = "Quadruped",
	name = "Dog",
	scale = 0.9,
	palette = { base = "D08A43", cream = "E6C89A", dark = "5E3419", black = "15110E", white = "FFFFFF", pink = "F06A8A", red = "D62E2E", gold = "F2C230", hoof = "E6C89A" },
	body = { len = 4.0, w = 2.2, h = 2.1 },
	leg = { len = 1.6, thick = 0.85, depth = 0.9, hoofH = 0.4 },
	neck = { len = 1.7, w = 1.6, d = 1.6, angle = 28, at = 0.3 },
	head = { w = 2.2, h = 2.0, len = 1.9, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 1.3, h = 0.9, len = 1.0, v = -0.35, sink = 0.3, color = "cream" } },
	tail = { len = 1.6, thick = 0.4, angle = 135, at = 0.35 },
	add = {
		Body = {
			{ "box", { 1.5, 1.4, 0.14 }, on = "body", face = "top", uv = { 0, 0.15 }, sink = 0.07, color = "dark" },
			{ "box", { 1.3, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "cream" },
			{ "box", { 1.3, 1.2, 0.14 }, on = "body", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "cream" },
		},
		Neck = {
			{ "box", { 1.76, 0.3, 1.76 }, { 0, -0.15, 0 }, "red", rel = "neck" },
			{ "cyl", { 0.4, 0.12 }, on = "neck", face = "front", uv = { 0, -0.4 }, sink = -0.1, color = "gold", mat = "smooth" },
		},
		Head = {
			{ "box", { 0.5, 0.35, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.4, 0.4, 0.3 }, on = "muzzle", face = "bottom", uv = { 0.25, 0.55 }, sink = 0.05, color = "pink", mat = "smooth" },
			{ "box", { 0.42, 0.5, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.8, 1.6, 0.3 }, on = "skull", face = "right", uv = { 0.15, 0.1 }, sink = 0.05, color = "dark", mirror = true },
		},
		Tail = {
			{ "box", { 0.46, 0.5, 0.46 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.2, color = "cream" },
		},
	},
}
