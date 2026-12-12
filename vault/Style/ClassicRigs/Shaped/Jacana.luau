-- Jacana (shaped, 2026-11-28 rollout): Animals/Jacana.luau with the shaping pass. Biped template.
-- Reads as itself by: enormously long thin toes spread wide on each foot, three forward (fanned) and one back,
-- longer than the whole leg is thick by far (the lily-pad walker); a chestnut body with a glossy black head and
-- hind neck, white throat and a golden breast band; a short yellow bill with a blue shield plate on the forehead.
-- Joints and ends: medium thin legs, thigh leaning with the joint pointing BACK (the ankle), shank angled
-- forward; toes are thin tapered sticks from a small flat foot; wings narrowing to yellow-green tips; short tail.
local add = { Head = {}, Neck = {}, Body = {}, Arm = {}, Shin = {} }

local ARM_T, ARM_K = 0.22, 0.8
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- yellow bill tapering to a point, blue frontal shield above it
table.insert(add.Head, { "box", { 0.34, 0.3, 0.85 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.06, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.45, { 0.6, 0.35 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.42, 0.5, 0.16 }, on = "skull", face = "front", uv = { 0, 0.4 }, sink = 0.06, color = "shield", mat = "smooth",
	taper = { 0.8, 0.7, axis = "-y" } })

-- eyes, white throat / face below them
table.insert(add.Head, { "box", { 0.24, 0.24, 0.12 }, on = "skull", face = "right", uv = { 0.4, 0.2 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.7, 0.36, 0.12 }, on = "skull", face = "right", uv = { 0.3, -0.55 }, sink = 0.06, color = "white", mirror = true })
table.insert(add.Neck, { "box", { 0.46, 0.9, 0.12 }, on = "neck", face = "front", uv = { 0, 0.15 }, sink = 0.07, color = "white" })
-- golden breast band where the neck meets the chest
table.insert(add.Body, { "box", { 1.3, 0.5, 0.14 }, on = "body", face = "front", uv = { 0, 0.72 }, sink = 0.07, color = "gold" })

-- yellow-green flight feathers on the wing ends
table.insert(add.Arm, { "box", { 0.7, 0.6, 0.12 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "yellow" })

-- the enormous toes (rel to the flat foot): three forward toes fanned out, one long back toe, each thinning to a point
table.insert(add.Shin, { "box", { 0.09, 0.08, 1.65 }, { 0, 0, -1.02 }, "legs", rel = "foot", mat = "smooth", taper = { 0.5, 0.6, axis = "-z" } })
table.insert(add.Shin, { "box", { 0.09, 0.08, 1.35 }, { 0.49, 0, -0.78 }, "legs", rel = "foot", rot = { 0, -30, 0 }, mat = "smooth", taper = { 0.5, 0.6, axis = "-z" } })
table.insert(add.Shin, { "box", { 0.09, 0.08, 1.35 }, { -0.49, 0, -0.78 }, "legs", rel = "foot", rot = { 0, 30, 0 }, mat = "smooth", taper = { 0.5, 0.6, axis = "-z" } })
table.insert(add.Shin, { "box", { 0.09, 0.08, 1.2 }, { 0, 0, 0.78 }, "legs", rel = "foot", mat = "smooth", taper = { 0.5, 0.6, axis = "z" } })

return {
	archetype = "Biped",
	name = "Jacana",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "7A3418", black = "141416", bill = "F2C81E", shield = "3A6EE0", eye = "E8D8A0", white = "F4F2EC", gold = "D8A830",
		yellow = "C8C83A", legs = "7C9440" },
	body = { w = 1.6, h = 2.3, d = 1.5, lean = 68, hipAt = 0.35, taper = { 0.85, { 1, 0.8 } } },
	leg = { len = 2.6, thick = 0.26, depth = 0.28, x = 0.6, knee = true, kneeAt = 0.5, shin = 0.85, footLen = 0.5, footH = 0.14, color = "legs",
		shape = { lean = 9, shinLean = 7, taper = 0.85, flare = 1.15, shinTaper = 0.85 } },
	neck = { len = 1.4, w = 0.6, d = 0.62, angle = 20, rise = 0.15, color = "black", taper = 0.8, angles = { 30, 8 } },
	head = { w = 0.9, h = 0.85, len = 0.95, fwd = 0.25, up = 0.15, color = "black" },
	arm = { len = 1.8, thick = ARM_T, depth = 1.0, at = 0.7, angle = -60, color = "base", taper = ARM_K },
	tail = { len = 0.7, w = 0.8, t = 0.25, angle = 80, rise = 0.3, color = "base", taper = 0.7 },
	add = add,
}
