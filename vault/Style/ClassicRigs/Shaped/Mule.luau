-- Mule (shaped, 2026-11-28 rollout): Animals/Mule.luau with the shaping pass. Quadruped template.
-- Joints and ends: horse legs (front nearly straight, hind Z with stifle forward and hock back), hooves a little
-- more upright than a horse's; neck longer than the donkey's, tapering; long head pitched nose-down, muzzle
-- narrowing to the nose; tail set like a horse's, falling in three pieces to a long dark switch.
-- Reads as itself (between horse and donkey): horse height and body length on longer legs than the donkey;
-- long ears, clearly shorter than the donkey's and set wider; no back cross; short upright brush mane; pale
-- muzzle, eye patches and belly on a warm bay coat; horse-like tail.
return {
	archetype = "Quadruped",
	name = "Mule",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "584838", pale = "D8CCB8", dark = "221A14", black = "100C0A", white = "FFFFFF", nose = "3A2E26", hoof = "2A231E" },
	body = { len = 4.4, w = 1.95, h = 2.0, tuck = 0.85 },
	leg = { len = 2.5, thick = 0.66, depth = 0.72, knee = true, kneeAt = 0.5, hoofH = 0.45, out = 0.08, inset = 0.3,
		shape = { taper = 0.6, flare = 1.42, shoulder = 0.45, lean = -4, shinLean = 3, shinTaper = 0.82, hoofSlope = 0.75 },
		hind = { thick = 1.08, depth = 1.12, lean = 13, hock = 14 } },
	neck = { len = 2.3, w = 1.1, d = 1.5, angle = 33, at = 0.3, inset = 0.02, taper = 0.74 },
	head = { w = 1.3, h = 1.35, len = 2.0, pitch = 32, up = 0.15, fwd = 0.3,
		muzzle = { w = 1.12, h = 1.1, len = 0.8, v = -0.2, sink = 0.3, color = "pale", taper = { 0.88, { 1, 0.82 } } } },
	tail = { len = 2.2, thick = 0.4, angle = 40, at = 0.33, segments = 3, curve = 14, taper = 0.85, color = "dark", tuft = { thick = 0.56, len = 1.1 } },
	add = {
		Body = {
			-- pale belly, front part of the underside
			{ "box", { 1.3, 1.9, 0.2 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "pale" },
		},
		Neck = {
			-- short upright dark brush mane (two pieces: the neck tapers, so the upper one sinks deeper)
			{ "box", { 0.34, 1.0, 0.48 }, on = "neck", face = "back", uv = { 0, -0.4 }, sink = 0.13, color = "dark" },
			{ "box", { 0.32, 1.0, 0.48 }, on = "neck", face = "back", uv = { 0, 0.42 }, sink = 0.23, color = "dark" },
		},
		Head = {
			{ "box", { 0.2, 0.26, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.3 }, color = "nose", mat = "smooth", mirror = true },
			{ "box", { 0.62, 0.08, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.03, color = "nose", mat = "smooth" },
			-- eyes on pale patches (top face: head pitched nose-down)
			{ "box", { 0.5, 0.66, 0.08 }, on = "skull", face = "top", uv = { 0.62, 0.2 }, sink = 0.03, color = "pale", name = "ring", mirror = true },
			{ "box", { 0.34, 0.48, 0.1 }, on = "ring", face = "top", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.14, 0.08 }, on = "eye", face = "top", uv = { 0.4, 0.5 }, color = "white", mat = "smooth", mirror = true },
			-- dark forelock
			{ "box", { 0.5, 0.5, 0.28 }, on = "skull", face = "top", uv = { 0, -0.55 }, sink = 0.1, color = "dark", taper = { 0.8, 0.7, axis = "y" } },
			-- long ears (about 3/4 of the donkey's), splayed wider, pointed tip, pale inside
			{ "box", { 0.36, 0.28, 1.15 }, on = "skull", face = "top", uv = { 0.68, -0.72 }, sink = 0.15, rot = { 0, 0, -18 }, color = "base", name = "ear", mirror = true,
				taper = { 0.45, 0.6, axis = "y" } },
			{ "box", { 0.18, 0.65, 0.1 }, on = "ear", face = "front", uv = { 0, -0.2 }, sink = 0.03, color = "pale", mirror = true },
		},
	},
}
