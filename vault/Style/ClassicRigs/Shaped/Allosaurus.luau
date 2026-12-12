-- Allosaurus (shaped, 2026-11-28 rollout): Animals/Allosaurus.luau with the shaping pass. Biped template.
-- Joints and ends: leaning body narrower at the shoulders; tapered thigh plate with the knee back, fitted shin angled
-- forward to a wedge foot with three pointed claws; S-necked; long LOW head with a snout narrowing to the nose and a
-- jaw bone with pointed teeth; arms longer than a T-rex's, bent at the elbow, three hooked claws; long tail in two
-- pieces thinning to a point.
-- Reads as itself: the two small pointed horns in front of the eyes, the dark stripes across back and tail, the long
-- low head (not the T-rex's deep box), three-fingered arms that reach.
local add = { Body = {}, Neck = {}, Head = {}, Jaw = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly (the belly side stays flat)
table.insert(add.Body, { "box", { 1.0, 3.0, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- dark stripes across the back; the back slopes in toward the chest (body taper 0.72 on d = 1.9): sink follows
for i, v in { -0.6, 0, 0.6 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 1.25 - 0.2 * k, 0.6, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07 + 0.27 * k, color = "dark" })
end
-- tail stripes: tail thins toward its tip (v = -1)
for _, v in { -0.4, 0.45 } do
	table.insert(add.Tail, { "box", { 0.85, 0.5, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07 + 0.16 * (1 - v) / 2, color = "dark" })
end
for _, v in { -0.3, 0.45 } do
	table.insert(add.Tail2, { "box", { 0.5, 0.28, 0.14 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.07 + 0.28 * (1 - v) / 2, color = "dark" })
end

-- two small pointed horns just in front of / above the eyes (pale, smooth, tapered to a point)
table.insert(add.Head, { "box", { 0.26, 0.5, 0.38 }, on = "skull", face = "top", uv = { 0.55, 0.5 }, sink = 0.08, color = "horn", mat = "smooth", mirror = true,
	taper = { 0.35, 0.2, axis = "y" } })
-- low brow ridge behind the horns
table.insert(add.Head, { "box", { 0.24, 0.8, 0.16 }, on = "skull", face = "top", uv = { 0.55, -0.35 }, sink = 0.07, color = "dark", mirror = true })

-- eyes under the horns, nostrils, pointed upper and lower teeth
table.insert(add.Head, { "box", { 0.34, 0.3, 0.08 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.08 }, on = "muzzle", face = "front", uv = { 0.45, 0.3 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
for _, v in { 0.7, 0.2, -0.3 } do
	table.insert(add.Head, { "box", { 0.13, 0.15, 0.26 }, on = "muzzle", face = "bottom", uv = { 0.68, v }, sink = 0.06, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "-y" } })
end
for _, v in { 0.6, 0.1, -0.4 } do
	table.insert(add.Jaw, { "box", { 0.11, 0.13, 0.2 }, on = "jaw", face = "top", uv = { 0.65, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "y" } })
end

-- end pieces (2026-11-28 end-piece pilot): the hand continues the forearm and splits into three short fingers, each
-- ending in a small dark claw hooked down (forearm local -y = along the arm, +z = toward the ground)
for i, u in { -0.62, 0, 0.62 } do
	local nm = "finger" .. i
	table.insert(add.Arm, { "box", { 0.11, 0.12, 0.26 }, on = "hand", face = "bottom", uv = { u, 0 }, sink = 0.06, color = "base", name = nm,
		taper = { 0.75, 0.75, axis = "-y" } })
	table.insert(add.Arm, { "box", { 0.08, 0.1, 0.18 }, on = nm, face = "bottom", uv = { 0, 0.2 }, sink = 0.05, color = "claw", mat = "smooth",
		rot = { -30, 0, 0 }, taper = { 0.35, 0.35, axis = "-y" } })
end

-- bird-like feet: a short tapered foot that splits into three forward toes (middle longest, outer ones spread), each
-- toe tapering to a small dark claw with its point at the bottom front; a small dewclaw high on the inner side
for i, t in { { 0, 0.66, 0.2, 0 }, { 0.22, 0.5, 0.18, -20 }, { -0.22, 0.5, 0.18, 20 } } do
	local nm = "toe" .. i
	table.insert(add.Shin, { "box", { t[3], t[3], t[2] }, { t[1], -0.225 + t[3] / 2, -0.55 - t[2] / 2 + 0.14 }, "base", rel = "foot", name = nm,
		rot = { 0, t[4], 0 }, taper = { 0.6, { 1, 0.55 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.1, 0.12, 0.22 }, on = nm, face = "front", uv = { 0, -0.25 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.35, { 1, 0.25 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.14, 0.14, 0.16 }, on = "foot", face = "left", uv = { -0.35, 0.15 }, sink = 0.06, color = "claw", mat = "smooth",
	taper = { 0.35, 0.35, axis = "-x" } })

return {
	archetype = "Biped",
	name = "Allosaurus",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "7A5630", dark = "2E1C0C", belly = "D2BE94", horn = "E2D2AA", eye = "E8A020", black = "14120E",
		white = "FBFBF4", claw = "1E1A16" },
	body = { w = 1.8, h = 3.8, d = 1.9, lean = 74, hipAt = 0.35, taper = { 0.78, { 1, 0.72 } } },
	leg = { len = 3.0, thick = 0.8, depth = 1.05, out = 0.18, knee = true, kneeAt = 0.5, shin = 0.7, footLen = 1.1, footH = 0.45,
		shape = { lean = 16, shinLean = 12, taper = 0.5, flare = 1.6, shinTaper = 0.68, shinFit = true, footTaper = { 0.8, { 1, 0.55 } } } },
	neck = { len = 1.6, w = 1.15, d = 1.25, angle = 38, rise = 0.3, taper = 0.82, angles = { 50, 22 } },
	head = { w = 1.3, h = 1.15, len = 2.0, pitch = 4, up = 0.2, fwd = 0.32,
		muzzle = { w = 1.05, h = 0.8, len = 1.2, v = 0.15, sink = 0.3, taper = { 0.8, { 1, 0.7 } } },
		jaw = { w = 0.95, h = 0.38, len = 2.6, fwd = 0.38 } },
	arm = { len = 1.2, thick = 0.34, depth = 0.38, at = 0.84, angle = 30, sink = 0.29, taper = 0.85, elbow = { len = 1.0, angle = 72, thick = 0.9, taper = 0.8 },
		hand = { size = 0.28 } },
	tail = { len = 3.3, w = 1.15, t = 1.15, angle = 82, rise = 0.2, taper = 0.72, seg2 = { len = 3.6, w = 0.8, t = 0.8, angle = 90, taper = 0.3 } },
	add = add,
}
