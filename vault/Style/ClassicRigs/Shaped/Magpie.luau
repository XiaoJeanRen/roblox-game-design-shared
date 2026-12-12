-- Magpie (shaped, 2026-11-28 rollout): Animals/Magpie.luau with the shaping pass. Biped template.
-- Reads as itself by: pied black and white (white belly, white flanks, big white shoulder patch on each wing);
-- a very long glossy blue-green tail in two pieces, the outer one thinning to a point (graduated tail); a glossy
-- blue-green wing panel; short thick black beak.
-- Joints and ends: perching-bird leg (black thigh, knee back; dark shank forward), three pointed claws forward,
-- one back; wings narrowing to the tip.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- white belly (rear half of the belly face; the chest end stays black), white flank patch under each wing
table.insert(add.Body, { "box", { 1.5, 1.5, 0.14 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "white" })
table.insert(add.Body, { "box", { 0.14, 1.0, 0.9 }, on = "body", face = "right", uv = { 0.35, -0.2 }, sink = 0.07, color = "white", mirror = true })

-- wings: white shoulder patch at the top, glossy blue-green panel below, black tips stay
table.insert(add.Arm, { "box", { 1.2, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, 0.6 }, sink = armSink(0.6), color = "white" })
table.insert(add.Arm, { "box", { 1.1, 0.9, 0.14 }, on = "arm", face = "right", uv = { 0, -0.1 }, sink = armSink(-0.1), color = "sheen" })

-- short thick beak narrowing to a point
table.insert(add.Head, { "box", { 0.48, 0.42, 0.85 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.45, { 0.75, 0.35 }, axis = "-z" } })
-- eyes: grey ring so the dark eye reads on the black head, black pupil, white glint
table.insert(add.Head, { "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "right", uv = { 0.4, 0.25 }, sink = 0.04, color = "ring", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- perching feet
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.13, 0.12, 0.27 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.13, 0.12, 0.25 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.06, color = "black", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Magpie",
	scale = 0.62,
	bevel = 0.12,
	palette = { base = "17171B", white = "F4F4F0", sheen = "1F7A80", gloss = "24504A", beak = "0E0E10", black = "060608",
		ring = "6A6660", legs = "3A3A3E" },
	body = { w = 1.9, h = 2.8, d = 1.8, lean = 45, hipAt = 0.2, taper = { 1, { 1, 0.85 } } },
	leg = { len = 2.1, thick = 0.5, depth = 0.5, x = 0.5, knee = true, kneeAt = 0.55, shin = 0.5, footLen = 0.9, footH = 0.22,
		color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 12, shinLean = 8, taper = 0.6, flare = 1.4, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.95, w = 1.2, d = 1.2, angle = 20, rise = 0.2, taper = 0.9 },
	head = { w = 1.55, h = 1.4, len = 1.55, fwd = 0.2, up = 0.15 },
	arm = { len = 2.6, thick = ARM_T, depth = 1.5, at = 0.75, angle = -45, taper = ARM_K },
	tail = { len = 2.4, w = 0.9, t = 0.36, angle = 116, rise = 0.4, color = "gloss", taper = 0.85,
		seg2 = { len = 3.2, w = 0.76, t = 0.3, angle = 110, color = "gloss", taper = 0.45 } },
	add = add,
}
