-- Cardinal (shaped, 2026-11-28 rollout): Animals/Cardinal.luau with the shaping pass. Biped template.
-- Reads as itself by: all bright red with a tall pointed crest leaning back; a black mask round a thick orange
-- cone beak (seed cracker, short and deep); an upright, round-chested body; long dark red tail hanging down-back.
-- Joints and ends: perching-bird leg (red feathered thigh, knee back; thin brownish shank forward), three
-- pointed claws forward and one back; folded wings narrowing to darker tips; tail a little wider at the tip.
local add = { Head = {}, Shin = {}, Arm = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- tall pointed crest: wide base on the crown, tapering to a point, tipped back
table.insert(add.Head, { "box", { 0.62, 1.25, 0.95 }, on = "skull", face = "top", uv = { 0, -0.25 }, sink = 0.25, rot = { 22, 0, 0 }, color = "base", name = "crest",
	taper = { 0.3, 0.3, axis = "y" } })

-- black mask on the skull front and chin, thick cone beak on it
table.insert(add.Head, { "box", { 1.4, 1.0, 0.16 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "black", name = "mask" })
table.insert(add.Head, { "box", { 0.62, 0.56, 0.6 }, on = "mask", face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.4, { 0.55, 0.35 }, axis = "-z" } })
-- eyes: black with a glint, inside the mask edge
table.insert(add.Head, { "box", { 0.32, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.1 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- darker red wing tips
table.insert(add.Arm, { "box", { 1.05, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "dark" })

-- perching feet: three pointed claws forward, one back
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.12, 0.11, 0.24 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.12, 0.11, 0.22 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "claw", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Cardinal",
	scale = 0.6,
	bevel = 0.12,
	palette = { base = "B81420", dark = "6E0E16", black = "0C0C0E", beak = "D8641C", white = "F4F0E8", legs = "8A5A4E", claw = "3A2620" },
	body = { w = 2.3, h = 2.5, d = 2.4, lean = 18, hipAt = 0.15, taper = { 0.9, { 1, 0.85 } } },
	leg = { len = 1.55, thick = 0.48, depth = 0.5, x = 0.55, knee = true, kneeAt = 0.55, shin = 0.48, footLen = 0.75, footH = 0.2,
		color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 10, shinLean = 7, taper = 0.6, flare = 1.4, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.6, w = 1.6, d = 1.6, angle = 0, taper = 0.92 },
	head = { w = 1.8, h = 1.7, len = 1.7, fwd = 0.12, up = 0.2 },
	arm = { len = 2.1, thick = ARM_T, depth = 1.6, at = 0.8, angle = -14, taper = ARM_K },
	tail = { len = 2.6, w = 0.9, t = 0.3, angle = 125, rise = 0.8, color = "dark", taper = 1.2 },
	add = add,
}
