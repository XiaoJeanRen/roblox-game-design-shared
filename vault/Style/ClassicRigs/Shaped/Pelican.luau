-- Pelican (shaped, 2026-11-28 rollout): Animals/Pelican.luau with the shaping pass. Biped template.
-- Reads as itself by: a very long flat pale bill (head pitched down) with a hooked red tip and a big orange throat
-- pouch hanging under it, deepest near the throat and running out toward the tip; a neck folded back in an S on a
-- heavy leaning body; a pale yellow crest tuft at the back of the head; grey wings with black flight feathers;
-- short orange legs with wide webbed feet.
-- Joints and ends: white thigh mostly inside the body, short orange shank, webs widening toward three pointed toes;
-- wings narrowing to black tips; short tail narrowing to the tip.
local add = { Head = {}, Arm = {}, Shin = {} }

local ARM_T, ARM_K = 0.32, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- bill: long flat upper mandible, a little narrower at the tip
local BL, BW, BH, BK = 3.4, 0.72, 0.3, 0.85
table.insert(add.Head, { "box", { BW, BH, BL }, on = "skull", face = "front", uv = { 0, 0.05 }, sink = 0.08, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.7, BK, axis = "-z" } })
-- red-orange ridge along the top
table.insert(add.Head, { "box", { 0.2, 0.08, BL - 0.6 }, { 0, BH / 2 - 0.01, 0.1 }, "ridge", rel = "bill", mat = "smooth" })
-- hook hanging straight down from the tip's front edge
table.insert(add.Head, { "box", { 0.3, 0.36, 0.22 }, { 0, BH * BK / 2 - 0.18, -BL / 2 + 0.08 }, "ridge", rel = "bill", mat = "smooth",
	taper = { 0.6, 0.45, axis = "-y" } })
-- throat pouch: deepest at the throat end, the bottom rising toward the tip, the top tucked under the bill
local PL, PH = 2.9, 1.15
table.insert(add.Head, { "box", { 0.62, PH, PL }, { 0, -BH / 2 - PH / 2 + 0.06, (BL - PL) / 2 - 0.02 }, "pouch", rel = "bill", mat = "smooth", name = "pouch",
	taper = { 0.75, { 0.15, 1 }, axis = "-z" } })
-- eye with a pale yellow ring
table.insert(add.Head, { "box", { 0.32, 0.32, 0.08 }, on = "skull", face = "right", uv = { 0.35, 0.2 }, sink = 0.03, color = "ring", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.16, 0.08 }, on = "ring", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", mirror = true })
-- crest tuft at the back of the crown: two short plumes leaning back (rel skull, +z = back)
local HH = 1.05
for _, c in { { 45, 0.55, 0.3 }, { 65, 0.45, 0.45 } } do
	local a, h, z0 = math.rad(c[1]), c[2], c[3]
	table.insert(add.Head, { "box", { 0.42, h, 0.22 }, { 0, HH / 2 - 0.05 + math.cos(a) * h / 2, z0 + math.sin(a) * h / 2 }, "crest", rel = "skull",
		rot = { c[1], 0, 0 }, taper = { 0.6, 0.3, axis = "y" } })
end

-- black flight feathers at the wing end
table.insert(add.Arm, { "box", { 1.4, 0.8, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "black" })

-- webbed toes
for _, u in { -0.62, 0, 0.62 } do
	table.insert(add.Shin, { "box", { 0.18, 0.1, 0.3 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.08, color = "dark", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Pelican",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "F6F4EE", wing = "B8AE9E", black = "1A1A1E", bill = "F2D27A", ridge = "E8743A", pouch = "F28C28",
		crest = "F2E2A0", ring = "F5E27A", feet = "F09A3A", dark = "B8641A" },
	body = { w = 2.5, h = 3.4, d = 2.2, lean = 66, hipAt = 0.45, taper = { 0.86, { 1, 0.8 } } },
	leg = { len = 2.0, thick = 0.5, depth = 0.52, x = 0.7, knee = true, kneeAt = 0.6, shin = 0.75, footLen = 1.5, footH = 0.26,
		color = "base", shinColor = "feet", foot = "feet",
		shape = { lean = 10, shinLean = 6, taper = 0.6, flare = 1.6, shinTaper = 0.85, footTaper = { 1.4, { 1, 0.4 } } } },
	-- neck folded back in an S: up and back off the chest, then forward under the head
	neck = { len = 2.7, w = 0.95, d = 1.0, angle = 10, rise = 0.45, taper = 0.8, angles = { 28, -18, 22 } },
	head = { w = 1.1, h = HH, len = 1.3, pitch = 24, fwd = 0.2, up = 0.05 },
	arm = { len = 2.8, thick = ARM_T, depth = 1.7, at = 0.62, angle = -74, color = "wing", taper = ARM_K },
	tail = { len = 1.2, w = 1.3, t = 0.35, angle = 115, rise = 0.5, taper = 0.6 },
	add = add,
}
