-- Pig (shaped pilot, 2026-11-27): Animals/Pig.luau with the shaping pass. Quadruped template.
-- Species notes: barrel body, belly hanging low and rising only a little at the rear; very short legs with small
-- dark cloven hooves, front straight, hind slightly bent; almost no neck, big head right on the front of the body;
-- short muzzle ending in a flat round snout disc with two nostrils; triangle ears flopping forward; short tail
-- curling up.
return {
	archetype = "Quadruped",
	name = "Pig",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "F6A9C4", dark = "E27AA3", snout = "EE8FB2", hoof = "8A4A5E", white = "FFFFFF", black = "14161C" },
	body = { len = 3.8, w = 2.8, h = 2.5, tuck = 0.9 },
	leg = { len = 1.1, thick = 0.85, depth = 0.9, hoofH = 0.35, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.3,
		shape = { taper = 0.75, flare = 1.3, shoulder = 0.4, lean = -3, shinLean = 2, shinTaper = 0.85, hoofSlope = 0.75 },
		hind = { thick = 1.05, depth = 1.1, lean = 10, hock = 10 } },
	neck = { len = 0.9, w = 1.7, d = 1.6, angle = 60, at = 0.15, inset = 0.04, taper = 0.92 },
	head = { w = 2.4, h = 2.1, len = 1.7, pitch = 4, up = 0.15, fwd = 0.25,
		muzzle = { w = 1.25, h = 0.95, len = 0.7, color = "snout", v = -0.25, sink = 0.4, taper = { 0.9, { 1, 0.9 } } } },
	tail = { len = 0.95, thick = 0.28, angle = 100, at = 0.35, segments = 3, curve = -40, taper = 0.7, color = "dark" },
	add = {
		Head = {
			-- flat snout disc on the muzzle tip, with two nostrils
			{ "box", { 1.3, 1.0, 0.2 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.05, color = "snout", mat = "smooth", name = "disc", bevel = 0.08 },
			{ "box", { 0.2, 0.34, 0.08 }, on = "disc", face = "front", uv = { 0.4, 0 }, sink = 0.02, color = "dark", mat = "smooth", mirror = true },
			{ "box", { 0.45, 0.55, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.35 }, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.28, 0.36, 0.08 }, on = "eye", face = "front", uv = { -0.25, -0.2 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.11, 0.11, 0.08 }, on = "pupil", face = "front", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- triangle ears flopping forward
			{ "box", { 0.8, 0.32, 0.7 }, on = "skull", face = "top", uv = { 0.62, 0.15 }, sink = 0.2, rot = { 35, 0, 0 }, color = "dark", mirror = true,
				taper = { 0.15, 0.5, axis = "y" } },
		},
		ShinF = {
			{ "box", { 0.08, 0.3, 0.16 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.12, color = "black", mat = "smooth" },
		},
		ShinB = {
			{ "box", { 0.08, 0.3, 0.16 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.12, color = "black", mat = "smooth" },
		},
	},
}
