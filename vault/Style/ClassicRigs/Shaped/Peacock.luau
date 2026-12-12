-- Peacock (shaped, 2026-11-28 rollout): Animals/Peacock.luau with the shaping pass. Biped template.
-- Reads as itself by: the train raised as a half-round fan of separate feathers, each narrow at the base and wide
-- at the end with a gold / blue / black eye spot (two spots on every other feather); a long slim S-curved royal
-- blue neck; a small head with a white face stripe and a crest of thin stalks with fanned tips; copper wings with
-- cream-barred coverts.
-- Joints and ends: walking-bird leg (blue feathered thigh, knee back; slim grey-brown shank forward), three
-- pointed claws forward, one back; short pale beak; wings narrowing to the tip; train feathers radiating from one
-- point above the rump.
local add = { Head = {}, Body = {}, Shin = {}, Tail = {}, Arm = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- beak, face stripes, eyes
table.insert(add.Head, { "box", { 0.34, 0.28, 0.5 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "beak", mat = "smooth",
	taper = { 0.55, { 0.85, 0.45 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.7, 0.16, 0.12 }, on = "skull", face = "right", uv = { 0.05, 0.55 }, sink = 0.05, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.6, 0.14, 0.12 }, on = "skull", face = "right", uv = { 0.1, -0.42 }, sink = 0.05, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.05 }, sink = 0.05, color = "black", mat = "smooth", mirror = true })
-- crest: thin stalks splayed sideways, each with a small fanned tip
local STALK = 0.65
for i, s in { -2, -1, 0, 1, 2 } do
	local b = -s * 12
	local nm = "stalk" .. i
	table.insert(add.Head, { "box", { 0.06, STALK, 0.06 }, { s * 0.08 - math.sin(math.rad(b)) * STALK / 2, 0.42 + STALK / 2 - 0.05, 0.05 }, "stalk", rel = "skull",
		rot = { 0, 0, b }, mat = "smooth", name = nm })
	table.insert(add.Head, { "box", { 0.2, 0.22, 0.08 }, { 0, STALK / 2 + 0.05, 0 }, "spot", rel = nm, mat = "smooth", taper = { 0.4, 1, axis = "-y" } })
end

-- green scaled back (the blue is chest and neck only)
table.insert(add.Body, { "box", { 1.7, 2.3, 0.14 }, on = "body", face = "back", uv = { 0, -0.15 }, sink = 0.07, color = "back", name = "mantle" })
for row, v in { -0.6, -0.2, 0.2, 0.6 } do
	local off = (row % 2 == 0) and 0.2 or 0
	for _, u in { -0.6, -0.2, 0.2 } do
		table.insert(add.Body, { "box", { 0.26, 0.2, 0.1 }, on = "mantle", face = "back", uv = { u + off, v }, sink = 0.04, color = "spot" })
	end
end

-- cream-barred coverts on the copper wing
table.insert(add.Arm, { "box", { 1.3, 0.8, 0.14 }, on = "arm", face = "right", uv = { 0, 0.4 }, sink = armSink(0.4), color = "bar", name = "coverts" })
for _, v in { -0.4, 0.3 } do
	table.insert(add.Arm, { "box", { 1.0, 0.12, 0.1 }, on = "coverts", face = "right", uv = { 0, v }, sink = 0.04, color = "barDark" })
end

-- the train: feathers radiating from a point near the tail tip, in the tail's plane (blade rot about local z;
-- local -y of the tail is its tip). Each blade is narrow at its base (+y end tapered) and wide at its end.
local L, BW = 5.2, 0.85
local P0y = -0.45
for i = 0, 10 do
	local a = -75 + i * 15
	local r = math.rad(a)
	local tb = (i % 2 == 0) and 0.22 or 0.28
	local nm = "fan" .. i
	table.insert(add.Tail, { "box", { BW, L, tb }, { math.sin(r) * L / 2, P0y - math.cos(r) * L / 2, ((i % 2 == 0) and -0.03 or 0.03) }, "fan", rel = "tail",
		rot = { 0, 0, a }, name = nm, taper = { 0.35, 1, axis = "y" } })
	-- eye spot near the end of every feather
	local y1 = -L / 2 + 0.6
	table.insert(add.Tail, { "box", { 0.7, 0.7, tb + 0.08 }, { 0, y1, 0 }, "gold", rel = nm })
	table.insert(add.Tail, { "box", { 0.42, 0.42, tb + 0.16 }, { 0, y1, 0 }, "spot", rel = nm })
	table.insert(add.Tail, { "box", { 0.2, 0.2, tb + 0.24 }, { 0, y1, 0 }, "black", rel = nm })
	if i % 2 == 1 then -- a smaller one halfway down every other feather
		local y2 = -L / 2 + 2.1
		table.insert(add.Tail, { "box", { 0.48, 0.48, tb + 0.08 }, { 0, y2, 0 }, "gold", rel = nm })
		table.insert(add.Tail, { "box", { 0.28, 0.28, tb + 0.16 }, { 0, y2, 0 }, "spot", rel = nm })
	end
end

-- three pointed claws forward, one back
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.14, 0.12, 0.28 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "toe", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.13, 0.12, 0.18 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "toe", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Peacock",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "1F4FC2", fan = "2E8B3A", back = "2F6E46", gold = "E8B830", spot = "163A9E", black = "14161C", white = "FAF7F0",
		beak = "8A8070", stalk = "6A6458", wing = "9C5A2C", bar = "D9C9A0", barDark = "5A3A20", feet = "7E7468", toe = "4A4038" },
	body = { w = 2.0, h = 2.9, d = 2.0, lean = 40, hipAt = 0.3 },
	leg = { len = 2.2, thick = 0.42, depth = 0.45, x = 0.55, knee = true, kneeAt = 0.55, shin = 0.55, footLen = 1.0, footH = 0.2,
		color = "base", shinColor = "feet", foot = "feet",
		shape = { lean = 12, shinLean = 8, taper = 0.6, flare = 1.6, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 2.4, w = 0.8, d = 0.85, angle = 6, rise = 0.15, taper = 0.8, angles = { 16, -8 } },
	head = { w = 0.85, h = 0.85, len = 1.1, up = 0.1, fwd = 0.25 },
	arm = { len = 2.1, thick = ARM_T, depth = 1.5, at = 0.6, angle = -55, color = "wing", taper = ARM_K },
	tail = { len = 1.5, w = 1.5, t = 0.5, angle = 165, rise = 0.8, color = "fan" },
	add = add,
}
