-- TerrorBird (shaped, 2026-11-28 rollout): Animals/TerrorBird.luau with the shaping pass. Biped template.
-- Reads as itself by: a huge, deep, pale axe beak (taller than the skull, flat underside, top sloping down) ending
-- in a big hook hanging straight down from its front edge; a big head on a thick tapering neck; tiny stub wings;
-- long powerful legs with big dark hooked claws; grey-brown feathers with a paler front.
-- Joints and ends: heavy thigh wide at the top, knee back, fitted shank angled forward and thinning, wedge feet with
-- three toes ending in hooked claws; darker lower jaw set back under the beak; small crest tuft at the nape.
local add = { Head = {}, Body = {}, Neck = {}, Arm = {}, Shin = {}, Tail = {} }

-- the axe beak (bottom half keeps its height, top half narrows to 0.6: top front edge at y = 0.42)
table.insert(add.Head, { "box", { 1.2, 1.4, 2.0 }, on = "skull", face = "front", uv = { 0, -0.12 }, sink = 0.12, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.65, { 1, 0.6 }, axis = "-z" } })
-- hook: hangs straight down from the beak's front top edge, narrowing to a point below the beak
table.insert(add.Head, { "box", { 0.74, 1.72, 0.44 }, { 0, -0.44, -0.82 }, "hook", rel = "beak", mat = "smooth", name = "hook",
	taper = { 0.45, 0.3, axis = "-y" } })
-- darker lower jaw set back under the beak (a notch between it and the hook), gape line, ridge
table.insert(add.Head, { "box", { 1.0, 0.36, 1.3 }, { 0, -0.84, 0.4 }, "beak2", rel = "beak", mat = "smooth", taper = { 0.75, { 0.6, 1 }, axis = "-z" } })
table.insert(add.Head, { "box", { 1.26, 0.08, 1.2 }, { 0, -0.5, 0.35 }, "dark", rel = "beak", mat = "smooth" })
table.insert(add.Head, { "box", { 0.3, 0.14, 1.7 }, { 0, 0.62, 0.15 }, "beak2", rel = "beak", mat = "smooth", rot = { -9, 0, 0 } })

-- fierce eyes high on the skull, with a dark brow
table.insert(add.Head, { "box", { 0.4, 0.4, 0.14 }, on = "skull", face = "right", uv = { 0.35, 0.25 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.16, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.65, 0.16, 0.2 }, on = "skull", face = "right", uv = { 0.3, 0.72 }, sink = 0.08, color = "dark", mirror = true })
-- crest tuft at the nape: two blades leaning back (skull h 1.7, len 1.5; +z = back)
for _, c in { { 50, 0.7, 0.35 }, { 70, 0.55, 0.6 } } do
	local a, h = math.rad(c[1]), c[2]
	table.insert(add.Head, { "box", { 0.6, h, 0.22 }, { 0, 0.75 + math.cos(a) * h / 2, c[3] + math.sin(a) * h / 2 }, "dark", rel = "skull",
		rot = { c[1], 0, 0 }, taper = { 0.6, 0.2, axis = "y" } })
end

-- paler front of the body and neck
table.insert(add.Body, { "box", { 1.3, 2.2, 0.14 }, on = "body", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "pale" })
table.insert(add.Neck, { "box", { 0.85, 1.0, 0.14 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.09, color = "pale" })

-- three toes ending in big hooked claws, held high on the toe end
for _, c in { { -0.6, 0.5, 0.42 }, { 0, 0.6, 0.5 }, { 0.6, 0.5, 0.42 } } do
	local nm = "toe" .. tostring(c[1])
	table.insert(add.Shin, { "box", { 0.22, 0.2, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "legs", name = nm,
		taper = { 0.8, { 1, 0.7 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.17, 0.2, c[3] }, on = nm, face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.25 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "TerrorBird",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "5A4C3C", dark = "33291F", pale = "8C7C64", beak = "B4A47A", hook = "8E7E56", beak2 = "7E6C48", eye = "E8C040",
		black = "121214", legs = "6E6250", claw = "1C1814" },
	body = { w = 2.1, h = 3.0, d = 2.0, lean = 58, hipAt = 0.25, taper = { 0.85, { 1, 0.85 } } },
	leg = { len = 3.6, thick = 0.72, depth = 0.8, x = 0.62, knee = true, kneeAt = 0.5, shin = 0.7, color = "base", shinColor = "legs", foot = "legs",
		footLen = 1.3, footH = 0.34,
		shape = { lean = 12, shinLean = 9, taper = 0.6, flare = 1.5, shinTaper = 0.72, shinFit = true, footTaper = { 0.8, { 1, 0.6 } } } },
	neck = { len = 1.7, w = 1.25, d = 1.25, angle = 15, rise = 0.15, taper = 0.82, angles = { 30, 5 } },
	head = { w = 1.6, h = 1.7, len = 1.5, fwd = 0.3, up = 0.2 },
	arm = { len = 0.9, thick = 0.26, depth = 0.65, at = 0.75, angle = -20, color = "dark", taper = 0.6 },
	tail = { len = 1.4, w = 1.3, t = 0.35, angle = 60, rise = 0.3, color = "dark", taper = 0.7 },
	add = add,
}
