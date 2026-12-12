-- BlueJay (shaped, 2026-11-28 rollout): Animals/BlueJay.luau with the shaping pass. Biped template.
-- Reads as itself by: a blue crest tapering to a point swept back and up off the crown; white face and throat
-- with a black necklace ring and black eye line; blue wings and long blue tail barred black with white tips.
-- Joints and ends: perching-bird leg (white feathered thigh, knee back; thin grey bare shank forward), three
-- pointed claws forward and one back; folded wings narrowing to the tip; tail fanning slightly wider at the tip;
-- black beak narrowing to a point with a flat-ish underside.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Arm = {}, Tail = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end -- the wing side slopes in toward the tip

-- white belly panel; black necklace across the upper chest and round the chest sides
table.insert(add.Body, { "box", { 1.6, 1.9, 0.14 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "white" })
table.insert(add.Body, { "box", { 1.7, 0.26, 0.2 }, on = "body", face = "front", uv = { 0, 0.62 }, sink = 0.07, color = "black" })
table.insert(add.Body, { "box", { 0.9, 0.26, 0.16 }, on = "body", face = "right", uv = { 0.42, 0.62 }, sink = 0.07, color = "black", mirror = true })

-- black necklace ring round the white neck (the neck thins upward: ring sits low)
table.insert(add.Neck, { "box", { 1.33, 0.22, 1.33 }, { 0, -0.05, 0 }, "black", rel = "neck" })

-- crest: one box swept back and up from the crown, tapering to a point at its back end
table.insert(add.Head, { "box", { 0.7, 0.6, 1.6 }, { 0, 0.72, 0.4 }, "base", rel = "skull", rot = { -28, 0, 0 }, name = "crest",
	taper = { 0.3, 0.3, axis = "z" } })
-- white face: cheeks and throat front
table.insert(add.Head, { "box", { 1.1, 0.7, 0.14 }, on = "skull", face = "right", uv = { 0.1, -0.4 }, sink = 0.07, color = "white", name = "cheek", mirror = true })
table.insert(add.Head, { "box", { 1.2, 0.6, 0.14 }, on = "skull", face = "front", uv = { 0, -0.45 }, sink = 0.07, color = "white" })
-- black eye line and eye with a white ring
table.insert(add.Head, { "box", { 0.6, 0.16, 0.16 }, on = "skull", face = "right", uv = { -0.3, 0.2 }, sink = 0.07, color = "black", mirror = true })
table.insert(add.Head, { "box", { 0.36, 0.36, 0.2 }, on = "skull", face = "right", uv = { 0.4, 0.2 }, sink = 0.04, color = "white", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
-- beak: one piece narrowing to a point, top sloping down more than the underside
table.insert(add.Head, { "box", { 0.44, 0.38, 0.8 }, on = "skull", face = "front", uv = { 0, 0.02 }, sink = 0.05, color = "black", mat = "smooth", name = "beak",
	taper = { 0.4, { 0.75, 0.3 }, axis = "-z" } })

-- wings: black bars, a white band near the tip
for _, v in { 0.05, 0.45 } do
	table.insert(add.Arm, { "box", { 1.1, 0.12, 0.14 }, on = "arm", face = "right", uv = { 0, v }, sink = armSink(v), color = "black" })
end
table.insert(add.Arm, { "box", { 1.0, 0.32, 0.14 }, on = "arm", face = "right", uv = { 0, -0.4 }, sink = armSink(-0.4), color = "white" })
table.insert(add.Arm, { "box", { 0.95, 0.12, 0.14 }, on = "arm", face = "right", uv = { 0, -0.72 }, sink = armSink(-0.72), color = "black" })

-- tail: black bars on both faces (the tail widens a little toward the tip), white tip band
for _, f in { "front", "back" } do
	for _, v in { -0.4, -0.05, 0.3 } do
		table.insert(add.Tail, { "box", { 0.9, 0.14, 0.14 }, on = "tail", face = f, uv = { 0, v }, sink = 0.05, color = "black" })
	end
end
table.insert(add.Tail, { "box", { 1.34, 0.34, 0.44 }, { 0, -1.12, 0 }, "white", rel = "tail" })

-- perching feet: three pointed claws forward, one back, held off the ground
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.13, 0.12, 0.28 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.13, 0.12, 0.26 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.06, color = "black", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "BlueJay",
	scale = 0.62,
	bevel = 0.12,
	palette = { base = "2A68D4", white = "F0F2F4", black = "121216", legs = "4A4A52" },
	body = { w = 2.0, h = 2.7, d = 1.9, lean = 35, hipAt = 0.2, taper = { 1, { 1, 0.85 } } },
	leg = { len = 2.0, thick = 0.5, depth = 0.5, x = 0.5, knee = true, kneeAt = 0.55, shin = 0.5, footLen = 0.9, footH = 0.22,
		color = "white", shinColor = "legs", foot = "legs",
		shape = { lean = 12, shinLean = 8, taper = 0.6, flare = 1.4, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 1.1, w = 1.25, d = 1.25, angle = 15, rise = 0.1, color = "white", taper = 0.88 },
	head = { w = 1.6, h = 1.4, len = 1.5, fwd = 0.2, up = 0.2 },
	arm = { len = 2.2, thick = ARM_T, depth = 1.4, at = 0.78, angle = -40, taper = ARM_K },
	tail = { len = 2.6, w = 1.1, t = 0.3, angle = 78, rise = 0.4, taper = 1.15 },
	add = add,
}
