-- Robin (shaped, 2026-11-28 rollout): Animals/Robin.luau with the shaping pass. Biped template.
-- Reads as itself by: tiny round brown bird with a big orange-red face and breast and a white lower belly; a
-- thin pointed dark beak; a white eye ring; a short tail cocked up; thin long-looking shanks (upright stance).
-- Joints and ends: perching-bird leg (brown feathered thigh, knee back; thin pinkish-brown shank forward), three
-- pointed claws forward, one back; wings narrowing to darker tips.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Arm = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- orange breast and white belly (separate, not overlapping)
table.insert(add.Body, { "box", { 1.9, 1.3, 0.16 }, on = "body", face = "front", uv = { 0, 0.3 }, sink = 0.07, color = "orange" })
table.insert(add.Body, { "box", { 1.5, 0.66, 0.14 }, on = "body", face = "front", uv = { 0, -0.58 }, sink = 0.07, color = "white" })

-- orange throat (the neck thins upward: deeper sink)
table.insert(add.Neck, { "box", { 1.45, 0.5, 0.16 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.11, color = "orange" })

-- orange face mask on the skull front, thin pointed beak on it
table.insert(add.Head, { "box", { 1.5, 1.1, 0.16 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "orange", name = "mask" })
table.insert(add.Head, { "box", { 0.32, 0.26, 0.62 }, on = "mask", face = "front", uv = { 0, 0.15 }, sink = 0.04, color = "beak", mat = "smooth",
	taper = { 0.4, { 0.7, 0.35 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.45, 0.8, 0.14 }, on = "skull", face = "right", uv = { 0.85, -0.35 }, sink = 0.07, color = "orange", mirror = true })
-- eyes: white ring, black pupil, glint
table.insert(add.Head, { "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.2 }, sink = 0.05, color = "white", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.28, 0.28, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- darker wing tips
table.insert(add.Arm, { "box", { 1.05, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "dark" })

-- perching feet
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.11, 0.1, 0.24 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.05, color = "beak", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.11, 0.1, 0.22 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "beak", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Robin",
	scale = 0.6,
	bevel = 0.12,
	palette = { base = "7A5634", dark = "4E3420", orange = "E8561C", white = "F4F0E8", beak = "2A2420", black = "0C0C0E", legs = "9A6E5A" },
	body = { w = 2.4, h = 2.4, d = 2.3, lean = 15, hipAt = 0.15, taper = { 0.9, { 1, 0.85 } } },
	leg = { len = 1.6, thick = 0.46, depth = 0.48, x = 0.55, knee = true, kneeAt = 0.55, shin = 0.46, footLen = 0.75, footH = 0.2,
		color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 10, shinLean = 7, taper = 0.6, flare = 1.4, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.6, w = 1.7, d = 1.7, angle = 0, taper = 0.9 },
	head = { w = 1.9, h = 1.75, len = 1.75, fwd = 0.12, up = 0.2 },
	arm = { len = 2.0, thick = ARM_T, depth = 1.5, at = 0.8, angle = -14, taper = ARM_K },
	tail = { len = 2.0, w = 1.0, t = 0.3, angle = 140, rise = 0.8, color = "dark", taper = 1.15 },
	add = add,
}
