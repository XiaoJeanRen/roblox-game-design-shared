-- DogShaped (shape test, 2026-11-27): the library Dog with the shaping options, to compare with Animals/Dog.luau.
-- Changes: tapered legs with shoulder / haunch plates, knees, bent hind legs, sloped hooves, belly tuck, tapered
-- neck and muzzle, a three-piece tail that curls up and thins.
return {
	archetype = "Quadruped",
	name = "DogShaped",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "D08A43", cream = "E6C89A", dark = "5E3419", black = "15110E", white = "FFFFFF", pink = "F06A8A", red = "D62E2E", gold = "F2C230", hoof = "E6C89A" },
	body = { len = 3.6, w = 2.1, h = 2.0, tuck = 0.72 },
	leg = { len = 1.9, thick = 0.8, depth = 0.85, hoofH = 0.4, knee = true, kneeAt = 0.5, shin = 0.8, out = 0.16, inset = 0.4,
		shape = { taper = 0.6, flare = 1.35, shoulder = 0.45, lean = -6, shinLean = 4 },
		hind = { thick = 1.0, depth = 1.0, lean = 14, hock = 16 } },
	neck = { len = 1.6, w = 1.15, d = 1.25, angle = 22, at = 0.3, inset = 0.1, taper = 0.85 },
	head = { w = 2.2, h = 2.0, len = 1.9, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.3, h = 0.9, len = 1.0, v = -0.35, sink = 0.3, color = "cream", taper = { 0.85, { 1, 0.75 } } } },
	tail = { len = 2.1, thick = 0.45, angle = 125, at = 0.35, segments = 3, curve = -18, taper = 0.5 },
	add = {
		Body = {
			{ "box", { 1.5, 1.4, 0.14 }, on = "body", face = "top", uv = { 0, 0.15 }, sink = 0.07, color = "dark" },
			{ "box", { 1.3, 1.2, 0.14 }, on = "body", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "cream" },
		},
		Neck = {
			{ "box", { 1.31, 0.3, 1.41 }, { 0, 0.1, 0 }, "red", rel = "neck" },
			{ "cyl", { 0.4, 0.12 }, on = "neck", face = "front", uv = { 0, -0.5 }, sink = -0.1, color = "gold", mat = "smooth" },
		},
		Head = {
			{ "box", { 0.5, 0.35, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.4, 0.4, 0.3 }, on = "muzzle", face = "bottom", uv = { 0.25, 0.55 }, sink = 0.05, color = "pink", mat = "smooth" },
			{ "box", { 0.42, 0.5, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.8, 1.6, 0.3 }, on = "skull", face = "right", uv = { 0.15, 0.1 }, sink = 0.05, color = "dark", mirror = true },
		},
		Tail = {
			{ "box", { 0.34, 0.4, 0.34 }, on = "tail3", face = "bottom", uv = { 0, 0 }, sink = 0.2, color = "cream" },
		},
	},
}
