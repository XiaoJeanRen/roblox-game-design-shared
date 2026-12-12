-- Bull (shaped, 2026-11-28 rollout): Animals/Bull.luau with the shaping pass. Quadruped template.
-- Reads as itself by: black fighting bull with a huge muscle hump over the shoulders and a thick neck, then a slim
-- waist and narrow hindquarters (strong belly tuck); pale horns pointing FORWARD with dark pointed tips; a brass
-- nose ring under the grey muzzle; long tail with a black tuft.
-- Joints and ends: front legs straight and braced, hind Z with a clear hock, slimmer hind legs; dark sloped cloven
-- hooves; head carried low and forward on the thick neck.
local cloven = { { "box", { 0.08, 0.28, 0.16 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.12, color = "black", mat = "smooth" } }

local head = {
	-- eyes: white ring, dark pupil
	{ "box", { 0.4, 0.38, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.25 }, color = "white", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.22, 0.26, 0.09 }, on = "eye", face = "front", uv = { -0.15, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- nostrils
	{ "box", { 0.22, 0.18, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.35 }, color = "black", mat = "smooth", mirror = true },
	-- brass nose ring hanging under the muzzle front
	{ "box", { 0.44, 0.09, 0.09 }, { 0, -0.12, -0.36 }, "brass", rel = "muzzle", mat = "smooth" },
	{ "box", { 0.09, 0.42, 0.09 }, { 0.18, -0.35, -0.36 }, "brass", rel = "muzzle", mat = "smooth", mirror = true },
	{ "box", { 0.44, 0.09, 0.09 }, { 0, -0.6, -0.36 }, "brass", rel = "muzzle", mat = "smooth" },
	-- horns: out of the skull sides, then forward and up, a dark tip tapering to a point
	{ "box", { 0.7, 0.42, 0.42 }, { 1.05, 0.55, 0.1 }, "horn", rel = "skull", mat = "smooth", mirror = true },
	{ "box", { 0.38, 0.38, 1.05 }, { 1.25, 0.87, -0.36 }, "horn", rel = "skull", rot = { 40, 0, 0 }, mat = "smooth", mirror = true },
	{ "box", { 0.3, 0.5, 0.3 }, { 1.25, 1.36, -0.85 }, "tip", rel = "skull", rot = { -28, 0, 0 }, mat = "smooth", mirror = true,
		taper = { 0.2, 0.2, axis = "y" } },
	-- small ears under the horns
	{ "box", { 0.55, 0.3, 0.45 }, on = "skull", face = "right", uv = { -0.6, 0.25 }, sink = 0.08, color = "base", mirror = true },
	-- curly forelock between the horns
	{ "box", { 0.8, 0.5, 0.2 }, on = "skull", face = "top", uv = { 0, 0.3 }, sink = 0.08, color = "curl" },
}

return {
	archetype = "Quadruped",
	name = "Bull",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "1C1918", muzzle = "45403B", horn = "EADFC4", tip = "2A2420", brass = "D4A632", curl = "2C2725", black = "0C0A09", white = "F2ECE0", hoof = "120F0E" },
	body = { len = 4.6, w = 2.5, h = 2.4, chest = true, tuck = 0.78 },
	leg = { len = 1.75, thick = 0.95, depth = 1.0, hoofH = 0.4, knee = true, kneeAt = 0.55, out = 0.08, inset = 0.3,
		shape = { taper = 0.64, flare = 1.4, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.8, hoofSlope = 0.72 },
		hind = { thick = 0.82, depth = 0.95, lean = 12, hock = 13 } },
	neck = { len = 1.3, w = 1.9, d = 2.1, angle = 70, at = 0.1, inset = 0.03, taper = 0.85 },
	head = { w = 1.7, h = 1.6, len = 1.5, pitch = 25, up = 0.15, fwd = 0.35,
		muzzle = { w = 1.35, h = 0.9, len = 0.6, v = -0.35, sink = 0.3, color = "muzzle", taper = { 0.9, { 1, 0.85 } } } },
	tail = { len = 2.2, thick = 0.26, angle = 10, at = 0.3, segments = 2, curve = -5, taper = 0.75, tuft = { thick = 0.45, len = 0.6, color = "black" } },
	add = {
		Body = {
			-- huge muscle hump over the shoulders (v positive = forward on a top face), narrowing upward
			{ "box", { 2.3, 1.9, 1.1 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.14, color = "base", bevel = 0.14,
				taper = { 0.75, { 0.85, 0.45 }, axis = "y" } },
		},
		Head = head,
		ShinF = cloven,
		ShinB = cloven,
	},
}
