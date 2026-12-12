-- Gallimimus (shaped, 2026-11-28 rollout): Animals/Gallimimus.luau with the shaping pass. Biped template.
-- Joints and ends: compact lean body narrower at the chest; very long ostrich legs (tapered thigh plate with the knee
-- back, long fitted shank angled forward and thinning to the ankle, slim wedge foot with three small claws); long
-- upright neck as a chain thinning toward the head; small head ending in a toothless smooth beak narrowing to the tip;
-- long thin arms bent at the elbow with two long straight claws; long level tail thinning to a point.
-- Reads as itself: ostrich-like (the longest legs and the most upright neck in the batch), tiny beaked head with a big
-- eye, no teeth, tan with dark stripes.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly, dark stripes across the back and down the sides (sinks follow the taper toward the chest)
table.insert(add.Body, { "box", { 0.85, 2.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
for _, v in { -0.55, -0.2, 0.15, 0.5 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 0.95 - 0.15 * k, 0.24, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07 + 0.24 * k, color = "stripe" })
	table.insert(add.Body, { "box", { 0.6, 0.24, 0.14 }, on = "body", face = "right", uv = { -0.45, v }, sink = 0.07 + 0.15 * k, color = "stripe", mirror = true })
end
-- neck stripes on the first chain piece
for _, v in { -0.3, 0.3 } do
	table.insert(add.Neck, { "box", { 0.4, 0.2, 0.14 }, on = "neck", face = "back", uv = { 0, v }, sink = 0.08 + 0.03 * (v + 1), color = "stripe" })
end
for _, v in { -0.6, -0.1, 0.4 } do
	table.insert(add.Tail, { "box", { 0.6, 0.22, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07 + 0.126 * (1 - v) / 2, color = "stripe" })
end
for _, v in { -0.2, 0.45 } do
	table.insert(add.Tail2, { "box", { 0.36, 0.2, 0.14 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.07 + 0.2 * (1 - v) / 2, color = "stripe" })
end

-- small head: smooth toothless beak narrowing to the tip (flat underside), big eyes, nostril, mouth line
table.insert(add.Head, { "box", { 0.52, 0.36, 0.75 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.5, { 1, 0.5 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.34, 0.34, 0.08 }, on = "skull", face = "right", uv = { 0.05, 0.25 }, color = "white", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.3, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.07, 0.08 }, on = "skull", face = "right", uv = { 0.6, -0.45 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- three small claws on each foot, two long straight claws on each hand
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Shin, { "box", { 0.13, 0.13, 0.26 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end
for _, u in { -0.5, 0.5 } do
	table.insert(add.Arm, { "box", { 0.08, 0.1, 0.4 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.04, color = "claw", mat = "smooth",
		taper = { 0.4, 0.3, axis = "-y" } })
end

return {
	archetype = "Biped",
	name = "Gallimimus",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "C09660", stripe = "6A4424", belly = "ECDCB6", beak = "6A5C4A", white = "F6F2E4", black = "14161C", claw = "2A261E" },
	body = { w = 1.4, h = 3.0, d = 1.6, lean = 76, hipAt = 0.38, taper = { 0.78, { 1, 0.7 } } },
	leg = { len = 3.7, thick = 0.62, depth = 0.8, out = 0.15, knee = true, kneeAt = 0.52, shin = 0.68, footLen = 1.25, footH = 0.36,
		shape = { lean = 15, shinLean = 11, taper = 0.5, flare = 1.6, shinTaper = 0.6, shinFit = true, footTaper = { 0.75, { 1, 0.5 } } } },
	neck = { len = 2.8, w = 0.6, d = 0.7, angle = 18, rise = 0.3, taper = 0.75, angles = { 28, 10, -4 } },
	head = { w = 0.76, h = 0.7, len = 1.0, pitch = 0, fwd = 0.3, up = 0.1 },
	arm = { len = 1.0, thick = 0.3, at = 0.86, angle = 25, sink = 0.25, taper = 0.85, elbow = { len = 0.95, angle = 55, thick = 0.9, taper = 0.85 },
		hand = { size = 0.32 } },
	tail = { len = 3.0, w = 0.9, t = 0.9, angle = 90, rise = 0.2, taper = 0.72, seg2 = { len = 2.8, w = 0.62, t = 0.62, angle = 91, taper = 0.3 } },
	add = add,
}
