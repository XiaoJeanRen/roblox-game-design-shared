-- Eagle (shaped pilot, 2026-11-27): Animals/Eagle.luau with the shaping pass. Biped template.
-- Species notes: big upright body leaning slightly forward; brown feathered "trouser" thighs wide at the top, bare
-- yellow shanks fitted to them and thinning to the ankle (bird joint: knee back, shank forward); strong yellow
-- feet with big curved black talons (three forward, one back); white head with a stern brow ledge; big yellow
-- beak narrowing forward with a hook bending down at the tip; broad folded wings narrowing to the tip with dark
-- feather bars; white tail fanning out wider at the tip.
local add = { Head = {}, Shin = {}, Tail = {}, Arm = {} }

-- beak (owner round 2026-11-27: the turned hook read as a loose block): flat-bottomed upper beak whose top slopes
-- down to the tip, a hook hanging straight down from its front edge (no rot), a short lower mandible set back
table.insert(add.Head, { "box", { 0.8, 0.55, 1.0 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "yellow", mat = "smooth", name = "beak",
	taper = { 0.75, { 1, 0.6 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.5, 0.55, 0.36 }, on = "beak", face = "front", uv = { 0, -0.75 }, sink = 0.14, color = "yellow", mat = "smooth", name = "hook",
	taper = { 0.5, 0.45, axis = "-y" } })
table.insert(add.Head, { "box", { 0.56, 0.12, 0.42 }, on = "beak", face = "bottom", uv = { 0, -0.45 }, sink = 0.02, color = "yellow", mat = "smooth" })
table.insert(add.Head, { "box", { 0.12, 0.1, 0.06 }, on = "beak", face = "right", uv = { 0.15, 0.3 }, sink = 0.03, color = "dark", mat = "smooth", mirror = true })
-- brow ledge and eyes
table.insert(add.Head, { "box", { 1.86, 0.3, 0.3 }, on = "skull", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "brow", name = "brow" })
table.insert(add.Head, { "box", { 0.42, 0.38, 0.1 }, on = "skull", face = "right", uv = { 0.55, 0.2 }, sink = 0.04, color = "iris", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.08 }, on = "eye", face = "right", uv = { 0.2, 0 }, color = "black", mat = "smooth", mirror = true })

-- dark feather bars near the lower end of each folded wing (the wing side slopes in toward the tip: more sink)
table.insert(add.Arm, { "box", { 2.0, 0.4, 0.18 }, on = "arm", face = "right", uv = { 0, -0.55 }, sink = 0.13, color = "dark" })
table.insert(add.Arm, { "box", { 1.9, 0.35, 0.16 }, on = "arm", face = "right", uv = { 0, -0.15 }, sink = 0.1, color = "dark" })

-- big curved talons: three forward (middle longest), one back; held high on the toe end so the walk keeps them up
for _, c in { { -0.6, 0.38 }, { 0, 0.46 }, { 0.6, 0.38 } } do
	table.insert(add.Shin, { "box", { 0.17, 0.2, c[2] }, on = "foot", face = "front", uv = { c[1], 0.15 }, sink = 0.08, color = "dark", mat = "smooth",
		taper = { 0.4, { 1, 0.25 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.17, 0.2, 0.36 }, on = "foot", face = "back", uv = { 0, 0.2 }, sink = 0.08, color = "dark", mat = "smooth",
	taper = { 0.4, { 1, 0.25 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Eagle",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "4A2E1A", wing = "3A2314", white = "F4F1EA", brow = "CFC6B4", yellow = "F2B81E", iris = "F5E27A", black = "14161C", dark = "1E1712" },
	body = { w = 2.6, h = 3.6, d = 2.4, lean = 24, hipAt = 0.18, taper = { 0.9, { 1, 0.85 } } },
	leg = { len = 2.5, thick = 0.75, depth = 0.8, x = 0.7, knee = true, kneeAt = 0.5, shin = 0.6, shinColor = "yellow", foot = "yellow", footLen = 1.3, footH = 0.34,
		shape = { lean = 10, shinLean = 7, taper = 0.65, flare = 1.4, shinTaper = 0.75, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.8, w = 1.7, d = 1.7, angle = 0, color = "white", taper = 0.92 },
	head = { w = 2.0, h = 1.6, len = 2.1, up = 0.2, fwd = 0.15, color = "white" },
	arm = { len = 2.9, thick = 0.42, depth = 2.6, at = 0.88, angle = -16, sink = 0.14, color = "wing", taper = 0.7 },
	tail = { len = 2.0, w = 1.4, t = 0.4, angle = 32, color = "white", taper = 1.35 },
	add = add,
}
