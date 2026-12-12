-- Chicken (shaped pilot, 2026-11-27): Animals/Chicken.luau with the shaping pass. Biped template.
-- Species notes: bird leg - feathered drumstick (white, wide at the top) angled with the knee back, thin bare
-- orange shank angled forward to the foot (stick leg, no shinFit); three forward toes with claws; level round
-- body; neck thinner toward the head; pointed beak; comb on top and wattle below; folded wings narrowing to the
-- tip; tail feathers fanning up and back, wider at the tip.
local add = { Head = {}, Tail = {}, Shin = {} }

-- comb (tapered lobes), wattle, eyes
table.insert(add.Head, { "box", { 0.3, 0.9, 0.55 }, on = "skull", face = "top", uv = { 0, 0.15 }, sink = 0.1, color = "red", taper = { 0.8, 0.6, axis = "y" } })
table.insert(add.Head, { "box", { 0.3, 0.5, 0.35 }, on = "skull", face = "top", uv = { 0, -0.55 }, sink = 0.1, color = "red", taper = { 0.8, 0.6, axis = "y" } })
table.insert(add.Head, { "box", { 0.4, 0.5, 0.3 }, on = "skull", face = "front", uv = { 0, -0.75 }, sink = 0.1, color = "red", taper = { 0.75, 0.8, axis = "-y" } })
table.insert(add.Head, { "box", { 0.32, 0.32, 0.08 }, on = "skull", face = "right", uv = { 0.35, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })

-- tail feather plate
table.insert(add.Tail, { "box", { 0.9, 1.0, 0.36 }, on = "tail", face = "back", uv = { 0, 0.3 }, sink = 0.22, color = "wing" })

-- three forward toes ending in claws
for _, c in { { -0.65, 0.3 }, { 0, 0.38 }, { 0.65, 0.3 } } do
	table.insert(add.Shin, { "box", { 0.13, 0.12, c[2] }, on = "foot", face = "front", uv = { c[1], -0.4 }, sink = 0.06, color = "leg", mat = "smooth",
		taper = { 0.4, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Chicken",
	scale = 0.6,
	bevel = 0.12,
	palette = { base = "F7F3EA", wing = "E3DBC8", leg = "F2A03D", red = "D9342B", black = "14161C", white = "FFFFFF" },
	body = { w = 2.2, h = 3.0, d = 2.4, lean = 78, hipAt = 0.45 },
	leg = { len = 2.65, thick = 0.55, depth = 0.6, x = 0.6, knee = true, kneeAt = 0.55, shin = 0.6, footLen = 1.1, footH = 0.24,
		color = "base", shinColor = "leg", foot = "leg",
		shape = { lean = 14, shinLean = 10, taper = 0.55, flare = 1.8, shinTaper = 0.85, footTaper = { 0.8, { 1, 0.55 } } } },
	neck = { len = 1.9, w = 1.4, d = 1.4, angle = 8, rise = 0.35, taper = 0.8, angles = { 18, -4 } },
	head = { w = 1.5, h = 1.5, len = 1.5, fwd = 0.15,
		muzzle = { w = 0.6, h = 0.45, len = 0.75, color = "leg", taper = { 0.45, { 0.6, 0.45 } } } },
	arm = { len = 2.0, thick = 0.3, depth = 1.5, at = 0.62, angle = -78, color = "wing", taper = 0.65 },
	tail = { len = 1.7, w = 1.3, t = 0.4, angle = 150, rise = 0.5, taper = 1.3 },
	add = add,
}
