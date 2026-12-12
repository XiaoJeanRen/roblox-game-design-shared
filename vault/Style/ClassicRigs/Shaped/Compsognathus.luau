-- Compsognathus (shaped, 2026-11-28 rollout): Animals/Compsognathus.luau with the shaping pass. Biped template.
-- Joints and ends: tiny slender body held level, narrower at the chest; thin bird-like legs (thigh plate with the
-- knee back, fitted shank angled forward, small wedge foot with three toe claws); long thin S-neck; small head with a
-- short snout narrowing to the nose; small arms bent at the elbow with two fingers; very long thin tail thinning to a
-- point. Kept under 5 studs long.
-- Reads as itself: chicken-sized, BIG eyes on a small head, the long thin neck and the whip tail longer than the body.
local add = { Body = {}, Neck = {}, Head = {}, Arm = {}, Shin = {}, Tail = {}, Tail2 = {} }

-- pale belly
table.insert(add.Body, { "box", { 0.7, 1.6, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- darker stripes across the back; the back slopes in toward the chest (d = 1.1, back 0.7)
for _, v in { -0.6, -0.1, 0.4 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 0.75 - 0.1 * k, 0.28, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07 + 0.165 * k, color = "stripe" })
end
for _, v in { -0.5, 0.2 } do
	table.insert(add.Tail, { "box", { 0.45, 0.3, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07 + 0.1 * (1 - v) / 2, color = "stripe" })
end
table.insert(add.Tail2, { "box", { 0.26, 0.36, 0.14 }, on = "tail2", face = "back", uv = { 0, 0.3 }, sink = 0.07 + 0.15 * 0.35, color = "stripe" })
-- dark tail tip
table.insert(add.Tail2, { "box", { 0.16, 0.16, 0.5 }, on = "tail2", face = "bottom", uv = { 0, 0 }, sink = 0.4, color = "stripe",
	taper = { 0.5, 0.5, axis = "-y" } })

-- big eyes: pale ring, dark pupil, glint
table.insert(add.Head, { "box", { 0.5, 0.48, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.1 }, on = "eye", face = "right", uv = { 0.15, -0.05 }, sink = 0.04, color = "black", mat = "smooth", name = "pupil", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.09 }, on = "pupil", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
-- nostrils, a few small teeth
table.insert(add.Head, { "box", { 0.08, 0.08, 0.08 }, on = "muzzle", face = "front", uv = { 0.45, 0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
for _, v in { 0.6, 0.0 } do
	table.insert(add.Head, { "box", { 0.07, 0.08, 0.12 }, on = "muzzle", face = "bottom", uv = { 0.6, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "-y" } })
end

-- two little claws on each hand
for _, u in { -0.45, 0.45 } do
	table.insert(add.Arm, { "box", { 0.07, 0.08, 0.18 }, on = "hand", face = "bottom", uv = { u, 0.2 }, sink = 0.03, color = "claw", mat = "smooth",
		taper = { 0.4, 0.3, axis = "-y" } })
end
-- three toe claws, held at mid height of the toe end
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Shin, { "box", { 0.1, 0.1, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Compsognathus",
	scale = 0.5,
	bevel = 0.12,
	palette = { base = "2C5016", stripe = "12260A", belly = "B4C488", eye = "E8D860", black = "121214", white = "FBFBF4",
		claw = "2A2418" },
	body = { w = 1.0, h = 2.2, d = 1.1, lean = 82, hipAt = 0.35, taper = { 0.75, { 1, 0.7 } } },
	leg = { len = 2.2, thick = 0.4, depth = 0.5, out = 0.1, knee = true, kneeAt = 0.55, shin = 0.7, footLen = 0.85, footH = 0.28,
		shape = { lean = 18, shinLean = 14, taper = 0.5, flare = 1.6, shinTaper = 0.65, shinFit = true, footTaper = { 0.75, { 1, 0.45 } } } },
	neck = { len = 2.3, w = 0.48, d = 0.52, angle = 38, rise = 0.3, taper = 0.78, angles = { 42, 18, 2 } },
	head = { w = 0.76, h = 0.7, len = 0.9, pitch = 5, up = 0.2, fwd = 0.25,
		muzzle = { w = 0.56, h = 0.4, len = 0.8, v = -0.1, sink = 0.2, taper = { 0.7, { 1, 0.6 } } } },
	arm = { len = 0.45, thick = 0.18, depth = 0.2, at = 0.85, angle = 30, taper = 0.85, elbow = { len = 0.4, angle = 75, thick = 0.9, taper = 0.85 },
		hand = { size = 0.2 } },
	tail = { len = 2.4, w = 0.7, t = 0.7, angle = 84, rise = 0.25, taper = 0.72, seg2 = { len = 3.0, w = 0.48, t = 0.48, angle = 90, taper = 0.3 } },
	add = add,
}
