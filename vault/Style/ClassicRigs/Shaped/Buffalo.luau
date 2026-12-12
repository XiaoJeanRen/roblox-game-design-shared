-- Buffalo (shaped, 2026-11-28 rollout): Animals/Buffalo.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a heavy horn BOSS across the forehead (two halves with a groove) from which very wide horns
-- sweep out and down, then turn up at the tips; drooping ears hanging under the horns; a massive black-grey barrel
-- on short thick column legs; a low wide head on a short neck, grey muzzle, white-ringed eyes.
-- Joints and ends: front legs almost straight, hind with a small Z (cattle hock), thick shins to broad dark sloped
-- cloven hooves; neck short and thick, head carried low; thin tail hanging down to a tuft.
local cloven = { { "box", { 0.08, 0.28, 0.16 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.12, color = "black", mat = "smooth" } }

local head = {
	-- dark nostrils on the grey muzzle, mouth line
	{ "box", { 0.26, 0.22, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.25 }, color = "black", mat = "smooth", mirror = true },
	{ "box", { 1.0, 0.08, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.55 }, color = "black", mat = "smooth" },
	-- eyes: white ring, dark pupil
	{ "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.1 }, color = "white", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.24, 0.28, 0.09 }, on = "eye", face = "front", uv = { -0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- drooping ears below the horns, narrowing to the tip, grey inside
	{ "box", { 0.75, 0.32, 0.85 }, on = "skull", face = "right", uv = { -0.3, -0.15 }, sink = 0.1, rot = { 0, 0, -40 }, color = "base", name = "ear", mirror = true,
		taper = { 0.6, 0.7, axis = "x" } },
	{ "box", { 0.4, 0.14, 0.36 }, on = "ear", face = "bottom", uv = { -0.1, 0 }, sink = 0.07, color = "muzzle", mirror = true },
	-- horn boss across the forehead, with a dark groove down the middle
	{ "box", { 1.9, 0.9, 0.5 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.12, color = "horn", mat = "smooth", name = "boss", bevel = 0.12 },
	{ "box", { 0.12, 0.92, 0.1 }, on = "boss", face = "top", uv = { 0, 0 }, sink = 0.06, color = "black", mat = "smooth" },
	-- horns: out and down, out, then up to a point
	{ "box", { 0.62, 0.55, 1.0 }, on = "boss", face = "right", uv = { 0, 0 }, sink = 0.15, rot = { 0, 0, -18 }, color = "horn", mat = "smooth", name = "horn1", mirror = true },
	{ "box", { 0.48, 0.45, 0.7 }, on = "horn1", face = "right", uv = { 0, -0.1 }, sink = 0.12, rot = { 0, 0, 10 }, color = "horn", mat = "smooth", name = "horn2", mirror = true },
	{ "box", { 0.38, 0.38, 0.75 }, on = "horn2", face = "top", uv = { 0.55, 0 }, sink = 0.1, rot = { 0, 0, -12 }, color = "horn", mat = "smooth", name = "horn3", mirror = true,
		taper = { 0.75, 0.75, axis = "y" } },
	{ "box", { 0.28, 0.28, 0.45 }, on = "horn3", face = "top", uv = { 0, 0 }, sink = 0.06, color = "horn", mat = "smooth", mirror = true,
		taper = { 0.2, 0.2, axis = "y" } },
}

return {
	archetype = "Quadruped",
	name = "Buffalo",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "1E1B19", muzzle = "4A423A", horn = "5E5244", black = "0E0B09", white = "F2ECE0", hoof = "141110" },
	body = { len = 5.0, w = 3.0, h = 2.7, tuck = 0.88 },
	leg = { len = 1.5, thick = 1.26, depth = 1.3, hoofH = 0.42, knee = true, kneeAt = 0.52, out = 0.05, inset = 0.35,
		shape = { taper = 0.76, flare = 1.3, shoulder = 0.45, lean = -2, shinLean = 1, shinTaper = 0.82, hoofSlope = 0.8 },
		hind = { thick = 1.0, depth = 1.05, lean = 8, hock = 7 } },
	neck = { len = 1.1, w = 2.0, d = 1.9, angle = 72, at = 0.05, inset = 0.03, taper = 0.9 },
	head = { w = 2.0, h = 1.8, len = 1.6, pitch = 20, up = 0.12, fwd = 0.35,
		muzzle = { w = 1.5, h = 1.0, len = 0.7, v = -0.35, sink = 0.3, color = "muzzle", taper = { 0.9, { 1, 0.85 } } } },
	tail = { len = 1.5, thick = 0.26, angle = 12, at = 0.3, segments = 2, curve = -4, taper = 0.75, tuft = { thick = 0.42, len = 0.5, color = "black" } },
	add = {
		Body = {
			-- heavy shoulders: a low mound narrowing upward
			{ "box", { 2.6, 1.7, 0.45 }, on = "body", face = "top", uv = { 0, 0.45 }, sink = 0.12, color = "base", bevel = 0.12, taper = { 0.85, 0.7, axis = "y" } },
		},
		Head = head,
		ShinF = cloven,
		ShinB = cloven,
	},
}
