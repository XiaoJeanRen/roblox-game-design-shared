-- FiddlerCrab (v1, 2026-11-27): Insect template, no head or abdomen. Small wide sandy shell, eyes on tall thin
-- stalks, four pairs of short legs, and two unmirrored extraBones: ClawR is one enormous orange claw as big as the
-- body (pale smooth fingers), ClawL a tiny one. Pattern follows KingCrab.luau.
local function seg(list, a, b, t, color, name)
	local len = (b - a).Magnitude + t
	local rx, ry, rz = CFrame.lookAt(a, b):ToOrientation()
	local c = (a + b) / 2
	table.insert(list, { "box", { t, t, len }, { c.X, c.Y, c.Z }, color, rot = { math.deg(rx), math.deg(ry), math.deg(rz) }, name = name })
end
local function claw(sx, tip, t, pin, color)
	local sh = Vector3.new(sx, 1.0, -0.7)
	local parts = {}
	seg(parts, sh, tip, t, color, "arm")
	local pc = tip + Vector3.new(0, 0.05, -pin[3] / 2 + 0.15)
	table.insert(parts, { "box", pin, { pc.X, pc.Y, pc.Z }, color, name = "claw" })
	table.insert(parts, { "box", { pin[1] * 0.55, pin[2] * 0.4, pin[3] * 0.45 }, { pc.X, pc.Y + pin[2] * 0.2, pc.Z - pin[3] * 0.6 }, "tip", mat = "smooth" })
	table.insert(parts, { "box", { pin[1] * 0.45, pin[2] * 0.35, pin[3] * 0.35 }, { pc.X, pc.Y - pin[2] * 0.22, pc.Z - pin[3] * 0.55 }, "tip", mat = "smooth" })
	return { pivot = { sh.X, sh.Y, sh.Z }, parts = parts }
end
local big = claw(0.8, Vector3.new(1.55, 1.35, -1.45), 0.45, { 1.1, 1.0, 1.8 }, "claw")
local small = claw(-0.8, Vector3.new(-1.05, 0.85, -1.15), 0.16, { 0.26, 0.24, 0.4 }, "base")

local body = {
	{ "box", { 2.1, 1.4, 0.24 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.05, color = "dark", name = "plate" },
	{ "box", { 2.3, 1.65, 0.16 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
	{ "box", { 0.12, 0.12, 0.95 }, on = "plate", face = "top", uv = { 0.3, 0.8 }, sink = 0.1, color = "base", name = "stalk", mirror = true },
	{ "box", { 0.26, 0.26, 0.26 }, on = "stalk", face = "top", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
}

return {
	archetype = "Insect",
	name = "FiddlerCrab",
	scale = 0.9,
	palette = { base = "9A7444", dark = "6E5030", belly = "EADBB8", claw = "B8561E", tip = "F2E6CC", black = "141012", white = "F6F3EA" },
	body = { len = 1.6, w = 2.2, h = 0.75, float = 0.55 },
	leg = { pairs = 4, up = 0.8, rise = 35, splay = 35, thick = 0.22, yaws = { 20, 5, -10, -28 }, at = { 0.2, 0.45, 0.7, 0.92 }, hip = 0.4 },
	add = { Body = body },
	extraBones = {
		{ name = "ClawR", parent = "Body", pivot = big.pivot, parts = big.parts },
		{ name = "ClawL", parent = "Body", pivot = small.pivot, parts = small.parts },
	},
}
