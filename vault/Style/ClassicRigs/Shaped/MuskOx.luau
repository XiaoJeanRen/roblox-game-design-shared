-- MuskOx (shaped, 2026-11-28 rollout): Animals/MuskOx.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a HELMET of cream horn boss across the whole forehead, the horns hooking DOWN past the
-- cheeks then out and up at dark tips; a long dark coat that hangs almost to the ground all round with a ragged hem
-- (lower and rounder than the yak, no stepped tiers); a pale saddle behind the shoulder hump; short pale legs.
-- Joints and ends: very short legs, mostly hidden, small hind hock, dark sloped cloven hooves; neck hidden in the
-- coat, head hung low with a hairy beard; tiny tail.
local cloven = { { "box", { 0.07, 0.22, 0.14 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "black", mat = "smooth" } }

local body = {
	-- long hair coat around the body, hem close to the ground
	{ "box", { 2.9, 2.2, 4.1 }, { 0, -0.45, 0.05 }, "hair", rel = "body", name = "skirt", bevel = 0.12 },
	-- shoulder hump (narrowing upward) and pale saddle behind it
	{ "box", { 2.1, 1.4, 0.7 }, on = "body", face = "top", uv = { 0, 0.55 }, sink = 0.14, color = "base", bevel = 0.12,
		taper = { 0.75, { 0.85, 0.5 }, axis = "y" } },
	{ "box", { 2.0, 1.7, 0.16 }, on = "body", face = "top", uv = { 0, -0.3 }, sink = 0.07, color = "saddle" },
}
-- ragged hem: locks staggered in length along both sides and across the back and front, narrowing downward
for i, u in { -0.75, -0.25, 0.25, 0.75 } do
	local long = (i % 2 == 0)
	table.insert(body, { "box", { 0.8, long and 0.75 or 0.55, long and 0.24 or 0.18 }, on = "skirt", face = "right", uv = { u, -0.9 },
		sink = long and 0.1 or 0.06, color = "hair", mirror = true, taper = { 1, 0.6, axis = "-y" } })
end
table.insert(body, { "box", { 1.4, 0.6, 0.2 }, on = "skirt", face = "back", uv = { 0, -0.9 }, sink = 0.08, color = "hair", taper = { 0.7, 1, axis = "-y" } })
table.insert(body, { "box", { 1.6, 0.55, 0.2 }, on = "skirt", face = "front", uv = { 0, -0.9 }, sink = 0.08, color = "hair", taper = { 0.7, 1, axis = "-y" } })

local head = {
	-- hairy beard under the chin, narrowing downward
	{ "box", { 1.1, 0.9, 0.9 }, on = "skull", face = "bottom", uv = { 0, -0.1 }, sink = 0.12, color = "hair", bevel = 0.1, taper = { 0.7, 0.7, axis = "-y" } },
	-- nose
	{ "box", { 0.5, 0.24, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.06, color = "black", mat = "smooth" },
	-- eyes: pale patch, dark eye
	{ "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.05 }, color = "eyep", name = "ring", mirror = true },
	{ "box", { 0.2, 0.22, 0.09 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- helmet boss across the whole forehead, with a groove down the middle
	{ "box", { 1.76, 0.6, 0.34 }, on = "skull", face = "top", uv = { 0, 0.25 }, sink = 0.12, color = "horn", mat = "smooth", name = "boss", bevel = 0.1 },
	{ "box", { 0.1, 0.62, 0.08 }, on = "boss", face = "top", uv = { 0, 0 }, sink = 0.05, color = "tip", mat = "smooth" },
	-- horns: out from the boss, hook down past the cheek, then out and up to a dark point
	{ "box", { 0.45, 0.34, 0.34 }, on = "boss", face = "right", uv = { 0, 0 }, sink = 0.06, color = "horn", mat = "smooth", name = "hornA", mirror = true },
	{ "box", { 0.3, 0.32, 0.8 }, on = "hornA", face = "bottom", uv = { 0.4, 0 }, sink = 0.07, color = "horn", mat = "smooth", name = "hornB", mirror = true },
	{ "box", { 0.3, 0.26, 0.42 }, on = "hornB", face = "right", uv = { 0, -0.7 }, sink = 0.08, color = "horn", mat = "smooth", name = "hornC", mirror = true },
	{ "box", { 0.22, 0.22, 0.42 }, on = "hornC", face = "top", uv = { 0.4, 0 }, sink = 0.05, color = "tip", mat = "smooth", mirror = true,
		taper = { 0.2, 0.2, axis = "y" } },
}

return {
	archetype = "Quadruped",
	name = "MuskOx",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "4A3020", hair = "1C120B", saddle = "B49C7C", horn = "D2C2A0", tip = "3A3028", eyep = "8C7458", pale = "C8B898", black = "0C0806", hoof = "2A221C" },
	body = { len = 3.8, w = 2.6, h = 2.2, tuck = 0.9 },
	leg = { len = 1.35, thick = 1.08, depth = 1.15, hoofH = 0.32, knee = true, kneeAt = 0.5, out = -0.05, inset = 0.3, color = "pale",
		shape = { taper = 0.75, flare = 1.3, shoulder = 0.4, lean = -2, shinLean = 1, shinTaper = 0.82, hoofSlope = 0.75 },
		hind = { thick = 1.0, depth = 1.0, lean = 7, hock = 7 } },
	neck = { len = 0.9, w = 1.6, d = 1.6, angle = 85, at = 0.0, inset = 0.02, taper = 0.9, color = "base" },
	head = { w = 1.6, h = 1.4, len = 1.45, pitch = 30, up = 0.1, fwd = 0.35, color = "base",
		muzzle = { w = 1.1, h = 0.75, len = 0.6, v = -0.35, sink = 0.3, color = "eyep", taper = { 0.88, { 1, 0.85 } } } },
	tail = { len = 0.7, thick = 0.4, angle = 25, at = 0.3, color = "hair" },
	add = {
		Body = body,
		Head = head,
		ShinF = cloven,
		ShinB = cloven,
	},
}
