-- Baryonyx (shaped, 2026-11-28 rollout): Animals/Baryonyx.luau with the shaping pass. Biped template.
-- Joints and ends: leaning body narrower at the shoulders; tapered thigh plate with the knee back, fitted shin angled
-- forward to a wedge foot with three pointed claws; long gently S-curved neck; small skull with a very long narrow
-- crocodile snout narrowing to the nose and ending in a wider "rosette" tip; long thin jaw with small teeth; strong
-- arms bent at the elbow, each hand with one huge hooked thumb claw; long tail thinning to a point.
-- Reads as itself: the long croc snout with the spoon-shaped tip, the giant thumb claws, the low row of rust
-- triangular plates along the back and tail.
local add = { Body = {}, Neck = {}, Head = {}, Jaw = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly, dark patches on the sides
table.insert(add.Body, { "box", { 0.85, 2.8, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
for _, p in { { -0.4, 0.3 }, { 0.15, -0.05 }, { -0.2, -0.5 } } do
	local k = (p[2] + 1) / 2
	table.insert(add.Body, { "box", { 0.5, 0.2, 0.14 }, on = "body", face = "right", uv = { p[1], p[2] }, sink = 0.07 + 0.17 * k, color = "dark", mirror = true })
end
-- low ridge of triangular plates along the back (tapered to an edge, no rot); the back slopes in toward the chest
for i, v in { -0.6, -0.2, 0.2, 0.6 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 0.18, 0.55, (i % 2 == 0) and 0.5 or 0.4 }, on = "body", face = "back", uv = { 0, v }, sink = 0.06 + 0.26 * k, color = "ridge",
		taper = { 0.6, 0.15, axis = "z" } })
end
for _, v in { -0.4, 0.3 } do
	table.insert(add.Tail, { "box", { 0.16, 0.5, 0.38 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.06 + 0.14 * (1 - v) / 2, color = "ridge",
		taper = { 0.6, 0.15, axis = "z" } })
end
table.insert(add.Neck, { "box", { 0.16, 0.45, 0.32 }, on = "neck", face = "back", uv = { 0, 0 }, sink = 0.1, color = "ridge", taper = { 0.6, 0.15, axis = "z" } })

-- spoon-shaped rosette at the snout tip: wider than the narrowed nose
table.insert(add.Head, { "box", { 0.52, 0.34, 0.42 }, on = "muzzle", face = "front", uv = { 0, -0.3 }, sink = 0.16, color = "base", name = "rosette" })
-- eyes high on the skull, nostrils on top of the snout, rows of small pointed teeth
table.insert(add.Head, { "box", { 0.3, 0.28, 0.08 }, on = "skull", face = "right", uv = { 0.1, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.08 }, on = "rosette", face = "top", uv = { 0.45, 0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
for _, v in { 0.75, 0.35, -0.05, -0.45 } do
	table.insert(add.Head, { "box", { 0.09, 0.1, 0.18 }, on = "muzzle", face = "bottom", uv = { 0.6, v }, sink = 0.05, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "-y" } })
end
for _, v in { 0.7, 0.3, -0.1 } do
	table.insert(add.Jaw, { "box", { 0.08, 0.1, 0.14 }, on = "jaw", face = "top", uv = { 0.55, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "y" } })
end

-- one huge hooked thumb claw per hand: flat front, tip at the front edge (hooks forward), plus two small fingers
table.insert(add.Arm, { "box", { 0.2, 0.36, 0.85 }, on = "hand", face = "bottom", uv = { -0.35, 0.3 }, sink = 0.08, color = "claw", mat = "smooth",
	taper = { 0.4, { 1, 0.1 }, axis = "-y" } })
for _, u in { 0.2, 0.6 } do
	table.insert(add.Arm, { "box", { 0.08, 0.1, 0.24 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.04, color = "claw", mat = "smooth",
		taper = { 0.4, 0.3, axis = "-y" } })
end

-- three pointed claws on every foot
for _, c in { { -0.55, 0.3 }, { 0, 0.38 }, { 0.55, 0.3 } } do
	table.insert(add.Shin, { "box", { 0.16, 0.16, c[2] }, on = "foot", face = "front", uv = { c[1], -0.25 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.35, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Baryonyx",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "4E4628", dark = "2E2818", belly = "C4B48A", ridge = "8A4426", eye = "E8C040", black = "14161C", white = "FBFBF4", claw = "1A1814", hand = "3A3220" },
	body = { w = 1.5, h = 3.6, d = 1.7, lean = 76, hipAt = 0.32, taper = { 0.78, { 1, 0.7 } } },
	leg = { len = 2.8, thick = 0.72, depth = 0.95, out = 0.15, knee = true, kneeAt = 0.5, shin = 0.7, footLen = 1.35, footH = 0.42,
		shape = { lean = 16, shinLean = 12, taper = 0.5, flare = 1.6, shinTaper = 0.68, shinFit = true, footTaper = { 0.75, { 1, 0.45 } } } },
	neck = { len = 1.8, w = 0.85, d = 0.95, angle = 28, rise = 0.25, taper = 0.8, angles = { 40, 18 } },
	head = { w = 0.8, h = 0.72, len = 1.4, pitch = 6, up = 0.2, fwd = 0.35,
		muzzle = { w = 0.5, h = 0.42, len = 2.2, v = 0.1, sink = 0.3, taper = { 0.7, { 1, 0.75 } } },
		jaw = { w = 0.42, h = 0.26, len = 3.0, fwd = 0.45 } },
	arm = { len = 1.2, thick = 0.48, depth = 0.5, at = 0.84, angle = 35, sink = 0.27, taper = 0.85, elbow = { len = 1.0, angle = 70, thick = 0.9, taper = 0.85 },
		hand = { size = 0.48, color = "hand" } },
	tail = { len = 2.9, w = 1.0, t = 1.0, angle = 84, rise = 0.2, taper = 0.72, seg2 = { len = 3.1, w = 0.7, t = 0.7, angle = 90, taper = 0.3 } },
	add = add,
}
