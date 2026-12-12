-- Parrot (shaped pilot, 2026-11-27): Animals/Parrot.luau with the shaping pass. Biped template.
-- Species notes (scarlet macaw): upright body narrowing to the chest; big head with white bare face patches; big
-- smooth ivory upper beak that CURVES DOWN in two steps to a hooked point, black lower beak under it; short dark
-- legs (fitted shins, small knee bend) with zygodactyl feet: two toes forward, two back, each a pointed claw;
-- blue folded wings narrowing to the tip with a yellow band; very long tail thinning to a point, red then blue.
local add = { Head = {}, Arm = {}, Shin = {} }

-- beak: ivory base, outer half bent down, hook pointing down at its tip; black lower beak under it
table.insert(add.Head, { "box", { 1.05, 1.05, 0.6 }, on = "skull", face = "front", uv = { 0, -0.12 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.85, { 1, 0.85 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.86, 0.82, 0.58 }, on = "beak", face = "front", uv = { 0, 0.1 }, sink = 0.18, rot = { -35, 0, 0 }, color = "beak", mat = "smooth", name = "beak2",
	taper = { 0.75, 0.7, axis = "-z" } })
table.insert(add.Head, { "box", { 0.5, 0.4, 0.5 }, on = "beak2", face = "bottom", uv = { 0, 0.45 }, sink = 0.12, color = "beak", mat = "smooth",
	taper = { 0.4, 0.4, axis = "-y" } })
table.insert(add.Head, { "box", { 0.72, 0.42, 0.42 }, on = "skull", face = "front", uv = { 0, -0.74 }, sink = 0.1, color = "black", mat = "smooth",
	taper = { 0.75, { 1, 0.6 }, axis = "-z" } })
-- white face patches with eyes
table.insert(add.Head, { "box", { 1.1, 1.0, 0.12 }, on = "skull", face = "right", uv = { 0.35, -0.05 }, sink = 0.06, color = "white", mat = "smooth", name = "cheek", mirror = true })
table.insert(add.Head, { "box", { 0.4, 0.4, 0.09 }, on = "cheek", face = "right", uv = { 0.05, 0.3 }, color = "iris", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", mirror = true })

-- yellow band across each wing near its wide upper end (the side slopes in a little: sink tuned)
table.insert(add.Arm, { "box", { 1.3, 0.8, 0.16 }, on = "arm", face = "right", uv = { 0, 0.45 }, sink = 0.09, color = "yellow" })

-- zygodactyl feet: two toes forward, two back, each a pointed dark claw held off the ground
for _, u in { -0.55, 0.55 } do
	table.insert(add.Shin, { "box", { 0.15, 0.15, 0.3 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.15, 0.15, 0.3 }, on = "foot", face = "back", uv = { u, 0.1 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "z" } })
end

return {
	archetype = "Biped",
	name = "Parrot",
	scale = 0.6,
	bevel = 0.12,
	palette = { base = "D62828", blue = "1E5BD6", yellow = "F7C823", beak = "D6C6A2", white = "FAF7F0", iris = "F2E28A", black = "14161C", feet = "4A4038" },
	body = { w = 2.2, h = 2.8, d = 2.0, lean = 18, hipAt = 0.1, taper = { 0.88, { 1, 0.85 } } },
	leg = { len = 1.5, thick = 0.46, depth = 0.5, x = 0.6, knee = true, kneeAt = 0.5, footLen = 0.9, footH = 0.28, color = "feet",
		shape = { lean = 8, shinLean = 6, taper = 0.75, flare = 1.3, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.6, w = 1.8, d = 1.7, angle = 0 },
	head = { w = 2.0, h = 1.9, len = 1.9, up = 0.25, fwd = 0.05 },
	arm = { len = 2.6, thick = 0.35, depth = 1.6, at = 0.88, angle = -15, color = "blue", taper = 0.7 },
	tail = { len = 2.0, w = 1.1, t = 0.42, angle = 74, color = "base", taper = 0.75, seg2 = { len = 3.0, w = 0.8, t = 0.32, angle = 80, color = "blue", taper = 0.3 } },
	add = add,
}
