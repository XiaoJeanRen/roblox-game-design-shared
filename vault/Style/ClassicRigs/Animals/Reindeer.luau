-- Reindeer (v1, 2026-11-27, Opus batch): Quadruped template with knees. Stocky grey-brown reindeer: thick
-- cream neck ruff and chest bib, dark lower legs on wide splayed hooves, red nose, tall branching antlers that
-- sweep back and up then forward, with a flat brow tine reaching forward over the face, short white tail.
local head = {
	{ "box", { 0.5, 0.36, 0.2 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.05, color = "nose", mat = "smooth" },
	{ "box", { 0.8, 0.3, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "ruff" },
	{ "box", { 0.34, 0.38, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	-- small ears out to the sides
	{ "box", { 0.45, 0.3, 0.5 }, on = "skull", face = "right", uv = { -0.5, 0.35 }, sink = 0.1, rot = { 0, 0, 20 }, color = "base", mirror = true },
}
local function a(size, on, face, uv, name, rot)
	table.insert(head, { "box", size, on = on, face = face, uv = uv, sink = 0.05, rot = rot, color = "antler", mat = "smooth", name = name, mirror = true })
end
-- main beam: back and out, then bending forward
table.insert(head, { "box", { 0.26, 0.26, 1.2 }, on = "skull", face = "top", uv = { 0.45, -0.35 }, sink = 0.12, rot = { 42, 0, -24 }, color = "antler", mat = "smooth", name = "beam1", mirror = true })
a({ 0.24, 0.24, 1.0 }, "beam1", "top", { 0, 0 }, "beam2", { -30, 0, 0 })
a({ 0.2, 0.2, 0.6 }, "beam2", "top", { 0, 0 }, "beam3", { -25, 0, 0 })
-- tines: back off the lower beam, forward off the upper beams, a small palm on top
a({ 0.18, 0.18, 0.55 }, "beam1", "back", { 0, 0.4 }, nil, nil)
a({ 0.18, 0.18, 0.5 }, "beam2", "front", { 0, 0.2 }, nil, nil)
a({ 0.18, 0.18, 0.45 }, "beam2", "back", { 0, 0.5 }, nil, nil)
a({ 0.4, 0.12, 0.3 }, "beam3", "top", { 0, 0 }, nil, nil)
-- brow tine: forward over the face, ending in a flat shovel
a({ 0.18, 0.18, 0.9 }, "beam1", "front", { 0, -0.3 }, "brow", nil)
a({ 0.12, 0.45, 0.4 }, "brow", "bottom", { 0, 0.6 }, nil, nil)

local wideHoof = { { "box", { 0.85, 0.22, 0.95 }, { 0, -0.09, -0.08 }, "hoof", rel = "hoof" } }

return {
	archetype = "Quadruped",
	name = "Reindeer",
	scale = 0.85,
	palette = { base = "5E4C3A", ruff = "CDBFA4", leg = "33271C", antler = "C9B48C", nose = "C8281E", black = "120D0A", white = "FFFFFF", hoof = "1E1812" },
	body = { len = 3.8, w = 2.0, h = 1.9 },
	leg = { len = 2.2, thick = 0.7, knee = true, hoofH = 0.4, shinColor = "leg", hind = { thick = 1.1, depth = 1.3, lean = 10 } },
	neck = { len = 1.9, w = 1.2, d = 1.3, angle = 30, at = 0.25 },
	head = { w = 1.4, h = 1.3, len = 1.5, pitch = 18, up = 0.2, fwd = 0.3, muzzle = { w = 1.05, h = 0.85, len = 0.7, v = -0.2, sink = 0.3 } },
	tail = { len = 0.6, thick = 0.4, angle = 130, at = 0.3, color = "ruff" },
	add = {
		Body = {
			-- cream chest bib and a pale belly
			{ "box", { 1.5, 1.3, 0.3 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.1, color = "ruff" },
			{ "box", { 1.2, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "ruff" },
		},
		Neck = {
			-- thick shaggy ruff around the neck
			{ "box", { 1.7, 1.2, 1.8 }, { 0, -0.15, -0.05 }, "ruff", rel = "neck", name = "ruff" },
			{ "box", { 1.2, 0.6, 0.35 }, on = "ruff", face = "front", uv = { 0, -0.4 }, sink = 0.1, color = "ruff" },
		},
		Head = head,
		ShinF = wideHoof,
		ShinB = wideHoof,
	},
}
