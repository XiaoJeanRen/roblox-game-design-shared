-- Sifaka (shaped, 2026-11-28 rollout): Animals/Sifaka.luau with the shaping pass. Biped template, gait = "hop" (on
-- the ground a sifaka bounds on both legs together; the template hop is forward, not its sideways dance).
-- Joints and ends: upright white body narrower at the shoulders; very long strong legs in a deep crouch (big thigh
-- plate with the knee forward, ankle back), long black wedge feet; long arms held up and forward for balance
-- (upper arm forward, forearm raised), black hands; long white tail hanging behind, curling back at the end.
-- Reads as itself: the bare black face with orange eyes under a dark brown cap, the golden thigh and upper-arm
-- patches, the raised "dancing" arms, the long hanging tail.
local add = { Head = {}, Body = {}, Leg = {}, Shin = {}, Arm = {}, Tail2 = {} }

-- dark brown cap and small white ear tufts
table.insert(add.Head, { "box", { 1.3, 1.0, 0.16 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.06, color = "cap" })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.2 }, on = "skull", face = "right", uv = { -0.3, 0.45 }, sink = 0.06, color = "white", mirror = true })
-- bare black face with orange eyes; black muzzle (template) with a nose
table.insert(add.Head, { "box", { 1.1, 0.95, 0.12 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "black", name = "face" })
table.insert(add.Head, { "box", { 0.3, 0.28, 0.09 }, on = "face", face = "front", uv = { 0.5, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.12, 0.06 }, on = "eye", face = "front", uv = { 0, 0 }, color = "pupil", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.16, 0.09 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "pupil", mat = "smooth" })

-- creamy chest
table.insert(add.Body, { "box", { 1.1, 1.5, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "cream" })

-- golden patches on the outer side of the thighs (flat side faces) and the upper arms
table.insert(add.Leg, { "box", { 0.85, 0.9, 0.14 }, on = "leg", face = "right", uv = { 0, 0.35 }, sink = 0.07, color = "gold" })
table.insert(add.Arm, { "box", { 0.36, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, 0.3 }, sink = 0.08, color = "gold" })

-- black toes
for _, u in { -0.45, 0.45 } do
	table.insert(add.Shin, { "box", { 0.2, 0.16, 0.22 }, on = "foot", face = "front", uv = { u, -0.1 }, sink = 0.05, color = "black", mat = "smooth",
		taper = { 0.6, { 1, 0.5 }, axis = "-z" } })
end

-- a pale ring on the tail curl
table.insert(add.Tail2, { "box", { 0.44, 0.4, 0.44 }, { 0, -0.5, 0 }, "cream", rel = "tail2" })

return {
	archetype = "Biped",
	name = "Sifaka",
	scale = 0.8,
	bevel = 0.12,
	gait = "hop",
	palette = { base = "F2F0EA", white = "F2F0EA", cream = "E2D6B8", cap = "5A3A22", black = "141210", eye = "F2901E", pupil = "0A0A0A",
		gold = "D8A23A" },
	body = { w = 1.6, h = 2.2, d = 1.35, lean = 10, hipAt = 0.12, taper = { 0.82, { 1, 0.85 } } },
	leg = { len = 2.3, thick = 0.62, depth = 0.72, out = 0.1, knee = true, kneeAt = 0.55, shin = 0.8, footLen = 1.25, footH = 0.32, foot = "black",
		shape = { lean = -22, shinLean = -18, taper = 0.55, flare = 1.6, shinTaper = 0.72, shinFit = true, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 0.6, w = 0.85, d = 0.85, angle = 5 },
	head = { w = 1.45, h = 1.25, len = 1.25, fwd = 0.25, up = 0.2,
		muzzle = { w = 0.7, h = 0.55, len = 0.65, v = -0.3, sink = 0.3, color = "black", taper = { 0.7, { 1, 0.6 } } } },
	arm = { len = 1.0, thick = 0.42, depth = 0.47, at = 0.85, angle = 22, sink = 0.24, taper = 0.88, elbow = { len = 0.95, angle = 160, thick = 0.9, taper = 0.88 },
		hand = { size = 0.48, color = "black" } },
	tail = { len = 2.4, w = 0.5, t = 0.5, angle = 30, rise = 0.5, taper = 0.85, seg2 = { len = 1.5, w = 0.42, t = 0.42, angle = 105, taper = 0.8 } },
	add = add,
}
