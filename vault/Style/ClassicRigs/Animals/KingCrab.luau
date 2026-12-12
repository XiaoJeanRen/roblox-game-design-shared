-- KingCrab (v1, 2026-11-27): Insect template, no head or abdomen. Tall pear-shaped red-orange shell (a deep body with
-- a narrower front block) covered in well-spaced dark cone spikes, three pairs of long thick spiny legs, and the two
-- pincer arms as unmirrored extraBones ClawR (big crusher) and ClawL (small), so one claw can be larger. Pale underside.
local function seg(list, a, b, t, color, name)
	local len = (b - a).Magnitude + t
	local rx, ry, rz = CFrame.lookAt(a, b):ToOrientation()
	local c = (a + b) / 2
	table.insert(list, { "box", { t, t, len }, { c.X, c.Y, c.Z }, color, rot = { math.deg(rx), math.deg(ry), math.deg(rz) }, name = name })
end
local function claw(sx, tip, t, pin)
	local sh = Vector3.new(sx, 1.45, -1.2)
	local parts = {}
	seg(parts, sh, tip, t, "base", "arm")
	local pc = tip + Vector3.new(0, -0.05, -pin[3] / 2 + 0.15)
	table.insert(parts, { "box", pin, { pc.X, pc.Y, pc.Z }, "base", name = "claw" })
	table.insert(parts, { "box", { pin[1] * 0.55, pin[2] * 0.4, pin[3] * 0.45 }, { pc.X, pc.Y + pin[2] * 0.2, pc.Z - pin[3] * 0.6 }, "tip", mat = "smooth" })
	table.insert(parts, { "box", { pin[1] * 0.45, pin[2] * 0.35, pin[3] * 0.35 }, { pc.X, pc.Y - pin[2] * 0.22, pc.Z - pin[3] * 0.55 }, "tip", mat = "smooth" })
	table.insert(parts, { "box", { 0.24, 0.24, 0.24 }, on = "claw", face = "top", uv = { 0, 0.2 }, sink = 0.12, rot = { 45, 0, 0 }, color = "spike" })
	return { pivot = { sh.X, sh.Y, sh.Z }, parts = parts }
end
local big = claw(0.75, Vector3.new(1.55, 1.35, -2.4), 0.5, { 0.95, 0.85, 1.4 })
local small = claw(-0.75, Vector3.new(-1.25, 1.35, -2.1), 0.36, { 0.55, 0.5, 0.85 })

local legSpikes = {
	{ "box", { 0.3, 0.3, 0.3 }, on = "upper", face = "top", uv = { -0.3, 0 }, sink = 0.15, rot = { 0, 0, 45 }, color = "spike" },
	{ "box", { 0.3, 0.3, 0.3 }, on = "upper", face = "top", uv = { 0.5, 0 }, sink = 0.15, rot = { 0, 0, 45 }, color = "spike" },
	{ "box", { 0.2, 0.2, 0.2 }, on = "lower", face = "right", uv = { 0, 0.2 }, sink = 0.1, rot = { 45, 0, 0 }, color = "spike" },
}

local shellSpikes = {}
for _, uv in { { -0.6, 0.65 }, { 0, 0.65 }, { 0.6, 0.65 }, { -0.3, 0 }, { 0.3, 0 }, { -0.7, -0.1 }, { 0.7, -0.1 }, { -0.6, -0.65 }, { 0, -0.65 }, { 0.6, -0.65 } } do
	table.insert(shellSpikes, { "box", { 0.44, 0.44, 0.44 }, on = "plate", face = "top", uv = uv, sink = 0.22, rot = { 45, 0, 45 }, color = "spike" })
end
table.insert(shellSpikes, { "box", { 0.3, 0.3, 0.3 }, on = "snout", face = "top", uv = { 0.5, -0.2 }, sink = 0.15, rot = { 45, 0, 45 }, color = "spike", mirror = true })

local body = {
	{ "box", { 2.5, 2.2, 0.3 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.05, color = "base", name = "plate" },
	{ "box", { 1.7, 0.95, 0.7 }, on = "body", face = "front", uv = { 0, 0.1 }, sink = 0.1, color = "base", name = "snout" },
	{ "box", { 2.6, 2.3, 0.16 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
	{ "box", { 0.32, 0.4, 0.5 }, on = "snout", face = "front", uv = { 0, 0.3 }, sink = 0.1, color = "spike", mat = "smooth", name = "rostrum" },
	{ "box", { 0.14, 0.14, 0.4 }, on = "snout", face = "top", uv = { 0.3, 0.75 }, sink = 0.1, color = "base", name = "stalk", mirror = true },
	{ "box", { 0.26, 0.26, 0.26 }, on = "stalk", face = "top", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
}
for _, p in shellSpikes do table.insert(body, p) end

return {
	archetype = "Insect",
	name = "KingCrab",
	scale = 1.0,
	palette = { base = "C8401C", spike = "7A1E10", belly = "F0D2A8", tip = "3A1A14", black = "141012", white = "F6F3EA" },
	body = { len = 2.6, w = 2.8, h = 1.1, float = 0.95 },
	leg = { pairs = 3, up = 1.8, rise = 35, splay = 35, thick = 0.4, yaws = { 28, -2, -32 }, at = { 0.25, 0.55, 0.85 }, hip = 0.4 },
	add = { Body = body, LegA = table.clone(legSpikes), LegB = table.clone(legSpikes), LegC = table.clone(legSpikes) },
	extraBones = {
		{ name = "ClawR", parent = "Body", pivot = big.pivot, parts = big.parts },
		{ name = "ClawL", parent = "Body", pivot = small.pivot, parts = small.parts },
	},
}
