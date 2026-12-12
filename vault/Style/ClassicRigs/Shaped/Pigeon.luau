-- Pigeon (shaped, 2026-11-28 rollout): Animals/Pigeon.luau with the shaping pass. Biped template.
-- Reads as itself by: plump grey body with a full chest and a back sloping to the tail; a small head on a short
-- dark neck with green and purple sheen; a small dark beak with a white cere; orange eyes; two black wing bars;
-- a dark band across the tail tip; short red legs.
-- Joints and ends: walking-bird leg (grey feathered thigh, knee back; short red shank forward), three pointed
-- dark claws forward, one back; wings narrowing to the tip; neck thinner toward the head.
local add = { Head = {}, Neck = {}, Shin = {}, Tail = {}, Arm = {} }

local ARM_T, ARM_K = 0.32, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end
local NECK_W, NECK_K = 1.3, 0.85
local function neckSink(v) return 0.07 + NECK_W * (1 - NECK_K) / 2 * (1 + v) / 2 end -- the neck thins toward the head (v = 1)

-- small beak narrowing to a point, white cere on its base
table.insert(add.Head, { "box", { 0.4, 0.34, 0.66 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.5, { 0.75, 0.45 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.46, 0.22, 0.2 }, on = "beak", face = "top", uv = { 0, 0.55 }, sink = 0.1, color = "cere", mat = "smooth" })
-- orange eyes with black pupils
table.insert(add.Head, { "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.25 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.18, 0.1 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- iridescent neck: green upper patch, purple lower patch on each side
table.insert(add.Neck, { "box", { 1.0, 0.45, 0.14 }, on = "neck", face = "right", uv = { 0, 0.3 }, sink = neckSink(0.3), color = "green", mirror = true })
table.insert(add.Neck, { "box", { 1.1, 0.45, 0.14 }, on = "neck", face = "right", uv = { 0, -0.3 }, sink = neckSink(-0.3) - 0.03, color = "purple", mirror = true })

-- two dark wing bars
table.insert(add.Arm, { "box", { 1.4, 0.3, 0.14 }, on = "arm", face = "right", uv = { 0, -0.1 }, sink = armSink(-0.1), color = "bar" })
table.insert(add.Arm, { "box", { 1.3, 0.3, 0.14 }, on = "arm", face = "right", uv = { 0, -0.5 }, sink = armSink(-0.5), color = "bar" })

-- dark tail band near the tip (the tail widens toward the tip: less sink)
table.insert(add.Tail, { "box", { 1.4, 0.5, 0.14 }, on = "tail", face = "back", uv = { 0, -0.7 }, sink = 0.05, color = "bar" })

-- feet
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.14, 0.12, 0.28 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.14, 0.12, 0.24 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.06, color = "claw", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Pigeon",
	scale = 0.65,
	bevel = 0.12,
	palette = { base = "565254", wing = "77727A", neck = "3C3A42", green = "3E8A5A", purple = "7A4A8C", bar = "24242A",
		beak = "2E2A2E", cere = "F2F0EA", eye = "E07A2A", black = "0E0E10", legs = "D2485E", claw = "3A2A2E" },
	-- full chest: the head end keeps its belly side, only the back slopes in
	body = { w = 2.5, h = 2.8, d = 2.5, lean = 40, hipAt = 0.25, taper = { 0.95, { 1, 0.85 } } },
	leg = { len = 2.0, thick = 0.6, depth = 0.6, x = 0.65, knee = true, kneeAt = 0.6, shin = 0.5, footLen = 0.95, footH = 0.22,
		color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 12, shinLean = 8, taper = 0.6, flare = 1.5, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 1.7, w = NECK_W, d = 1.3, angle = 12, rise = 0.35, color = "neck", taper = NECK_K },
	head = { w = 1.4, h = 1.2, len = 1.4, fwd = 0.2, up = 0.25, color = "neck" },
	arm = { len = 2.4, thick = ARM_T, depth = 1.8, at = 0.72, angle = -45, color = "wing", taper = ARM_K },
	tail = { len = 1.8, w = 1.3, t = 0.3, angle = 112, rise = 0.4, taper = 1.15 },
	add = add,
}
