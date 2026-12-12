-- Reindeer (shaped, 2026-11-28 rollout): Animals/Reindeer.luau with the shaping pass. Quadruped template.
-- Reads as itself by: tall BRANCHED antlers that sweep back and up then forward, with pointed tines and a flat
-- brow shovel reaching forward over the face; a thick cream neck ruff and chest bib; dark lower legs on wide
-- splayed cloven hooves; a red nose. Stockier than the Deer, no spots.
-- Joints and ends: front legs nearly straight, hind Z (stifle forward, hock back), dark shins thinning to broad
-- hooves; long neck rising at a slant, head pitched nose-down; short white upturned tail.
local head = {
	{ "box", { 0.5, 0.36, 0.2 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.08, color = "nose", mat = "smooth", bevel = 0.06 },
	{ "box", { 0.8, 0.3, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "ruff" },
	{ "box", { 0.34, 0.38, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	-- small ears out to the sides, narrowing
	{ "box", { 0.45, 0.3, 0.55 }, on = "skull", face = "right", uv = { -0.5, 0.35 }, sink = 0.1, rot = { 0, 0, 20 }, color = "base", mirror = true,
		taper = { 0.6, 0.6, axis = "x" } },
}
local function a(size, on, face, uv, name, rot, taper)
	table.insert(head, { "box", size, on = on, face = face, uv = uv, sink = 0.06, rot = rot, color = "antler", mat = "smooth", name = name, mirror = true, taper = taper })
end
-- main beam: back and out, then bending forward, thinning toward the top
table.insert(head, { "box", { 0.28, 0.28, 1.2 }, on = "skull", face = "top", uv = { 0.45, -0.35 }, sink = 0.12, rot = { 42, 0, -24 }, color = "antler", mat = "smooth", name = "beam1", mirror = true })
a({ 0.26, 0.26, 1.0 }, "beam1", "top", { 0, 0 }, "beam2", { -30, 0, 0 }, { 0.85, 0.85, axis = "y" })
a({ 0.22, 0.22, 0.7 }, "beam2", "top", { 0, 0 }, "beam3", { -25, 0, 0 }, { 0.8, 0.8, axis = "y" })
-- tines: back off the lower beam, forward and back off the upper beam, each to a point
a({ 0.2, 0.2, 0.55 }, "beam1", "back", { 0, 0.4 }, nil, nil, { 0.35, 0.35, axis = "z" })
a({ 0.2, 0.2, 0.55 }, "beam2", "front", { 0, 0.2 }, nil, nil, { 0.35, 0.35, axis = "-z" })
a({ 0.2, 0.2, 0.5 }, "beam2", "back", { 0, 0.5 }, nil, nil, { 0.35, 0.35, axis = "z" })
-- small palm on top with two points
a({ 0.45, 0.14, 0.32 }, "beam3", "top", { 0, 0 }, "palm", nil, nil)
a({ 0.14, 0.12, 0.3 }, "palm", "top", { 0.6, 0 }, nil, nil, { 0.3, 0.5, axis = "y" })
a({ 0.14, 0.12, 0.3 }, "palm", "top", { -0.6, 0 }, nil, nil, { 0.3, 0.5, axis = "y" })
-- brow tine: forward over the face, ending in a flat shovel hanging down
a({ 0.2, 0.2, 0.9 }, "beam1", "front", { 0, -0.3 }, "brow", nil, nil)
a({ 0.12, 0.5, 0.42 }, "brow", "bottom", { 0, 0.6 }, nil, nil, { 0.7, 0.8, axis = "-y" })

-- wide splayed hoof with a cloven split
local wideHoof = {
	{ "box", { 0.85, 0.22, 0.95 }, { 0, -0.09, -0.08 }, "hoof", rel = "hoof", name = "wide", bevel = 0.06 },
	{ "box", { 0.08, 0.2, 0.12 }, on = "wide", face = "front", uv = { 0, 0 }, sink = 0.08, color = "black", mat = "smooth" },
}

return {
	archetype = "Quadruped",
	name = "Reindeer",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "5E4C3A", ruff = "CDBFA4", leg = "33271C", antler = "C9B48C", nose = "C8281E", black = "120D0A", white = "FFFFFF", hoof = "1E1812" },
	body = { len = 3.8, w = 2.0, h = 1.9, tuck = 0.82 },
	leg = { len = 2.2, thick = 0.66, depth = 0.7, hoofH = 0.4, knee = true, kneeAt = 0.55, out = 0.1, inset = 0.35, shinColor = "leg",
		shape = { taper = 0.55, flare = 1.45, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.8, hoofSlope = 0.72 },
		hind = { thick = 1.08, depth = 1.1, lean = 13, hock = 16 } },
	neck = { len = 1.8, w = 1.15, d = 1.25, angle = 32, at = 0.25, inset = 0.02, taper = 0.78 },
	head = { w = 1.4, h = 1.3, len = 1.5, pitch = 18, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.05, h = 0.85, len = 0.75, v = -0.2, sink = 0.3, taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 0.6, thick = 0.4, angle = 130, at = 0.3, segments = 2, curve = 15, taper = 0.7, color = "ruff" },
	add = {
		Body = {
			-- cream chest bib and a pale belly on the front part of the underside
			{ "box", { 1.5, 1.3, 0.3 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.12, color = "ruff", bevel = 0.08 },
			{ "box", { 1.2, 2.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.07, color = "ruff" },
		},
		Neck = {
			-- thick shaggy ruff around the lower neck, hanging longer at the front
			{ "box", { 1.55, 1.2, 1.7 }, { 0, -0.2, -0.05 }, "ruff", rel = "neck", name = "ruff", bevel = 0.1 },
			{ "box", { 1.1, 0.7, 0.4 }, on = "ruff", face = "front", uv = { 0, -0.4 }, sink = 0.12, color = "ruff", taper = { 0.7, 1, axis = "-y" } },
		},
		Head = head,
		ShinF = wideHoof,
		ShinB = wideHoof,
	},
}
