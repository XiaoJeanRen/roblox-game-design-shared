-- Stork (shaped, 2026-11-28 rollout): Animals/Stork.luau with the shaping pass. Biped template.
-- Reads as itself by: a long straight red bill, thick at the base and tapering to a point; white body with the rear
-- half of the folded wings black (flight feathers) running past the short white tail; a long, nearly straight
-- white neck; very long red legs; a black eye in a dark bare patch.
-- Joints and ends: very long stick legs, thigh leaning with the joint pointing BACK (the ankle), joint knob, shank
-- angled forward, toes with small webs; wings narrowing to black tips; short tapering tail.
local add = { Head = {}, Shin = {}, Arm = {} }

local ARM_T, ARM_K = 0.32, 0.8
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- long straight bill narrowing to a point
table.insert(add.Head, { "box", { 0.46, 0.44, 2.4 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "red", mat = "smooth", name = "bill",
	taper = { 0.3, { 0.4, 0.3 }, axis = "-z" } })
-- eyes with a dark bare patch
table.insert(add.Head, { "box", { 0.42, 0.36, 0.1 }, on = "skull", face = "right", uv = { 0.4, 0.15 }, sink = 0.04, color = "mask", mat = "smooth", name = "mask", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "mask", face = "right", uv = { 0, 0.1 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- black flight feathers: rear half of the folded wing, wrapping the tapered wing end so it reads from both sides
table.insert(add.Arm, { "box", { 1.5, 1.4, 0.14 }, on = "arm", face = "right", uv = { 0, -0.5 }, sink = armSink(-0.5), color = "black" })
table.insert(add.Arm, { "box", { 0.34, 1.0, 1.4 }, { 0, -1.05, 0 }, "black", rel = "arm" })

-- joint knob, toes with small webs
table.insert(add.Shin, { "box", { 0.4, 0.36, 0.3 }, on = "shin", face = "back", uv = { 0, 0.9 }, sink = 0.19, color = "red" })
for _, c in { { -0.6, 0.38 }, { 0, 0.46 }, { 0.6, 0.38 } } do
	table.insert(add.Shin, { "box", { 0.14, 0.11, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "dark", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Stork",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "F6F5F0", red = "D8382A", dark = "8A2016", black = "16161A", mask = "2A2A2E" },
	body = { w = 2.2, h = 3.4, d = 2.0, lean = 74, hipAt = 0.42, taper = { 0.85, { 1, 0.8 } } },
	leg = { len = 4.6, thick = 0.38, depth = 0.4, x = 0.58, knee = true, kneeAt = 0.5, shin = 0.85, footLen = 1.1, footH = 0.2, color = "red",
		shape = { lean = 9, shinLean = 7, taper = 0.85, flare = 1.15, shinTaper = 0.85, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 2.9, w = 0.9, d = 0.95, angle = 14, rise = 0.4, taper = 0.7, angles = { 24, 10, 4 } },
	head = { w = 1.0, h = 0.9, len = 1.2, fwd = 0.2, up = 0.1, pitch = 6 },
	arm = { len = 3.2, thick = ARM_T, depth = 1.6, at = 0.7, angle = -80, color = "base", taper = ARM_K },
	tail = { len = 1.1, w = 1.2, t = 0.32, angle = 105, rise = 0.5, taper = 0.7 },
	add = add,
}
