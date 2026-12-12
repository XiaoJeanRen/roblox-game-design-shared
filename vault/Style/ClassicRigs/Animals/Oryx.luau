-- Oryx (v1, 2026-11-27, Opus batch): Quadruped template. Gemsbok-style oryx: a pale grey-white antelope with a
-- black face mask (nose band and eye stripes), a black stripe along the lower side, black upper legs and two very
-- long straight thin horns swept back in a line with the face.
local head = {
	{ "box", { 0.42, 0.26, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
	-- black band over the nose
	{ "box", { 0.88, 0.3, 0.12 }, on = "muzzle", face = "top", uv = { 0, -0.1 }, sink = 0.05, color = "black" },
	-- black eye stripes running down the cheeks
	{ "box", { 0.3, 0.75, 0.12 }, on = "skull", face = "front", uv = { 0.55, -0.05 }, sink = 0.05, color = "black", name = "mask", mirror = true },
	{ "box", { 0.18, 0.18, 0.12 }, on = "mask", face = "front", uv = { 0, 0.3 }, sink = 0.03, color = "white", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	-- black forehead patch
	{ "box", { 0.34, 0.34, 0.11 }, on = "skull", face = "front", uv = { 0, 0.3 }, sink = 0.04, color = "black" },
	-- ears
	{ "box", { 0.14, 0.45, 0.7 }, on = "skull", face = "right", uv = { -0.4, 0.45 }, sink = 0.08, rot = { 0, 0, -25 }, color = "base", name = "ear", mirror = true },
	{ "box", { 0.3, 0.28, 0.06 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mirror = true },
	-- two very long straight horns, swept back
	{ "box", { 0.2, 3.2, 0.2 }, { 0.25, 1.2, 1.35 }, "horn", rel = "skull", rot = { 62, 0, -4 }, mat = "smooth", name = "horn", mirror = true },
}

local body = {
	-- white belly
	{ "box", { 0.9, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
	-- black stripe along the lower side (u = forward on side faces)
	{ "box", { 2.9, 0.26, 0.12 }, on = "body", face = "right", uv = { 0, -0.3 }, sink = 0.06, color = "black", mirror = true },
	-- dark spine line
	{ "box", { 0.16, 2.5, 0.12 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.06, color = "black" },
}

-- black upper legs: wrap-around band on each leg (rel = host), pale lower leg below
local add = {
	Body = body,
	Head = head,
	LegF = { { "box", { 0.56, 0.95, 0.64 }, { 0, 0.6, 0 }, "black", rel = "leg" } },
	LegB = { { "box", { 0.6, 0.95, 0.82 }, { 0, 0.6, 0 }, "black", rel = "leg" } },
}

return {
	archetype = "Quadruped",
	name = "Oryx",
	scale = 0.9,
	palette = { base = "A8A49C", white = "EEEAE2", black = "141210", horn = "26201C", hoof = "1E1A16" },
	body = { len = 3.6, w = 1.5, h = 1.5, chest = true },
	leg = { len = 2.4, thick = 0.48, depth = 0.56, hoofH = 0.3 },
	neck = { len = 1.5, w = 0.95, d = 1.05, angle = 35, at = 0.3 },
	head = { w = 1.0, h = 0.95, len = 1.2, pitch = 15, up = 0.2, fwd = 0.3, muzzle = { w = 0.8, h = 0.6, len = 0.7, v = -0.3, sink = 0.3 } },
	tail = { len = 1.2, thick = 0.24, angle = 15, at = 0.3, tuft = { thick = 0.36, len = 0.5, color = "black" } },
	add = add,
}
