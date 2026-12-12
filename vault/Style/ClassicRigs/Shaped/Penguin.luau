-- Penguin (shaped pilot, 2026-11-27): Animals/Penguin.luau with the shaping pass. Biped template.
-- Species notes: upright teardrop body, narrower at the shoulders, flat white belly; very short legs hidden in the
-- body, only the orange shank and big webbed feet show (wedge feet, small claws); no visible neck, the head sits
-- on the body; pointed beak; flippers narrowing to a point at the tip; short pointed tail stub.
local add = { Body = {}, Head = {}, Shin = {} }

table.insert(add.Body, { "box", { 2.0, 2.9, 0.14 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "belly" })
table.insert(add.Head, { "box", { 1.9, 1.2, 0.12 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "belly", name = "face" })
table.insert(add.Head, { "box", { 0.36, 0.42, 0.08 }, on = "face", face = "front", uv = { 0.5, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { 0.35, 0.4 }, color = "white", mat = "smooth", mirror = true })

-- small dark claws on the webbed feet
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.14, 0.12, 0.22 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.12, color = "black", mat = "smooth",
		taper = { 0.4, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Penguin",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "23293A", belly = "F5F7FA", orange = "F59A2E", black = "0E1016", white = "FFFFFF" },
	-- head end narrower, belly kept flat (front factor 1) and the back sloping in
	body = { w = 2.6, h = 3.4, d = 2.4, lean = 0, hipAt = 0.1, taper = { 0.86, { 1, 0.8 } } },
	leg = { len = 0.8, thick = 0.75, depth = 0.8, x = 0.75, knee = true, kneeAt = 0.85, footLen = 1.35, -- knee high: BipedWalk's 45 deg swing-knee key dips long toes under a low knee footH = 0.36, color = "orange",
		shape = { lean = 0, shinLean = 0, taper = 0.8, flare = 1.2, shinTaper = 0.85, shinFit = true, footTaper = { 0.85, { 1, 0.45 } } } },
	neck = { len = 0.9, w = 2.0, d = 1.9, angle = 0, taper = 0.95 },
	head = { w = 2.5, h = 1.9, len = 2.3, up = 0.3, fwd = 0,
		muzzle = { w = 0.8, h = 0.5, len = 1.0, color = "orange", v = -0.15, taper = { 0.4, { 0.55, 0.45 } } } },
	-- flippers: sunk deeper because the body side slants in toward the shoulders
	arm = { len = 2.3, thick = 0.35, depth = 1.3, at = 0.86, angle = 0, sink = 0.3, taper = 0.55 },
	tail = { len = 0.8, w = 1.2, t = 0.35, angle = 60, taper = 0.45 },
	add = add,
}
