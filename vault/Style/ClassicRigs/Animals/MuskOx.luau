-- MuskOx (v1, 2026-11-27, Opus batch): Quadruped template, no knees. Low, massive musk ox: a long dark-brown hair
-- skirt that hangs almost to the ground all round with a ragged hem, a paler saddle on the back behind the shoulder
-- hump, a low head with a hairy beard, a broad cream horn boss across the forehead with horns that hook down past
-- the cheeks then out and up at dark tips, and short pale legs.
local body = {
	-- long hair skirt around the body, hem close to the ground
	{ "box", { 2.9, 2.2, 4.1 }, { 0, -0.45, 0.05 }, "hair", rel = "body", name = "skirt" },
	-- shoulder hump and pale saddle behind it
	{ "box", { 2.1, 1.3, 0.6 }, on = "body", face = "top", uv = { 0, 0.55 }, sink = 0.1, color = "base", name = "hump" },
	{ "box", { 2.0, 1.7, 0.16 }, on = "body", face = "top", uv = { 0, -0.3 }, sink = 0.07, color = "saddle" },
}
-- ragged hem: locks staggered in length along both sides and across the back
for i, u in { -0.75, -0.25, 0.25, 0.75 } do
	local long = (i % 2 == 0)
	table.insert(body, { "box", { 0.8, long and 0.75 or 0.55, long and 0.24 or 0.18 }, on = "skirt", face = "right", uv = { u, -0.9 }, sink = long and 0.1 or 0.06, color = "hair", mirror = true })
end
table.insert(body, { "box", { 1.4, 0.6, 0.2 }, on = "skirt", face = "back", uv = { 0, -0.9 }, sink = 0.08, color = "hair" })

local head = {
	-- beard under the chin
	{ "box", { 1.1, 0.9, 0.8 }, on = "skull", face = "bottom", uv = { 0, -0.1 }, sink = 0.1, color = "hair" },
	-- nose
	{ "box", { 0.5, 0.24, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
	-- eyes: pale patch, dark eye
	{ "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.05 }, color = "eyep", name = "ring", mirror = true },
	{ "box", { 0.2, 0.22, 0.09 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- broad horn boss across the forehead
	{ "box", { 1.76, 0.5, 0.3 }, on = "skull", face = "top", uv = { 0, 0.3 }, sink = 0.1, color = "horn", mat = "smooth", name = "boss" },
	-- horns: out from the boss, hook down past the cheek, then out and up
	{ "box", { 0.45, 0.3, 0.3 }, on = "boss", face = "right", uv = { 0, 0 }, sink = 0.05, color = "horn", mat = "smooth", name = "hornA", mirror = true },
	{ "box", { 0.28, 0.3, 0.75 }, on = "hornA", face = "bottom", uv = { 0.4, 0 }, sink = 0.06, color = "horn", mat = "smooth", name = "hornB", mirror = true },
	{ "box", { 0.28, 0.24, 0.4 }, on = "hornB", face = "right", uv = { 0, -0.7 }, sink = 0.08, color = "horn", mat = "smooth", name = "hornC", mirror = true },
	{ "box", { 0.2, 0.2, 0.36 }, on = "hornC", face = "top", uv = { 0.4, 0 }, sink = 0.05, color = "tip", mat = "smooth", mirror = true },
}

return {
	archetype = "Quadruped",
	name = "MuskOx",
	scale = 0.9,
	palette = { base = "4A3020", hair = "1C120B", saddle = "B49C7C", horn = "D2C2A0", tip = "3A3028", eyep = "8C7458", pale = "C8B898", black = "0C0806", hoof = "2A221C" },
	body = { len = 3.8, w = 2.6, h = 2.2 },
	leg = { len = 1.35, thick = 0.75, depth = 0.85, hoofH = 0.32, out = -0.05, inset = 0.3, color = "pale", hind = { thick = 1.0, depth = 1.0, lean = 0 } },
	neck = { len = 1.0, w = 1.7, d = 1.6, angle = 85, at = 0.0, color = "base" },
	head = { w = 1.6, h = 1.4, len = 1.45, pitch = 30, up = 0.1, fwd = 0.35, color = "base", muzzle = { w = 1.1, h = 0.75, len = 0.6, v = -0.35, sink = 0.3, color = "eyep" } },
	tail = { len = 0.7, thick = 0.4, angle = 25, at = 0.3, color = "hair" },
	add = {
		Body = body,
		Head = head,
	},
}
