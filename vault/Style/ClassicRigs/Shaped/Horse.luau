-- Horse (shaped pilot, 2026-11-27): Animals/Horse.luau with the shaping pass. Quadruped template.
-- Species notes: front leg nearly straight (knee = carpus bends back when lifted), hind leg Z-shaped (stifle
-- forward, hock back, cannon forward), hooves with a sloped front; long neck wide at the base, thinning to the
-- head; head pitched down, muzzle narrowing to the nose; pointed upright ears; tail set high, arching back then
-- falling, ending in a full dark hair tuft; mane of triangles along the neck crest.
return {
	archetype = "Quadruped",
	name = "Horse",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "B9733C", dark = "4A2C17", muzzle = "DDA76C", hoof = "2B2420", white = "FFFFFF", eye = "2A1A10" },
	body = { len = 4.0, w = 2.2, h = 2.4, chest = true, rump = true, tuck = 0.85 },
	leg = { len = 3.0, thick = 1.0, knee = true, kneeAt = 0.5, hoofH = 0.5,
		shape = { taper = 0.62, flare = 1.4, shoulder = 0.45, lean = -4, shinLean = 3, shinTaper = 0.82, hoofSlope = 0.7 },
		hind = { thick = 1.05, depth = 1.15, lean = 14, hock = 14 } },
	neck = { len = 3.2, w = 1.5, d = 2.2, angle = 32, taper = 0.72 },
	head = { w = 1.5, h = 1.7, len = 2.8, pitch = 28,
		muzzle = { w = 1.3, h = 1.35, len = 1.0, color = "muzzle", taper = { 0.88, { 1, 0.82 } } } },
	tail = { len = 2.8, thick = 0.6, angle = 50, at = 0.35, segments = 3, curve = 18, taper = 0.9, color = "dark", tuft = { thick = 0.78, len = 1.1 } },
	add = {
		Neck = {
			-- mane triangles on the crest; the neck tapers, so the upper ones sink deeper to stay on its slanted back
			{ "box", { 0.4, 1.3, 1.3 }, on = "neck", face = "back", uv = { 0, -0.5 }, sink = 0.73, rot = { 45, 0, 0 }, color = "dark" },
			{ "box", { 0.4, 1.3, 1.3 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.82, rot = { 45, 0, 0 }, color = "dark" },
			{ "box", { 0.4, 1.3, 1.3 }, on = "neck", face = "back", uv = { 0, 0.7 }, sink = 0.91, rot = { 45, 0, 0 }, color = "dark" },
		},
		Head = {
			{ "box", { 0.22, 0.24, 0.1 }, on = "muzzle", face = "front", uv = { 0.55, 0.3 }, color = "eye", mat = "smooth", mirror = true },
			{ "box", { 0.4, 0.6, 0.1 }, on = "skull", face = "top", uv = { 0.62, 0.15 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.16, 0.08 }, on = "eye", face = "top", uv = { 0.4, 0.5 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.46, 0.46, 0.1 }, on = "skull", face = "top", uv = { 0, 0.62 }, spin = 45, color = "white", mat = "smooth" },
			{ "box", { 0.44, 1.0, 1.0 }, on = "skull", face = "top", uv = { 0, -0.85 }, sink = 0.5, rot = { 45, 0, 0 }, color = "dark" },
			-- pointed ears
			{ "box", { 0.38, 0.5, 0.9 }, on = "skull", face = "top", uv = { 0.62, -0.75 }, sink = 0.15, color = "base", taper = { 0.35, 0.5, axis = "y" }, mirror = true },
		},
	},
}
