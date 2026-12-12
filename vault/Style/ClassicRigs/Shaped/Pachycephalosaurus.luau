-- Pachycephalosaurus (shaped, 2026-11-28 rollout): Animals/Pachycephalosaurus.luau with the shaping pass. Biped template.
-- Joints and ends: leaning body narrower at the shoulders; thigh plate with the knee back, fitted shin angled forward
-- to a wedge foot with three small claws; short thick S-neck holding the head level; small arms bent at the elbow;
-- stiff tail in two pieces thinning to a point.
-- Reads as itself: the high two-tier pale bone dome on the head ringed by dark knobs, the short snout tapering to a
-- small beak, the dark back saddle on a sandy body.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly (flat side)
table.insert(add.Body, { "box", { 1.3, 2.8, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- dark saddle down the back in pieces (the back slopes in toward the chest: taper 0.72 on d = 2.0)
for _, v in { -0.6, -0.2, 0.2, 0.6 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 1.45 - 0.25 * k, 0.72, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07 + 0.28 * k, color = "dark" })
end
table.insert(add.Neck, { "box", { 0.65, 0.7, 0.14 }, on = "neck", face = "back", uv = { 0, 0 }, sink = 0.1, color = "dark" })
for _, v in { -0.5, 0.0, 0.5 } do
	table.insert(add.Tail, { "box", { 0.85 - 0.2 * (1 - v) / 2, 0.6, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07 + 0.182 * (1 - v) / 2, color = "dark" })
end
table.insert(add.Tail2, { "box", { 0.5, 0.7, 0.14 }, on = "tail2", face = "back", uv = { 0, 0.4 }, sink = 0.07 + 0.282 * 0.3, color = "dark" })

-- the bone dome: a high block narrowing upward, with a narrower rounded cap on it
table.insert(add.Head, { "box", { 1.4, 1.45, 0.82 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.12, color = "dome", name = "dome",
	taper = { 0.75, 0.7, axis = "y" }, bevel = 0.12 })
table.insert(add.Head, { "box", { 0.95, 0.95, 0.38 }, on = "dome", face = "top", uv = { 0, 0 }, sink = 0.1, color = "dome",
	taper = { 0.6, 0.55, axis = "y" }, bevel = 0.1 })
-- dark knobs ringing the dome base (its sides slope in: sunk a little deeper)
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Head, { "box", { 0.22, 0.22, 0.22 }, on = "dome", face = "right", uv = { u, -0.5 }, sink = 0.12, color = "knob", mat = "smooth", mirror = true })
end
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Head, { "box", { 0.22, 0.22, 0.22 }, on = "dome", face = "back", uv = { u, -0.5 }, sink = 0.12, color = "knob", mat = "smooth" })
end
-- knobs on the brow above the snout
for _, u in { -0.5, 0.5 } do
	table.insert(add.Head, { "box", { 0.2, 0.2, 0.18 }, on = "skull", face = "front", uv = { u, 0.4 }, sink = 0.05, color = "knob", mat = "smooth" })
end

-- short snout tapering to a small smooth beak
table.insert(add.Head, { "box", { 0.5, 0.3, 0.24 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.05, color = "beak", mat = "smooth",
	taper = { 0.7, { 1, 0.5 }, axis = "-z" } })
-- eyes, nostrils
table.insert(add.Head, { "box", { 0.34, 0.32, 0.08 }, on = "skull", face = "right", uv = { 0.15, 0.05 }, color = "white", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.3, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.1, 0.08 }, on = "muzzle", face = "front", uv = { 0.45, 0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- three small toe claws, two small hand claws
for _, c in { { -0.5, 0.26 }, { 0, 0.32 }, { 0.5, 0.26 } } do
	table.insert(add.Shin, { "box", { 0.17, 0.17, c[2] }, on = "foot", face = "front", uv = { c[1], -0.2 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.35 }, axis = "-z" } })
end
for _, u in { -0.4, 0.4 } do
	table.insert(add.Arm, { "box", { 0.09, 0.1, 0.22 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.04, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-y" } })
end

return {
	archetype = "Biped",
	name = "Pachycephalosaurus",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "B8904E", dark = "6A4826", belly = "E6D6AC", dome = "E0CC9C", knob = "5A3E22", beak = "4A3A2A", white = "F4F0E0", black = "14161C", claw = "2A261E" },
	body = { w = 2.0, h = 3.4, d = 2.0, lean = 72, hipAt = 0.3, taper = { 0.8, { 1, 0.72 } } },
	leg = { len = 2.4, thick = 0.85, depth = 1.0, out = 0.15, knee = true, kneeAt = 0.5, shin = 0.75, footLen = 1.4, footH = 0.42,
		shape = { lean = 14, shinLean = 10, taper = 0.52, flare = 1.55, shinTaper = 0.7, shinFit = true, footTaper = { 0.78, { 1, 0.45 } } } },
	neck = { len = 1.4, w = 1.0, d = 1.1, angle = 28, rise = 0.25, taper = 0.85, angles = { 42, 8 } },
	head = { w = 1.3, h = 1.2, len = 1.4, pitch = 8, fwd = 0.3, up = 0.2,
		muzzle = { w = 0.85, h = 0.62, len = 0.75, v = -0.35, sink = 0.3, taper = { 0.75, { 1, 0.6 } } } },
	arm = { len = 0.7, thick = 0.34, depth = 0.38, at = 0.86, angle = 35, sink = 0.29, taper = 0.85, elbow = { len = 0.55, angle = 70, thick = 0.9, taper = 0.85 },
		hand = { size = 0.34 } },
	tail = { len = 3.0, w = 1.3, t = 1.3, angle = 84, rise = 0.2, taper = 0.72, seg2 = { len = 2.8, w = 0.94, t = 0.94, angle = 90, taper = 0.4 } },
	add = add,
}
