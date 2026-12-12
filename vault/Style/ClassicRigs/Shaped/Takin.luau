-- Takin (shaped, 2026-11-28 rollout): Animals/Takin.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a big BULBOUS arched dark nose that overhangs the mouth (a Roman nose, wider at the front
-- than at the eyes); short thick dark horns that go out sideways then sweep back and up; a deep-chested golden body
-- on short sturdy legs with dark lower legs; a dark face.
-- Joints and ends: front legs straight, hind with a small hock, thick dark shins on dark sloped cloven hooves;
-- thick neck, head held fairly level; stubby tail.
local cloven = { { "box", { 0.07, 0.22, 0.14 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "black", mat = "smooth" } }

return {
	archetype = "Quadruped",
	name = "Takin",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "8E6A28", gold = "684814", dark = "2E2620", horn = "3C3630", pale = "D8C49A", black = "100C0A", white = "FFFFFF", hoof = "16120E" },
	body = { len = 3.8, w = 2.2, h = 2.0, chest = true, tuck = 0.85 },
	leg = { len = 1.45, thick = 0.92, depth = 1.0, hoofH = 0.34, knee = true, kneeAt = 0.52, inset = 0.25, shinColor = "dark",
		shape = { taper = 0.74, flare = 1.4, shoulder = 0.45, lean = -2, shinLean = 1, shinTaper = 0.82, hoofSlope = 0.75 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 9 } },
	neck = { len = 1.1, w = 1.6, d = 1.6, angle = 62, at = 0.15, inset = 0.03, taper = 0.85 },
	head = { w = 1.6, h = 1.35, len = 1.4, pitch = 12, up = 0.2, fwd = 0.3,
		-- straight-sided muzzle (no taper): the nose is the widest part of the face
		muzzle = { w = 1.3, h = 1.0, len = 1.0, v = -0.2, sink = 0.3, color = "dark" } },
	tail = { len = 0.6, thick = 0.3, angle = 25, at = 0.32, segments = 2, curve = 8, taper = 0.7 },
	add = {
		Body = {
			{ "box", { 0.5, 3.2, 0.14 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "gold" },
		},
		Head = {
			-- dark face panel
			{ "box", { 1.3, 1.0, 0.14 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "dark", name = "face" },
			-- big arched nose: a rounded hump on the muzzle top and a bulging overhanging front, wider than the muzzle
			{ "box", { 1.4, 0.95, 0.5 }, on = "muzzle", face = "top", uv = { 0, 0.15 }, sink = 0.12, color = "dark", name = "arch", bevel = 0.14,
				taper = { 0.8, { 0.6, 0.9 }, axis = "y" } },
			{ "box", { 1.45, 0.75, 0.4 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.12, color = "dark", name = "nosefront", bevel = 0.14,
				taper = { 0.92, { 0.6, 1 }, axis = "-z" } },
			{ "box", { 0.22, 0.2, 0.08 }, on = "nosefront", face = "front", uv = { 0.45, -0.25 }, sink = 0.06, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.9, 0.08, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.6 }, color = "black", mat = "smooth" },
			-- eyes on the skull sides: dark rim, black eye, glint
			{ "box", { 0.4, 0.36, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.25 }, sink = 0.04, color = "dark", name = "ring", mirror = true },
			{ "box", { 0.26, 0.24, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- short thick horns: up from the crown, out sideways, then back and up to a point
			{ "box", { 0.44, 0.44, 0.34 }, on = "skull", face = "top", uv = { 0.55, -0.05 }, sink = 0.08, color = "horn", mat = "smooth", name = "horn", mirror = true },
			{ "box", { 0.4, 0.38, 0.75 }, on = "horn", face = "right", uv = { 0, 0.1 }, sink = 0.08, color = "horn", mat = "smooth", name = "horn2", mirror = true },
			{ "box", { 0.32, 0.32, 0.7 }, on = "horn2", face = "back", uv = { 0.45, 0.25 }, sink = 0.08, color = "horn", mat = "smooth", mirror = true,
				taper = { 0.25, 0.25, axis = "z" } },
			-- small ears below the horns
			{ "box", { 0.42, 0.22, 0.4 }, on = "skull", face = "right", uv = { -0.3, 0.2 }, sink = 0.06, color = "base", mirror = true },
		},
		ShinF = cloven,
		ShinB = cloven,
	},
}
