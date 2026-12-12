-- Meerkat (shaped, 2026-11-28 rollout): Animals/Meerkat.luau with the shaping pass. Biped template, normal walk (a
-- meerkat stands sentry upright; it scurries, it does not hop).
-- Joints and ends: slim upright pear-shaped body, narrow shoulders, wider hips; short legs in a sitting crouch (knee
-- forward, ankle back), fitted shins, small dark wedge feet; upper arms forward with the forearms hanging limp in
-- front of the chest (the sentry pose), small dark paws with claws; thin tail tapering to a dark tip that props it.
-- Reads as itself: the bolt-upright sentry pose with dangling paws, dark eye patches, the pointed snout tapering to a
-- dark nose, the thin dark-tipped tail.
local add = { Head = {}, Body = {}, Arm = {} }

-- face: dark eye patches with eyes, dark nose on the snout tip, small dark crescent ears
table.insert(add.Head, { "box", { 0.36, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.48, 0.25 }, sink = 0.05, color = "dark", name = "patch", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.09 }, on = "patch", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.18, 0.1 }, on = "muzzle", face = "front", uv = { 0, 0.05 }, sink = 0.04, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 0.3, 0.36, 0.14 }, on = "skull", face = "right", uv = { 0.0, 0.2 }, sink = 0.05, color = "dark", mirror = true })
-- pale cheeks under the eye patches
table.insert(add.Head, { "box", { 0.9, 0.26, 0.14 }, on = "skull", face = "front", uv = { 0, -0.6 }, sink = 0.07, color = "pale" })

-- pale belly (flat side) and faint dark bands across the back (the back slopes in toward the shoulders)
table.insert(add.Body, { "box", { 0.8, 1.8, 0.14 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "pale" })
for _, v in { -0.45, -0.15, 0.15 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 0.9 - 0.1 * k, 0.16, 0.12 }, on = "body", face = "back", uv = { 0, v }, sink = 0.06 + 0.083 * k, color = "band" })
end

-- small dark claws under the paws
for _, u in { -0.4, 0.4 } do
	table.insert(add.Arm, { "box", { 0.08, 0.08, 0.16 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.04, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.3 }, axis = "-y" } })
end

return {
	archetype = "Biped",
	name = "Meerkat",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "AA7E4A", pale = "CDB088", band = "6E4E2C", dark = "3A2A1C", black = "120E0A", white = "FFFFFF" },
	body = { w = 1.2, h = 2.4, d = 1.1, lean = 3, hipAt = 0.1, taper = { 0.75, { 1, 0.85 } } },
	leg = { len = 0.95, thick = 0.45, depth = 0.55, out = 0.1, knee = true, kneeAt = 0.5, footLen = 0.8, footH = 0.28, foot = "dark",
		shape = { lean = -12, shinLean = -8, taper = 0.7, flare = 1.35, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.5 } } } },
	neck = { len = 0.7, w = 0.6, d = 0.7, angle = 0, taper = 0.9 },
	head = { w = 1.0, h = 0.9, len = 1.15, fwd = 0.2, up = 0.15,
		muzzle = { w = 0.6, h = 0.45, len = 0.7, v = -0.3, sink = 0.3, taper = { 0.55, { 1, 0.55 } } } },
	arm = { len = 0.55, thick = 0.3, depth = 0.32, at = 0.8, angle = 55, sink = 0.12, taper = 0.88, elbow = { len = 0.5, angle = -5, thick = 0.9, taper = 0.85 },
		hand = { size = 0.3, color = "dark" } },
	tail = { len = 1.6, w = 0.32, t = 0.32, angle = 58, rise = 0.6, taper = 0.75, seg2 = { len = 0.9, w = 0.24, t = 0.24, angle = 82, taper = 0.6, color = "dark" } },
	add = add,
}
