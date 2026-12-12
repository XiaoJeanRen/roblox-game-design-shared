-- Carnotaurus (shaped, 2026-11-28 rollout): Animals/Carnotaurus.luau with the shaping pass. Biped template.
-- Joints and ends: level lean body narrower at the shoulders; long slender legs (tapered thigh plate with the knee
-- back, fitted shin angled forward, wedge foot with three pointed claws); short thick neck; SHORT DEEP boxy head with a
-- blunt snout and a jaw bone with teeth; absurdly tiny stub arms (no elbow); long tail in two pieces thinning to a point.
-- Reads as itself: the two thick pale horns sticking up and out above the eyes (bull-like), the short deep head, the
-- stub arms, the staggered rows of dark pointed bumps on the red-brown back.
local add = { Body = {}, Neck = {}, Head = {}, Jaw = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly
table.insert(add.Body, { "box", { 0.95, 2.9, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- dark pointed bumps along the back: two staggered rows (tapered points, no rot); the back slopes in toward the chest
for i, v in { -0.75, -0.45, -0.15, 0.15, 0.45, 0.75 } do
	local k = (v + 1) / 2
	local u = (i % 2 == 0) and 0.4 or -0.4
	table.insert(add.Body, { "box", { 0.3, 0.3, 0.26 }, on = "body", face = "back", uv = { u, v }, sink = 0.06 + 0.26 * k, color = "dark",
		taper = { 0.3, 0.3, axis = "z" } })
end
for i, v in { -0.6, 0, 0.6 } do
	local u = (i % 2 == 0) and 0.4 or -0.4
	table.insert(add.Tail, { "box", { 0.26, 0.26, 0.22 }, on = "tail", face = "back", uv = { u, v }, sink = 0.06 + 0.14 * (1 - v) / 2, color = "dark",
		taper = { 0.3, 0.3, axis = "z" } })
end
table.insert(add.Neck, { "box", { 0.28, 0.28, 0.24 }, on = "neck", face = "back", uv = { 0, 0 }, sink = 0.12, color = "dark", taper = { 0.3, 0.3, axis = "z" } })

-- two thick horns above the eyes, pointing up and out: one-sided taper moves each tip outward (written per side,
-- a left / right one-sided taper does not mirror)
table.insert(add.Head, { "box", { 0.45, 0.45, 0.62 }, on = "skull", face = "top", uv = { 0.62, 0.05 }, sink = 0.1, color = "horn", mat = "smooth",
	taper = { { -0.2, 0.75 }, 0.35, axis = "y" } })
table.insert(add.Head, { "box", { 0.45, 0.45, 0.62 }, on = "skull", face = "top", uv = { -0.62, 0.05 }, sink = 0.1, color = "horn", mat = "smooth",
	taper = { { 0.75, -0.2 }, 0.35, axis = "y" } })

-- eyes under the horns, nostrils, pointed teeth
table.insert(add.Head, { "box", { 0.34, 0.3, 0.08 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.13, 0.08 }, on = "muzzle", face = "front", uv = { 0.45, 0.25 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
for _, v in { 0.6, -0.2 } do
	table.insert(add.Head, { "box", { 0.13, 0.15, 0.24 }, on = "muzzle", face = "bottom", uv = { 0.65, v }, sink = 0.06, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "-y" } })
end
for _, v in { 0.6, 0.0, -0.5 } do
	table.insert(add.Jaw, { "box", { 0.1, 0.12, 0.18 }, on = "jaw", face = "top", uv = { 0.62, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "y" } })
end

-- three pointed claws on every foot
for _, c in { { -0.55, 0.32 }, { 0, 0.42 }, { 0.55, 0.32 } } do
	table.insert(add.Shin, { "box", { 0.18, 0.18, c[2] }, on = "foot", face = "front", uv = { c[1], -0.25 }, sink = 0.07, color = "claw", mat = "smooth",
		taper = { 0.35, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Carnotaurus",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "723020", dark = "2E140C", belly = "D09A6C", horn = "E2D2AA", eye = "F2C030", black = "14120E",
		white = "FBFBF4", claw = "1E1A16" },
	body = { w = 1.6, h = 3.6, d = 1.7, lean = 80, hipAt = 0.34, taper = { 0.78, { 1, 0.7 } } },
	leg = { len = 3.2, thick = 0.72, depth = 0.95, out = 0.15, knee = true, kneeAt = 0.5, shin = 0.7, footLen = 1.4, footH = 0.42,
		shape = { lean = 16, shinLean = 12, taper = 0.5, flare = 1.6, shinTaper = 0.66, shinFit = true, footTaper = { 0.75, { 1, 0.45 } } } },
	neck = { len = 1.3, w = 1.05, d = 1.2, angle = 42, rise = 0.3, taper = 0.85 },
	head = { w = 1.25, h = 1.4, len = 1.5, pitch = 4, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.05, h = 0.95, len = 0.7, v = 0.15, sink = 0.3, taper = { 0.85, { 1, 0.75 } } },
		jaw = { w = 0.9, h = 0.42, len = 1.6, fwd = 0.32 } },
	arm = { len = 0.5, thick = 0.24, depth = 0.26, at = 0.86, angle = 25, sink = 0.27, taper = 0.8, hand = { size = 0.26, color = "dark" } },
	tail = { len = 3.0, w = 1.0, t = 1.0, angle = 84, rise = 0.2, taper = 0.72, seg2 = { len = 3.6, w = 0.7, t = 0.7, angle = 92, taper = 0.3 } },
	add = add,
}
