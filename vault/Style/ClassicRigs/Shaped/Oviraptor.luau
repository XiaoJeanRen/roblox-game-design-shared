-- Oviraptor (shaped, 2026-11-28 rollout): Animals/Oviraptor.luau with the shaping pass. Biped template.
-- Joints and ends: sandy level-backed body narrower at the chest; long bird legs (thigh plate with the knee back,
-- fitted shank angled forward, wedge foot with three small claws); S-neck; short tall head; feathered arms held back
-- like small wings, tapering, with pointed dark feather tips hanging below; tail ending in a spread feather fan.
-- Reads as itself: the tall rounded rust crest, the short deep toothless parrot beak with a hooked tip, the blue-grey
-- feather wings and back cape, the tail fan.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- blue-grey feather cape along the back (the back slopes in toward the chest: sink follows), darker cape edge
table.insert(add.Body, { "box", { 1.0, 2.2, 0.14 }, on = "body", face = "back", uv = { 0, 0.15 }, sink = 0.07 + 0.225 * 0.575, color = "feather" })
table.insert(add.Body, { "box", { 0.9, 0.3, 0.14 }, on = "body", face = "back", uv = { 0, -0.55 }, sink = 0.07 + 0.225 * 0.225, color = "dark" })
-- feather ruff where the neck leaves the body
table.insert(add.Neck, { "box", { 0.85, 0.6, 0.9 }, { 0, -0.55, 0 }, "feather", rel = "neck", taper = { 0.8, 0.8 } })

-- tall rounded crest: a plate narrowing to its top, bevelled, on the front half of the skull
table.insert(add.Head, { "box", { 0.3, 1.1, 0.95 }, on = "skull", face = "top", uv = { 0, 0.3 }, sink = 0.1, color = "crest", name = "crest",
	taper = { 0.8, 0.45, axis = "y" }, bevel = 0.08 })

-- short deep parrot beak: smooth, the top sloping down to the tip, flat underside; hooked tip hanging from its front edge
table.insert(add.Head, { "box", { 0.7, 0.62, 0.5 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.6, { 1, 0.35 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.32, 0.18, 0.22 }, on = "beak", face = "bottom", uv = { 0, 0.75 }, sink = 0.04, color = "beak", mat = "smooth",
	taper = { 0.5, { 1, 0.2 }, axis = "-y" } })

-- eyes: orange iris, black pupil
table.insert(add.Head, { "box", { 0.34, 0.34, 0.12 }, on = "skull", face = "right", uv = { 0.25, 0.15 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.2, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- pointed dark feather tips hanging under each wing-arm
for _, v in { -0.55, 0, 0.55 } do
	table.insert(add.Arm, { "box", { 0.2, 0.28, 0.5 }, on = "arm", face = "bottom", uv = { 0, v }, sink = 0.08, color = "dark",
		taper = { 0.6, 0.3, axis = "-y" } })
end

-- feather fan at the tail tip: blades spread about the tail's side axis, roots inside the tip
for i, a in { -50, -25, 0, 25, 50 } do
	local r = math.rad(a)
	table.insert(add.Tail2, { "box", { i % 2 == 0 and 0.2 or 0.12, 1.5, 0.32 }, { 0, -0.6 - math.cos(r) * 0.72, -math.sin(r) * 0.72 },
		i % 2 == 0 and "dark" or "feather", rot = { a, 0, 0 }, rel = "tail2" })
end

-- three small toe claws
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Shin, { "box", { 0.13, 0.13, 0.24 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Oviraptor",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "C4965A", feather = "56606C", dark = "2C323C", crest = "B8602E", beak = "3A3632", eye = "F29A1E",
		black = "121214", claw = "2A2420" },
	body = { w = 1.5, h = 3.0, d = 1.5, lean = 76, hipAt = 0.36, taper = { 0.8, { 1, 0.7 } } },
	leg = { len = 2.8, thick = 0.62, depth = 0.8, out = 0.15, knee = true, kneeAt = 0.52, shin = 0.7, footLen = 1.2, footH = 0.36,
		shape = { lean = 16, shinLean = 12, taper = 0.5, flare = 1.6, shinTaper = 0.65, shinFit = true, footTaper = { 0.75, { 1, 0.5 } } } },
	neck = { len = 1.8, w = 0.7, d = 0.75, angle = 22, rise = 0.3, taper = 0.8, angles = { 35, 5 } },
	head = { w = 1.1, h = 1.2, len = 1.0, pitch = 0, up = 0.2, fwd = 0.25 },
	arm = { len = 1.8, thick = 0.45, depth = 1.0, at = 0.85, angle = -35, sink = 0.25, color = "feather", taper = 0.75 },
	tail = { len = 2.4, w = 0.9, t = 0.9, angle = 85, rise = 0.2, taper = 0.72, seg2 = { len = 1.6, w = 0.62, t = 0.62, angle = 90, taper = 0.5 } },
	add = add,
}
