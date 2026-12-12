-- Spoonbill (shaped, 2026-11-28 rollout): Animals/Spoonbill.luau with the shaping pass. Biped template.
-- Reads as itself by: a long flat grey bill that widens at the end into a round spoon (seen from above); a bare
-- pale-green head with red eyes; pink plumage with a deep-pink shoulder patch and a pale tail end; a straight,
-- forward-sloping neck (no S-curve, unlike the heron and flamingo).
-- Joints and ends: medium stick legs, thigh leaning with the joint pointing BACK (the ankle), joint knob, shank
-- angled forward, slim toes; wings narrowing to the tip; short tapering tail.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {} }

local ARM_T, ARM_K = 0.3, 0.8
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end
local BODY_W, BODY_KX = 1.9, 0.85
local function sideSink(v) return 0.07 + (1 - BODY_KX) * BODY_W / 2 * (v + 1) / 2 end

-- long flat bill, very slightly narrowing, then the spoon: wide flat piece narrowing at its back end to meet the bill,
-- and a rounded front cap
table.insert(add.Head, { "box", { 0.34, 0.2, 1.8 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.8, 0.8, axis = "-z" } })
table.insert(add.Head, { "box", { 0.95, 0.18, 0.8 }, { 0, -0.01, -0.9 - 0.36 }, "bill", rel = "bill", mat = "smooth", name = "spoon",
	taper = { 0.3, 1, axis = "z" } })
table.insert(add.Head, { "box", { 0.62, 0.16, 0.2 }, { 0, 0, -0.45 }, "bill", rel = "spoon", mat = "smooth" })
-- dark line along the bill middle
table.insert(add.Head, { "box", { 0.1, 0.06, 1.3 }, { 0, 0.1, 0.1 }, "tip", rel = "bill", mat = "smooth" })

-- eyes: red iris with a black pupil on the bare green head; pink feathered back of the head
table.insert(add.Head, { "box", { 0.24, 0.24, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.15 }, sink = 0.04, color = "red", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.4, 0.75, 0.14 }, on = "skull", face = "right", uv = { -0.7, -0.1 }, sink = 0.07, color = "pale", mirror = true })

-- deep pink shoulder patch on the body sides and on the wing tops, pale wing end
table.insert(add.Body, { "box", { 0.14, 0.9, 0.8 }, on = "body", face = "right", uv = { 0.15, 0.5 }, sink = 0.07, color = "deep", mirror = true })
table.insert(add.Arm, { "box", { 1.0, 0.8, 0.14 }, on = "arm", face = "right", uv = { 0, 0.45 }, sink = armSink(0.45), color = "deep" })
table.insert(add.Arm, { "box", { 0.9, 0.55, 0.14 }, on = "arm", face = "right", uv = { 0, -0.7 }, sink = armSink(-0.7), color = "pale" })

-- joint knob, slim toes (three forward, one back)
table.insert(add.Shin, { "box", { 0.36, 0.32, 0.26 }, on = "shin", face = "back", uv = { 0, 0.9 }, sink = 0.17, color = "legs" })
for _, c in { { -0.6, 0.36 }, { 0, 0.42 }, { 0.6, 0.36 } } do
	table.insert(add.Shin, { "box", { 0.12, 0.1, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "legs", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.11, 0.1, 0.24 }, on = "foot", face = "back", uv = { 0, -0.2 }, sink = 0.06, color = "legs", mat = "smooth",
	taper = { 0.45, { 1, 0.5 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Spoonbill",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "E8869E", deep = "B83E5E", pale = "F6C8D4", head = "8EA67A", bill = "6E6E64", tip = "3A3A34", red = "C82A24",
		black = "121214", legs = "A82A2A" },
	body = { w = BODY_W, h = 3.0, d = 1.8, lean = 66, hipAt = 0.3, taper = { BODY_KX, { 1, 0.8 } } },
	leg = { len = 3.1, thick = 0.34, depth = 0.36, x = 0.52, knee = true, kneeAt = 0.5, shin = 0.85, footLen = 1.0, footH = 0.2, color = "legs",
		shape = { lean = 9, shinLean = 7, taper = 0.85, flare = 1.15, shinTaper = 0.85, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 2.1, w = 0.7, d = 0.72, angle = 32, rise = 0.3, taper = 0.75 },
	head = { w = 0.9, h = 0.85, len = 1.1, pitch = 22, fwd = 0.25, up = 0.05, color = "head" },
	arm = { len = 2.4, thick = ARM_T, depth = 1.3, at = 0.75, angle = -66, color = "base", taper = ARM_K },
	tail = { len = 0.9, w = 1.0, t = 0.3, angle = 112, rise = 0.4, color = "pale", taper = 0.7 },
	add = add,
}
