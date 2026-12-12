-- Oystercatcher (shaped, 2026-11-28 rollout): Animals/Oystercatcher.luau with the shaping pass. Biped template.
-- Reads as itself by: a very long straight orange-red bill, deep at the base and ending in a blunt chisel tip (not a
-- point); a red eye in an orange-red ring; pied plumage, black head, neck, breast, back and wings sharply cut off
-- from a white belly and flanks, a white wing bar and a white rump with a black tail tip; sturdy pink legs.
-- Joints and ends: white feathered thigh, pink shank angled forward with the ankle pointing back, three short toes
-- (shorebird, not webbed); folded wings narrowing to the tip; short tail.
-- Changed from the library file: the body was an upright near-cube (lean 15, depth 2.7 > length 2.2); now a
-- leaning shorebird body (lean 58) of about the same size.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {}, Tail = {} }

local ARM_T, ARM_K = 0.3, 0.72
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end
local BODY_W, BODY_KX = 2.2, 0.86
-- side marking centred at v on the body (x taper toward the chest end)
local function sideSink(v) return 0.07 + BODY_W * (1 - BODY_KX) / 2 * (v + 1) / 2 end

-- long straight bill: deep at the base, blunt chisel tip
table.insert(add.Head, { "box", { 0.3, 0.32, 2.0 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.08, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.6, 0.55, axis = "-z" } })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.32 }, { 0, 0, -0.86 }, "tip", rel = "beak", mat = "smooth", taper = { 0.9, 0.9, axis = "-z" } })
-- red eye: orange-red ring, red iris, dark pupil
table.insert(add.Head, { "box", { 0.34, 0.34, 0.08 }, on = "skull", face = "right", uv = { 0.25, 0.25 }, color = "ring", mat = "smooth", name = "eyering", mirror = true })
table.insert(add.Head, { "box", { 0.22, 0.22, 0.08 }, on = "eyering", face = "right", uv = { 0, 0 }, color = "red", mat = "smooth", name = "iris", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.06 }, on = "iris", face = "right", uv = { 0, 0 }, color = "pupil", mat = "smooth", mirror = true })

-- white belly and flanks, cut off sharply from the black breast
table.insert(add.Body, { "box", { 1.9, 2.0, 0.16 }, on = "body", face = "front", uv = { 0, -0.3 }, sink = 0.08, color = "white" })
table.insert(add.Body, { "box", { 1.4, 1.3, 0.14 }, on = "body", face = "right", uv = { -0.45, -0.3 }, sink = sideSink(-0.3), color = "white", mirror = true })

-- white wing bar
table.insert(add.Arm, { "box", { 1.0, 0.28, 0.14 }, on = "arm", face = "right", uv = { 0, 0.05 }, sink = armSink(0.05), color = "white" })

-- three short toes forward, one small back toe
for _, c in { { -0.6, 0.3 }, { 0, 0.36 }, { 0.6, 0.3 } } do
	table.insert(add.Shin, { "box", { 0.13, 0.1, c[2] }, on = "foot", face = "front", uv = { c[1], -0.3 }, sink = 0.06, color = "toe", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end

-- white rump: base of the tail white, the tip black
table.insert(add.Tail, { "box", { 1.42, 0.6, 0.14 }, on = "tail", face = "back", uv = { 0, 0.45 }, sink = 0.07 + 0.25 * 0.3 / 2 * 0.275, color = "white" })

return {
	archetype = "Biped",
	name = "Oystercatcher",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "1A1A1C", white = "F4F4F2", beak = "E2501E", tip = "E89A30", ring = "E8642A", red = "C81E1E", pupil = "141210",
		feet = "E0A2A2", toe = "B07474", wing = "222224" },
	body = { w = BODY_W, h = 3.0, d = 2.2, lean = 58, hipAt = 0.35, taper = { BODY_KX, { 1, 0.8 } } },
	leg = { len = 2.3, thick = 0.36, depth = 0.4, x = 0.55, knee = true, kneeAt = 0.5, shin = 0.8, footLen = 0.95, footH = 0.2,
		color = "white", shinColor = "feet", foot = "feet",
		shape = { lean = 9, shinLean = 7, taper = 0.8, flare = 1.3, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.5 } } } },
	neck = { len = 1.2, w = 0.9, d = 0.95, angle = 18, rise = 0.25, color = "base", taper = 0.85 },
	head = { w = 1.05, h = 1.0, len = 1.1, up = 0.2, fwd = 0.2, color = "base" },
	arm = { len = 2.1, thick = ARM_T, depth = 1.5, at = 0.65, angle = -62, color = "wing", taper = ARM_K },
	tail = { len = 1.2, w = 1.5, t = 0.25, angle = 118, rise = 0.6, color = "base", taper = 0.7 },
	add = add,
}
