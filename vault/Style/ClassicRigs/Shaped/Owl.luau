-- Owl (shaped pilot, 2026-11-27): Animals/Owl.luau with the shaping pass. Biped template.
-- Species notes: upright barrel body, widest low down, flat front; no visible neck, the big head sits on the
-- body; short feathered legs (thigh hidden, shin fitted, no step at the knee) on wide feet with long dark curved
-- talons; flat pale face disc, huge eyes, small hooked beak pointing down; ear tufts tapering to points and
-- leaning out; wings folded at the sides, narrowing to the tip; short tail fanning down.
local add = { Body = {}, Head = {}, Shin = {} }

-- belly panel with small chevron flecks (the body's front stays flat: one-sided taper)
table.insert(add.Body, { "box", { 2.1, 2.3, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly", name = "belly" })
for _, row in { { 0.45, { -0.45, 0, 0.45 } }, { 0.05, { -0.22, 0.22 } }, { -0.35, { -0.45, 0, 0.45 } } } do
	for _, u in row[2] do
		table.insert(add.Body, { "box", { 0.32, 0.12, 0.06 }, on = "belly", face = "front", uv = { u, row[1] }, sink = 0.02, color = "dark" })
	end
end

-- face disc, eyes, beak
table.insert(add.Head, { "box", { 2.9, 2.1, 0.12 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "face", name = "face" })
table.insert(add.Head, { "box", { 1.0, 1.0, 0.08 }, on = "face", face = "front", uv = { 0.5, 0.22 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.5, 0.06 }, on = "eye", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.13, 0.09 }, on = "pupil", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
-- beak: narrows to the front with a flat underside, and a hook pointing down at its tip
table.insert(add.Head, { "box", { 0.4, 0.5, 0.42 }, on = "face", face = "front", uv = { 0, -0.3 }, sink = 0.04, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.55, { 1, 0.55 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.26 }, on = "beak", face = "bottom", uv = { 0, 0.45 }, sink = 0.06, color = "beak", mat = "smooth",
	taper = { 0.4, 0.4, axis = "-y" } })
-- brow line between the eyes, ear tufts tapering to points and leaning out
table.insert(add.Head, { "box", { 0.9, 0.2, 0.1 }, on = "face", face = "front", uv = { 0, 0.72 }, sink = 0.03, color = "dark" })
table.insert(add.Head, { "box", { 0.6, 0.45, 0.95 }, on = "skull", face = "top", uv = { 0.66, -0.25 }, sink = 0.12, rot = { 0, 0, -14 }, color = "dark", mirror = true,
	taper = { 0.25, 0.5, axis = "y" } })

-- talons: long dark curved points, the middle one longest
for _, c in { { -0.6, 0.38 }, { 0, 0.46 }, { 0.6, 0.38 } } do
	table.insert(add.Shin, { "box", { 0.16, 0.24, c[2] }, on = "foot", face = "front", uv = { c[1], -0.2 }, sink = 0.08, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.25 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Owl",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "7A4E2C", dark = "4E301C", face = "E6CFA6", belly = "D4B68C", eye = "F5C531", black = "14161C", white = "FFFFFF", beak = "2E2A26", feet = "D8B24E", claw = "1E1E24" },
	body = { w = 2.8, h = 3.0, d = 2.6, lean = 0, hipAt = 0.1, taper = { 0.88, { 1, 0.85 } } },
	leg = { len = 0.75, thick = 0.62, depth = 0.7, x = 0.7, knee = true, kneeAt = 0.5, footLen = 1.5, footH = 0.34, color = "feet",
		shape = { lean = 6, shinLean = 4, taper = 0.85, flare = 1.25, shinTaper = 0.85, shinFit = true, footTaper = { 0.85, { 1, 0.55 } } } },
	neck = { len = 0.6, w = 2.3, d = 2.1, angle = 0 },
	head = { w = 3.45, h = 2.5, len = 2.5, up = 0.3, fwd = 0 },
	arm = { len = 2.6, thick = 0.35, depth = 2.0, at = 0.9, angle = 0, sink = 0.22, color = "dark", taper = 0.6 },
	tail = { len = 1.0, w = 1.6, t = 0.35, angle = 35, color = "dark", taper = 0.75 },
	add = add,
}
