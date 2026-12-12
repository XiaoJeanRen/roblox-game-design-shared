-- Iguanodon (shaped, 2026-11-28 rollout): Animals/Iguanodon.luau with the shaping pass. Biped template.
-- Joints and ends: heavy leaning body narrower at the shoulders; thick legs (big tapered thigh plate with the knee
-- back, fitted shin angled forward to a broad wedge foot with three blunt hoof-like toes); short thick neck curving
-- forward; long arms bent at the elbow, hand with three blunt fingers below and the thumb spike in front; thick tail
-- in two pieces thinning to a point.
-- Reads as itself: the pale conical thumb spike on each hand, the long horse-like head tapering to a smooth dark beak,
-- the heavy semi-quadruped build with arms that nearly reach the ground, dark bands across a grey-green back.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly (the belly side stays flat)
table.insert(add.Body, { "box", { 1.6, 3.6, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- dark bands across the back; the back slopes in toward the chest (body taper 0.75 on d = 2.6): sink follows
for _, v in { -0.55, -0.15, 0.25, 0.62 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 1.9 - 0.3 * k, 0.4, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07 + 0.325 * k, color = "dark" })
end
-- tail bands: each piece thins toward its tip (v = -1)
for _, v in { -0.5, 0.05, 0.6 } do
	table.insert(add.Tail, { "box", { 1.25 - 0.25 * (1 - v) / 2, 0.36, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07 + 0.224 * (1 - v) / 2, color = "dark" })
end
for _, v in { -0.35, 0.35 } do
	table.insert(add.Tail2, { "box", { 0.85 - 0.4 * (1 - v) / 2, 0.3, 0.14 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.07 + 0.345 * (1 - v) / 2, color = "dark" })
end
table.insert(add.Neck, { "box", { 0.9, 0.34, 0.14 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.1, color = "dark" })

-- long horse-like head: skull + long muzzle sloping down to the nose, smooth dark beak on its lower front
table.insert(add.Head, { "box", { 0.82, 0.42, 0.42 }, on = "muzzle", face = "front", uv = { 0, -0.5 }, sink = 0.05, color = "beak", mat = "smooth",
	taper = { 0.75, { 1, 0.5 }, axis = "-z" } })
-- nasal ridge along the skull top
table.insert(add.Head, { "box", { 0.6, 1.1, 0.16 }, on = "skull", face = "top", uv = { 0, 0.4 }, sink = 0.05, color = "dark" })
-- eyes high on the skull sides, nostrils high on the muzzle front
table.insert(add.Head, { "box", { 0.34, 0.32, 0.08 }, on = "skull", face = "right", uv = { 0.05, 0.3 }, color = "white", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.3, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.14, 0.1, 0.08 }, on = "muzzle", face = "front", uv = { 0.45, 0.15 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- thumb spike: a pale smooth cone pointing forward out of the hand
table.insert(add.Arm, { "box", { 0.32, 0.32, 0.75 }, on = "hand", face = "front", uv = { 0, 0.25 }, sink = 0.1, color = "spike", mat = "smooth",
	taper = { 0.25, 0.25, axis = "-z" } })
-- three blunt fingers under the hand
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Arm, { "box", { 0.18, 0.2, 0.32 }, on = "hand", face = "bottom", uv = { u, 0.2 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.6, { 1, 0.5 }, axis = "-y" } })
end
-- three blunt hoof-like toes
for _, c in { { -0.55, 0.3 }, { 0, 0.36 }, { 0.55, 0.3 } } do
	table.insert(add.Shin, { "box", { 0.24, 0.2, c[2] }, on = "foot", face = "front", uv = { c[1], -0.2 }, sink = 0.07, color = "claw", mat = "smooth",
		taper = { 0.55, { 1, 0.45 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Iguanodon",
	scale = 0.82,
	bevel = 0.14,
	palette = { base = "4A4E36", dark = "22261A", belly = "D2C8A0", beak = "3A342A", spike = "EAE2C8", white = "F4F0E0", black = "14161C", claw = "2A261E" },
	body = { w = 2.4, h = 4.2, d = 2.6, lean = 65, hipAt = 0.24, taper = { 0.82, { 1, 0.75 } } },
	leg = { len = 2.8, thick = 1.05, depth = 1.2, out = 0.18, knee = true, kneeAt = 0.5, shin = 0.78, footLen = 1.6, footH = 0.5,
		shape = { lean = 12, shinLean = 8, taper = 0.55, flare = 1.55, shinTaper = 0.75, shinFit = true, footTaper = { 0.85, { 1, 0.5 } } } },
	neck = { len = 2.1, w = 1.1, d = 1.2, angle = 34, rise = 0.3, taper = 0.82, angles = { 48, 26 } },
	head = { w = 1.15, h = 1.1, len = 1.6, pitch = 14, fwd = 0.3, up = 0.2,
		muzzle = { w = 1.0, h = 0.85, len = 1.4, v = -0.12, sink = 0.25, taper = { 0.8, { 1, 0.65 } } } },
	arm = { len = 1.2, thick = 0.62, depth = 0.68, at = 0.85, angle = 28, sink = 0.32, taper = 0.85, elbow = { len = 1.1, angle = 4, thick = 0.92, taper = 0.85 },
		hand = { size = 0.64 } },
	tail = { len = 3.4, w = 1.6, t = 1.6, angle = 80, rise = 0.2, taper = 0.72, seg2 = { len = 3.2, w = 1.15, t = 1.15, angle = 88, taper = 0.4 } },
	add = add,
}
