-- Hyrax (shaped, 2026-11-28 rollout): Animals/Hyrax.luau with the shaping pass. Quadruped template.
-- Species notes: rock hyrax - small round tailless body like a big guinea pig (rounded by tapered pads on the
-- back and rump, belly barely tucked); very short legs, front braced, hind a little bent, dark rubbery feet;
-- big head set right on the body on a stub neck; blunt square face with a short tapered muzzle and dark nose;
-- small round ears; grey-brown fur, paler belly and eye rims, a dark back spot.
-- Reads as itself by: the round tailless body, the big blunt head with no snout to speak of, the tiny legs
-- (every other animal in the batch has a long snout and a tail).
local head = {
	-- blunt face: flat dark nose on the muzzle front, pale chin
	{ "box", { 0.34, 0.2, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "nose", mat = "smooth" },
	{ "box", { 0.5, 0.36, 0.2 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.1, color = "pale" },
	-- pale eye rims, dark eyes, glint
	{ "box", { 0.34, 0.32, 0.12 }, on = "skull", face = "front", uv = { 0.55, 0.3 }, sink = 0.06, color = "pale", name = "rim", mirror = true },
	{ "box", { 0.24, 0.22, 0.1 }, on = "rim", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- small round ears on the skull top corners
	{ "box", { 0.34, 0.24, 0.26 }, on = "skull", face = "top", uv = { 0.68, -0.4 }, sink = 0.08, color = "dark", name = "ear", mirror = true, bevel = 0.06 },
	{ "box", { 0.2, 0.14, 0.1 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.04, color = "pale", mirror = true },
}

local feet = {
	{ "box", { 0.42, 0.08, 0.12 }, on = "hoof", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "nose", mat = "smooth" },
}

return {
	archetype = "Quadruped",
	name = "Hyrax",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "54443A", pale = "9C8E78", dark = "3A3028", nose = "1E1814", black = "100D0B", white = "FFFFFF", hoof = "2A221C" },
	body = { len = 2.6, w = 1.9, h = 1.7, tuck = 0.92 },
	leg = { len = 0.5, thick = 0.5, depth = 0.55, hoofH = 0.2, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.3, color = "dark",
		shape = { taper = 0.65, flare = 1.35, shoulder = 0.35, lean = -2, shinLean = 2, shinTaper = 0.9, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 6, hock = 5 } },
	neck = { len = 0.5, w = 1.1, d = 1.0, angle = 30, at = 0.2, inset = 0.06, taper = 0.95 },
	head = { w = 1.45, h = 1.25, len = 1.15, pitch = 0, up = 0.2, fwd = 0.25,
		muzzle = { w = 0.9, h = 0.6, len = 0.42, v = -0.25, sink = 0.2, taper = { 0.8, { 1, 0.75 } } } },
	add = {
		Body = {
			-- paler belly, dark back spot on a rounded back pad, rounded rump pad hiding the (absent) tail
			{ "box", { 1.3, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "pale" },
			{ "box", { 1.6, 2.0, 0.34 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.1, color = "base", name = "hump",
				bevel = 0.1, taper = { 0.75, 0.75, axis = "y" } },
			{ "box", { 0.4, 0.4, 0.14 }, on = "hump", face = "top", uv = { 0, -0.1 }, sink = 0.07, color = "dark" },
			{ "box", { 1.6, 1.25, 0.32 }, on = "body", face = "back", uv = { 0, 0.05 }, sink = 0.1, color = "base",
				bevel = 0.1, taper = { 0.75, 0.75, axis = "z" } },
		},
		Head = head,
		ShinF = feet,
		ShinB = feet,
	},
}
