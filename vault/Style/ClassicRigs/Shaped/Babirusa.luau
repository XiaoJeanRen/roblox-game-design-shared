-- Babirusa (shaped, 2026-11-28 rollout): Animals/Babirusa.luau with the shaping pass. Quadruped template.
-- Joints and ends: long thin pig legs (front straight, hind slightly bent) on small dark cloven hooves; very short
-- neck, head carried low over the chest; long narrow snout tapering to a flat pink disc with nostrils; thin tail
-- hanging in two pieces with a small dark tuft.
-- Reads as itself (not a boar or warthog): upper tusks growing straight up through the top of the snout and
-- curling back toward the forehead; lower tusks rising from the mouth sides; hairless grey-pink skin with a few
-- dark folds, no mane, no warts; a tall short body on long thin legs.
local head = {
	-- snout disc and nostrils
	{ "box", { 0.64, 0.5, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.05, color = "snout", mat = "smooth", name = "disc", bevel = 0.06 },
	{ "box", { 0.12, 0.18, 0.08 }, on = "disc", face = "front", uv = { 0.4, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true },
	-- upper tusks: straight up through the snout top, then back toward the forehead, the tip hanging down
	{ "box", { 0.15, 0.15, 0.75 }, on = "muzzle", face = "top", uv = { 0.45, 0.1 }, sink = 0.14, color = "tusk", mat = "smooth", name = "utusk", mirror = true },
	{ "box", { 0.13, 0.14, 0.5 }, on = "utusk", face = "back", uv = { 0, 0.8 }, sink = 0.05, color = "tusk", mat = "smooth", name = "ucurl", mirror = true,
		taper = { 0.85, 0.85, axis = "z" } },
	{ "box", { 0.1, 0.1, 0.22 }, on = "ucurl", face = "bottom", uv = { 0, -0.7 }, sink = 0.04, color = "tusk", mat = "smooth", mirror = true,
		taper = { 0.45, 0.45, axis = "-y" } },
	-- lower tusks: out of the mouth sides and up to a point
	{ "box", { 0.16, 0.14, 0.18 }, on = "muzzle", face = "right", uv = { 0.25, -0.5 }, sink = 0.04, color = "tusk", mat = "smooth", name = "ltusk", mirror = true },
	{ "box", { 0.13, 0.13, 0.42 }, on = "ltusk", face = "top", uv = { 0.2, 0 }, sink = 0.05, color = "tusk", mat = "smooth", mirror = true,
		taper = { 0.4, 0.4, axis = "y" } },
	-- small dark eyes with a glint
	{ "box", { 0.24, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.7, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.08 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
	-- small ears, skin-coloured, tilted out
	{ "box", { 0.34, 0.18, 0.36 }, on = "skull", face = "top", uv = { 0.66, -0.55 }, sink = 0.08, rot = { 0, 0, -20 }, color = "base", mirror = true, taper = { 0.55, 0.6, axis = "y" } },
}

local hoof = {
	{ "box", { 0.06, 0.22, 0.12 }, on = "hoof", face = "front", uv = { 0, -0.05 }, sink = 0.1, color = "black", mat = "smooth" },
}

return {
	archetype = "Quadruped",
	name = "Babirusa",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "94786E", dark = "5E4842", snout = "C48E88", tusk = "F0E6D2", black = "120E0C", white = "FFFFFF",
		hoof = "2A2220", tuft = "3A2E2A" },
	body = { len = 3.0, w = 1.55, h = 1.55, tuck = 0.86 },
	leg = { len = 1.9, thick = 0.42, depth = 0.46, hoofH = 0.3, knee = true, kneeAt = 0.5, out = 0.06, inset = 0.2,
		shape = { taper = 0.6, flare = 1.4, shoulder = 0.42, lean = -3, shinLean = 2, shinTaper = 0.8, hoofSlope = 0.75 },
		hind = { thick = 1.08, depth = 1.08, lean = 10, hock = 10 } },
	neck = { len = 0.9, w = 1.0, d = 1.1, angle = 55, at = 0.15, inset = 0.04, taper = 0.92 },
	head = { w = 1.2, h = 1.0, len = 1.1, pitch = 15, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.78, h = 0.6, len = 1.15, v = -0.2, sink = 0.25, taper = { 0.82, { 1, 0.85 } } } },
	tail = { len = 0.9, thick = 0.14, angle = 22, at = 0.3, segments = 2, curve = -6, taper = 0.75, tuft = { thick = 0.24, len = 0.28, color = "tuft" } },
	add = {
		Body = {
			-- darker back line, skin folds on the sides
			{ "box", { 0.45, 2.2, 0.14 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "dark" },
			{ "box", { 0.1, 0.9, 0.14 }, on = "body", face = "right", uv = { 0.35, 0.1 }, sink = 0.07, color = "dark", mirror = true },
			{ "box", { 0.1, 0.8, 0.14 }, on = "body", face = "right", uv = { -0.45, 0.2 }, sink = 0.07, color = "dark", mirror = true },
		},
		Head = head,
		ShinF = hoof,
		ShinB = hoof,
	},
}
