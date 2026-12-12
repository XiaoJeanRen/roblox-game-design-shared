-- Donkey (shaped, 2026-11-28 rollout): Animals/Donkey.luau with the shaping pass. Quadruped template.
-- Joints and ends: front leg nearly straight (carpus), hind Z (stifle forward, hock back), small upright hooves
-- (steeper than a horse's); neck of medium length, thick at the base, thinning to a big long head carried nose-down;
-- pale soft muzzle with nostrils; thin tail ending in a dark tuft (no full horse tail).
-- Reads as itself: very long upright ears with pale insides and dark tips; the dark "cross" (stripe along the
-- back + bar over the shoulders); short upright dark brush mane; pale belly, muzzle and eye rings.
return {
	archetype = "Quadruped",
	name = "Donkey",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "6E5E4E", pale = "E8E0D2", dark = "2A221C", black = "120E0B", white = "FFFFFF", nose = "3A302A", hoof = "2E2722" },
	body = { len = 3.8, w = 1.8, h = 1.8, tuck = 0.86 },
	leg = { len = 2.0, thick = 0.62, depth = 0.68, knee = true, kneeAt = 0.5, hoofH = 0.4, out = 0.08, inset = 0.3,
		shape = { taper = 0.58, flare = 1.45, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.82, hoofSlope = 0.8 },
		hind = { thick = 1.08, depth = 1.1, lean = 12, hock = 14 } },
	neck = { len = 1.9, w = 1.0, d = 1.35, angle = 35, at = 0.3, inset = 0.02, taper = 0.75 },
	head = { w = 1.25, h = 1.3, len = 1.8, pitch = 35, up = 0.15, fwd = 0.3,
		muzzle = { w = 1.1, h = 1.05, len = 0.75, v = -0.2, sink = 0.3, color = "pale", taper = { 0.88, { 1, 0.82 } } } },
	tail = { len = 1.6, thick = 0.24, angle = 18, at = 0.3, segments = 2, curve = -5, taper = 0.8, tuft = { thick = 0.42, len = 0.6, color = "dark" } },
	add = {
		Body = {
			-- the cross: stripe along the back and a bar over the shoulders running down the sides
			{ "box", { 0.3, 3.5, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
			{ "box", { 1.86, 0.36, 0.15 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.08, color = "dark" },
			{ "box", { 0.36, 0.8, 0.14 }, on = "body", face = "right", uv = { 0.5, 0.55 }, sink = 0.07, color = "dark", mirror = true },
			-- pale belly, kept on the front part of the underside (the rear rises with the tuck)
			{ "box", { 1.2, 1.7, 0.2 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "pale" },
		},
		Neck = {
			-- short upright dark brush mane on the crest (the neck tapers: the upper piece sinks deeper)
			{ "box", { 0.32, 0.8, 0.42 }, on = "neck", face = "back", uv = { 0, -0.4 }, sink = 0.12, color = "dark" },
			{ "box", { 0.3, 0.8, 0.42 }, on = "neck", face = "back", uv = { 0, 0.4 }, sink = 0.2, color = "dark" },
		},
		Head = {
			-- nostrils and mouth line on the pale muzzle
			{ "box", { 0.2, 0.26, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.3 }, color = "nose", mat = "smooth", mirror = true },
			{ "box", { 0.6, 0.08, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.03, color = "nose", mat = "smooth" },
			-- eyes on pale rings (top face: the head is pitched nose-down)
			{ "box", { 0.5, 0.66, 0.08 }, on = "skull", face = "top", uv = { 0.62, 0.15 }, sink = 0.03, color = "pale", name = "ring", mirror = true },
			{ "box", { 0.34, 0.48, 0.1 }, on = "ring", face = "top", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.14, 0.08 }, on = "eye", face = "top", uv = { 0.4, 0.5 }, color = "white", mat = "smooth", mirror = true },
			-- short dark forelock between the ears
			{ "box", { 0.45, 0.45, 0.25 }, on = "skull", face = "top", uv = { 0, -0.55 }, sink = 0.1, color = "dark", taper = { 0.8, 0.7, axis = "y" } },
			-- very long upright ears, rounded tip, pale inside, dark tip
			{ "box", { 0.36, 0.26, 1.6 }, on = "skull", face = "top", uv = { 0.66, -0.7 }, sink = 0.15, rot = { 0, 0, -12 }, color = "base", name = "ear", mirror = true,
				taper = { 0.65, 0.75, axis = "y" } },
			{ "box", { 0.18, 0.95, 0.1 }, on = "ear", face = "front", uv = { 0, -0.15 }, sink = 0.03, color = "pale", mirror = true },
			{ "box", { 0.26, 0.22, 0.3 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.16, color = "dark", mirror = true, taper = { 0.7, 0.7, axis = "y" } },
		},
	},
}
