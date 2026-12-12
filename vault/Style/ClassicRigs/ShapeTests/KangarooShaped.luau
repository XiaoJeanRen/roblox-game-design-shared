-- KangarooShaped (shape test, 2026-11-27): the library Kangaroo redone against Attachments/style-ref/classic-animal-ref-12
-- (reference game kangaroo). Original: Animals/Kangaroo.luau. Biped template. What the reference does at each joint:
-- huge tapered thigh plate with the knee forward and the ankle back, thin shin, long clawed foot; bent arm (upper
-- arm + forearm + claws); torso narrower at the shoulders with a sloped back; long snout that slopes down to the
-- nose; ears that taper to a dark point; tail in two pieces thinning to a dark tip on the ground.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {}, Tail2 = {}, Leg = {} }

-- eyes on the sides of the head, with a slanted dark brow
table.insert(add.Head, { "box", { 0.3, 0.34, 0.09 }, on = "skull", face = "right", uv = { 0.35, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.1, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.72 }, sink = 0.04, spin = -12, color = "dark", mat = "smooth", mirror = true })
-- dark nose
table.insert(add.Head, { "box", { 0.4, 0.26, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.2, color = "dark", mat = "smooth" })
-- tall ears tapering to a dark point
table.insert(add.Head, { "box", { 0.42, 1.5, 0.3 }, { 0.38, 1.1, 0.4 }, "base", rel = "skull", rot = { -8, 0, -8 }, taper = { 0.4, 0.6 }, name = "ear", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.3, 0.2 }, { 0, 0.72, 0 }, "dark", rel = "ear", mat = "smooth", mirror = true })

-- pale belly strip
table.insert(add.Body, { "box", { 0.95, 2.9, 0.14 }, on = "body", face = "front", uv = { 0, 0 }, sink = 0.07, color = "pale", name = "belly" })

-- claws: two on each long foot
for _, c in { { -0.42, 0.24, 0.6 }, { 0.42, 0.2, 0.45 } } do -- pointed claws, the inner one bigger
	table.insert(add.Shin, { "box", { c[2], 0.22, c[3] }, on = "foot", face = "front", uv = { c[1], -0.6 }, sink = 0.14, color = "dark", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

-- dark tail tip
table.insert(add.Tail2, { "box", { 0.3, 0.4, 0.3 }, { 0, -1.15, 0 }, "dark", rel = "tail2" })

return {
	archetype = "Biped",
	name = "KangarooShaped",
	scale = 0.95,
	bevel = 0.14,
	gait = "hop",
	palette = { base = "A5503C", pale = "E8D5C0", dark = "2A1A1A", black = "14100C", white = "FFFFFF" },
	body = { w = 2.0, h = 3.5, d = 2.0, lean = 22, hipAt = 0.2, taper = { 0.72, { 1, 0.6 } } },
	leg = { len = 2.6, thick = 1.0, depth = 1.5, out = 0.3, knee = true, kneeAt = 0.55, shin = 0.6, footLen = 2.7, footH = 0.62,
		shape = { lean = -35, shinLean = -30, taper = 0.42, flare = 1.9, shinTaper = 0.6, shinFit = true, footTaper = { 0.75, { 1, 0.4 } } } },
	neck = { len = 1.0, w = 1.1, d = 1.2, angle = 32, rise = 0.2, taper = 0.85 },
	head = { w = 1.2, h = 1.15, len = 1.3, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.9, h = 0.8, len = 1.4, v = -0.2, sink = 0.2, taper = { 0.7, { 1, 0.55 } } } },
	arm = { len = 1.2, thick = 0.45, depth = 0.55, at = 0.78, angle = 30, taper = 0.85,
		elbow = { len = 1.0, angle = 75 }, hand = { size = 0.36, color = "dark" } },
	tail = { len = 2.6, w = 1.1, t = 1.1, angle = 55, rise = 0.1, taper = 0.7,
		seg2 = { len = 2.5, w = 0.76, t = 0.76, angle = 80, taper = 0.45 } },
	add = add,
}
