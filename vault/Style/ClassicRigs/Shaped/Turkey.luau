-- Turkey (shaped, 2026-11-28 rollout): Animals/Turkey.luau with the shaping pass. Biped template.
-- Reads as itself by: a strutting tom's upright fan of broad feathers in rust / black / cream bands (fewer, wider
-- feathers than the peacock train, no eye spots); a bare blue head with a long red snood hanging beside the beak and
-- a big red wattle under the chin; a dark bronze barrel body with copper scale bars and a black beard tuft on the
-- breast; pink legs with a spur.
-- Joints and ends: walking-bird leg (bronze feathered thigh, knee back; stout pink shank forward with a spur),
-- three pointed claws forward, one back; short pale beak; wings drooping a little; fan feathers rounded wide ends.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Tail = {}, Arm = {} }

local ARM_T, ARM_K = 0.36, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end
local NECK_D, NECK_K = 0.8, 0.85
local function neckSink(v) return 0.07 + NECK_D * (1 - NECK_K) / 2 * (1 + v) / 2 end

-- beak, eyes, snood beside the beak, wattle hanging under the chin
table.insert(add.Head, { "box", { 0.42, 0.32, 0.5 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.55, { 0.85, 0.45 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.08 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.17, 0.95, 0.2 }, { 0.3, -0.12, -0.64 }, "red", rel = "skull", mat = "smooth", taper = { 1.2, 1.1, axis = "-y" } })
table.insert(add.Head, { "box", { 0.4, 0.55, 0.85 }, on = "skull", face = "bottom", uv = { 0, 0.35 }, sink = 0.12, color = "red", mat = "smooth",
	taper = { 0.8, 0.65, axis = "-y" } })
-- red caruncles down the front of the neck
for _, v in { -0.5, 0.0 } do
	table.insert(add.Neck, { "box", { 0.5, 0.36, 0.14 }, on = "neck", face = "front", uv = { 0, v }, sink = neckSink(v), color = "red", mat = "smooth" })
end

-- copper scale bars on the back and sides (the body narrows toward the chest end, v = 1: bars there sit deeper)
for row, v in { -0.55, -0.15, 0.25, 0.65 } do
	local off = (row % 2 == 0) and 0.2 or 0
	for _, u in { -0.6, -0.2, 0.2 } do
		table.insert(add.Body, { "box", { 0.44, 0.16, 0.12 }, on = "body", face = "back", uv = { (u + off) * 0.9, v }, sink = 0.06 + 0.2 * 2.9 / 2 * (v + 1) / 2, color = "sheen" })
	end
	for _, u in { -0.5, -0.1, 0.3 } do
		table.insert(add.Body, { "box", { 0.44, 0.16, 0.12 }, on = "body", face = "right", uv = { u + off, v }, sink = 0.06 + 0.15 * 3.0 / 2 * (v + 1) / 2, color = "sheen", mirror = true })
	end
end
-- black beard tuft hanging from the breast
table.insert(add.Body, { "box", { 0.32, 1.0, 0.24 }, on = "body", face = "front", uv = { 0, 0.35 }, sink = 0.08, color = "black",
	taper = { 0.6, 0.6, axis = "-y" } })

-- wing: cream bars on the primaries
for _, v in { -0.7, -0.35 } do
	table.insert(add.Arm, { "box", { 1.6, 0.22, 0.14 }, on = "arm", face = "right", uv = { 0, v }, sink = armSink(v), color = "cream" })
end

-- the fan: broad feathers radiating from near the tail tip (blade rot about local z; local -y of the tail is its
-- tip), narrow at the base, each with a rust band, a black band and a cream tip (band = section there + 0.06)
local L, BW, BASEK = 3.9, 1.05, 0.45
local P0y = -0.35
local function wAt(y) return BW * (BASEK + (1 - BASEK) * (0.5 - y / L)) end
for i = 0, 8 do
	local a = -72 + i * 18
	local r = math.rad(a)
	local tb = (i % 2 == 0) and 0.24 or 0.3
	local nm = "fan" .. i
	table.insert(add.Tail, { "box", { BW, L, tb }, { math.sin(r) * L / 2, P0y - math.cos(r) * L / 2, ((i % 2 == 0) and -0.03 or 0.03) }, "fan", rel = "tail",
		rot = { 0, 0, a }, name = nm, taper = { BASEK, 1, axis = "y" } })
	for _, b in { { 0.22, 0.44, "cream" }, { 0.72, 0.42, "black" }, { 1.25, 0.4, "rust" } } do
		local y = -L / 2 + b[1]
		table.insert(add.Tail, { "box", { wAt(y) + 0.06, b[2], tb + 0.06 }, { 0, y, 0 }, b[3], rel = nm })
	end
end

-- spur on the back of the shank, three pointed claws forward, one back
table.insert(add.Shin, { "box", { 0.12, 0.12, 0.22 }, on = "shin", face = "back", uv = { 0, -0.35 }, sink = 0.07, color = "toe", mat = "smooth",
	taper = { 0.4, 0.4, axis = "z" } })
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.15, 0.13, 0.3 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "toe", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.14, 0.12, 0.2 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "toe", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Turkey",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "35261C", sheen = "8A5A2E", fan = "6B4326", rust = "A0522D", cream = "EBD9B0", black = "141210", skin = "8FB4E0",
		red = "D42A2A", beak = "C9B48A", white = "FFFFFF", feet = "C79A94", toe = "8A6A64", wing = "5E4630" },
	-- barrel: narrower toward the chest end, back sloping in, breast kept full
	body = { w = 3.0, h = 3.2, d = 2.9, lean = 30, hipAt = 0.25, taper = { 0.85, { 1, 0.8 } } },
	leg = { len = 2.1, thick = 0.54, depth = 0.56, x = 0.75, knee = true, kneeAt = 0.55, shin = 0.55, footLen = 1.15, footH = 0.22,
		color = "base", shinColor = "feet", foot = "feet",
		shape = { lean = 12, shinLean = 8, taper = 0.6, flare = 1.6, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 1.5, w = 0.75, d = NECK_D, angle = 5, rise = 0.1, color = "skin", taper = NECK_K },
	head = { w = 0.9, h = 0.95, len = 1.1, up = 0.15, fwd = 0.2, color = "skin" },
	arm = { len = 2.4, thick = ARM_T, depth = 2.0, at = 0.6, angle = -35, color = "wing", taper = ARM_K },
	tail = { len = 1.2, w = 1.6, t = 0.45, angle = 172, rise = 0.75, color = "fan" },
	add = add,
}
