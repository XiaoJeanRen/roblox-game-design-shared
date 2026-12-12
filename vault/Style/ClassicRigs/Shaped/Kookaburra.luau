-- Kookaburra (shaped, 2026-11-28 rollout): Animals/Kookaburra.luau with the shaping pass. Biped template.
-- Reads as itself by: a stocky cream bird with a very big flat-crowned head; a long heavy wedge beak, dark on top
-- and pale underneath, tapering to a point; a dark brown stripe through the eye; brown wings with a sky-blue
-- shoulder patch; a long rufous tail barred dark.
-- Joints and ends: short kingfisher-family leg (cream thigh, short grey shank), three toes forward and one back;
-- folded wings narrowing to the tip; tail widening slightly toward the tip.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {}, Tail = {} }

local ARM_T, ARM_K = 0.32, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- long heavy beak: dark upper wedge, pale lower wedge, both narrowing to the point
table.insert(add.Head, { "box", { 0.62, 0.44, 1.75 }, on = "skull", face = "front", uv = { 0, -0.08 }, sink = 0.1, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.35, { 0.8, 0.3 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.54, 0.3, 1.5 }, on = "skull", face = "front", uv = { 0, -0.4 }, sink = 0.14, color = "beakLow", mat = "smooth",
	taper = { 0.4, { 0.4, 1 }, axis = "-z" } })

-- dark eye stripe through the eye, eye on it
table.insert(add.Head, { "box", { 1.7, 0.36, 0.12 }, on = "skull", face = "right", uv = { 0.05, 0.05 }, sink = 0.06, color = "dark", name = "stripe", mirror = true })
table.insert(add.Head, { "box", { 0.38, 0.38, 0.1 }, on = "stripe", face = "right", uv = { 0.38, 0 }, sink = 0.05, color = "white", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
-- brown crown patch
table.insert(add.Head, { "box", { 1.2, 1.3, 0.14 }, on = "skull", face = "top", uv = { 0, -0.15 }, sink = 0.07, color = "brown" })

-- brown back (the body's back slopes in toward the head end: a little extra sink)
table.insert(add.Body, { "box", { 1.8, 1.8, 0.16 }, on = "body", face = "back", uv = { 0, -0.1 }, sink = 0.1, color = "brown" })

-- sky-blue shoulder patch and dark flight-feather tips
table.insert(add.Arm, { "box", { 1.0, 0.5, 0.14 }, on = "arm", face = "right", uv = { 0, 0.4 }, sink = armSink(0.4), color = "blue" })
table.insert(add.Arm, { "box", { 0.9, 0.5, 0.14 }, on = "arm", face = "right", uv = { 0, -0.65 }, sink = armSink(-0.65), color = "dark" })

-- dark bars across the tail on both faces (the tail widens a little toward the tip)
for _, f in { "front", "back" } do
	for _, v in { -0.55, -0.15, 0.25 } do
		table.insert(add.Tail, { "box", { 1.05, 0.16, 0.14 }, on = "tail", face = f, uv = { 0, v }, sink = 0.05, color = "dark" })
	end
end

-- feet: three toes forward, one back
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.14, 0.13, 0.28 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "dark", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.14, 0.13, 0.24 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.06, color = "dark", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Kookaburra",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "CDBC94", brown = "5A3A22", dark = "2E2018", blue = "3A7AB8", beak = "2A2622", beakLow = "C8B898", white = "F4F0E8", black = "0C0C0E", legs = "8A7A60", rufous = "8A4E26" },
	body = { w = 2.5, h = 2.6, d = 2.5, lean = 22, hipAt = 0.15, taper = { 0.92, { 1, 0.85 } } },
	leg = { len = 1.6, thick = 0.55, depth = 0.55, x = 0.6, knee = true, kneeAt = 0.55, shin = 0.45, footLen = 0.8, footH = 0.2,
		color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 10, shinLean = 6, taper = 0.6, flare = 1.4, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.7, w = 1.8, d = 1.7, angle = 5, taper = 0.92 },
	head = { w = 2.3, h = 2.0, len = 2.1, fwd = 0.15, up = 0.35 },
	arm = { len = 2.3, thick = ARM_T, depth = 1.7, at = 0.8, angle = -15, color = "brown", taper = ARM_K },
	tail = { len = 2.4, w = 1.0, t = 0.3, angle = 75, rise = 0.6, color = "rufous", taper = 1.15 },
	add = add,
}
