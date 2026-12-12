-- Binturong (shaped, 2026-11-28 rollout): Animals/Binturong.luau with the shaping pass. Quadruped template.
-- Species notes: bearcat - long low body on short thick plantigrade legs (front straight, hind slightly bent),
-- flat paws; short neck, head carried low and forward; grey muzzle tapering to a dark nose; small round ears
-- with long black tufts; very long thick tail as long as the body, held out behind and curling down at the tip.
-- Reads as itself by: shaggy black coat frosted grey with a hanging fringe, tufted ears, the long thick tail
-- (kinkajou: smooth golden coat, round head, thinner tail).
local body = {}
for i, v in { -0.75, -0.35, 0.05, 0.45, 0.8 } do
	local u = (i % 2 == 0) and 0.25 or -0.25
	table.insert(body, { "box", { 0.6, 0.55, 0.22 }, on = "body", face = "top", uv = { u, v }, sink = 0.08, color = "grey" })
end
-- shaggy fringe hanging along the lower body sides, narrowing to the tip
for i, u in { -0.5, -0.17, 0.16, 0.48 } do
	local h = (i % 2 == 0) and 0.5 or 0.4
	table.insert(body, { "box", { 0.5, h, 0.22 }, on = "body", face = "right", uv = { u, -0.95 }, sink = 0.1, color = "base", mirror = true,
		taper = { 1, 0.4, axis = "-y" } })
end

-- grey frosting along the top of each tail piece (local +z is up on a level tail piece)
local tail = {}
local r = 0.75 ^ (1 / 3)
local t = 0.75
for p = 1, 3 do
	local name = (p == 1) and "tail" or ("tail" .. p)
	local mid = t * (1 + r) / 2
	table.insert(tail, { "box", { mid * 0.5, 0.8, 0.14 }, { 0, 0, mid / 2 + 0.02 }, "grey", rel = name })
	t *= r
end

local head = {
	-- dark nose
	{ "box", { 0.42, 0.26, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.25 }, sink = 0.06, color = "nose", mat = "smooth" },
	-- grey brow band
	{ "box", { 1.1, 0.3, 0.14 }, on = "skull", face = "front", uv = { 0, 0.72 }, sink = 0.07, color = "grey" },
	-- pale eye patches, then dark red-brown eyes with a glint
	{ "box", { 0.4, 0.34, 0.12 }, on = "skull", face = "front", uv = { 0.48, 0.18 }, sink = 0.05, color = "pale", name = "patch", mirror = true },
	{ "box", { 0.26, 0.24, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- long white whiskers sticking out of the muzzle sides
	{ "box", { 0.06, 0.05, 0.75 }, on = "skull", face = "right", uv = { 0.85, -0.45 }, sink = 0.05, color = "white", mat = "smooth", mirror = true },
	{ "box", { 0.06, 0.05, 0.7 }, on = "skull", face = "right", uv = { 0.85, -0.65 }, sink = 0.07, color = "white", mat = "smooth", rot = { 0, 0, 12 }, mirror = true },
	-- small round grey ears with long black tufts narrowing to a point
	{ "box", { 0.42, 0.3, 0.32 }, on = "skull", face = "top", uv = { 0.62, -0.3 }, sink = 0.06, color = "grey", name = "ear", mirror = true },
	{ "box", { 0.22, 0.2, 0.75 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "black", mirror = true,
		taper = { 0.3, 0.35, axis = "y" } },
	-- shag on the head top
	{ "box", { 0.7, 0.45, 0.2 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.09, color = "grey" },
}

return {
	archetype = "Quadruped",
	name = "Binturong",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "262220", grey = "6E665C", pale = "B8AE9E", nose = "120E0C", eye = "5A2A18", black = "0C0A0A", white = "FFFFFF",
		muz = "4E4842", hoof = "1A1614" },
	body = { len = 3.7, w = 1.75, h = 1.55, tuck = 0.9 },
	leg = { len = 0.85, thick = 0.62, depth = 0.7, hoofH = 0.28, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.2,
		shape = { taper = 0.7, flare = 1.35, shoulder = 0.42, lean = 0, shinLean = 2, shinTaper = 0.9, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 8, hock = 6 } },
	neck = { len = 0.8, w = 1.05, d = 1.0, angle = 50, at = 0.22, inset = 0.04, taper = 0.9 },
	head = { w = 1.45, h = 1.2, len = 1.2, pitch = 5, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.8, h = 0.58, len = 0.65, v = -0.35, sink = 0.3, color = "muz", taper = { 0.7, { 1, 0.7 } } } },
	tail = { len = 3.6, thick = 0.75, angle = 94, at = 0.3, segments = 3, curve = 12, taper = 0.75, tuft = { thick = 0.6, len = 0.45, color = "base" } },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
	},
}
