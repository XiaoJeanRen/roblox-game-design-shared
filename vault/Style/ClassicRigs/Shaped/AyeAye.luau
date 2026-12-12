-- AyeAye (shaped, 2026-11-28 rollout): Animals/AyeAye.luau with the shaping pass. Biped template, normal walk.
-- Joints and ends: small scruffy near-black body, slightly narrower at the shoulders; short legs in a crouch (knee
-- forward, ankle back), fitted shins, thin wedge feet with long thin pointed toes; thin arms bent forward at the
-- elbow, small grey hands with long thin fingers; big bushy two-piece tail curving up behind.
-- Reads as itself: the huge bare ears standing up and out (dark with a pink inside), the big round orange eyes, the
-- one extra-long thin middle finger on each hand, the short pale muzzle with white incisors.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {}, Tail2 = {} }

-- huge ears: a forward-facing plate standing up and out from each side of the skull, pink inside
table.insert(add.Head, { "box", { 0.2, 1.45, 1.25 }, on = "skull", face = "right", uv = { -0.15, 0.55 }, sink = 0.3, rot = { 0, 0, 30 }, color = "ear", name = "ear", mirror = true, bevel = 0.08 })
table.insert(add.Head, { "box", { 0.75, 1.0, 0.08 }, on = "ear", face = "front", uv = { 0.1, 0.05 }, sink = 0.03, color = "pink", mirror = true })

-- big orange eyes with black pupils and a glint
table.insert(add.Head, { "box", { 0.52, 0.52, 0.12 }, on = "skull", face = "front", uv = { 0.5, 0.3 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.22, 0.28, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "pupil", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "pupil", face = "front", uv = { 0.4, 0.5 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
-- pink nose and white incisors
table.insert(add.Head, { "box", { 0.28, 0.16, 0.09 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.04, color = "pink", mat = "smooth" })
for _, u in { -0.22, 0.22 } do
	table.insert(add.Head, { "box", { 0.1, 0.12, 0.22 }, on = "muzzle", face = "bottom", uv = { u, 0.6 }, sink = 0.05, color = "white", mat = "smooth" })
end

-- grizzled tufts along the back (tapered spikes)
for i, v in { -0.55, 0, 0.55 } do
	table.insert(add.Body, { "box", { 0.4, 0.5, 0.35 }, on = "body", face = "back", uv = { (i % 2 == 0) and 0.35 or -0.35, v }, sink = 0.05, color = "grizzle",
		taper = { 0.25, 0.3, axis = "z" } })
end
-- grizzled tip of the bushy tail
table.insert(add.Tail2, { "box", { 0.74, 0.7, 0.74 }, { 0, -0.67, 0 }, "grizzle", rel = "tail2" })

-- fingers along the forearm line: two short ones and the extra-long thin middle finger
for _, u in { -0.6, 0.6 } do
	table.insert(add.Arm, { "box", { 0.09, 0.09, 0.42 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.04, color = "finger", mat = "smooth" })
end
table.insert(add.Arm, { "box", { 0.07, 0.07, 1.0 }, on = "hand", face = "bottom", uv = { 0, 0.3 }, sink = 0.05, color = "finger", mat = "smooth" })

-- long thin pointed toes on the wedge feet
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Shin, { "box", { 0.1, 0.1, 0.36 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.04, color = "finger", mat = "smooth",
		taper = { 0.5, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "AyeAye",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "24201C", grizzle = "6A625A", face = "6E6258", ear = "3E3430", pink = "C98A86", eye = "F2A81E",
		black = "0A0A0A", white = "F6F4EE", finger = "5C5048" },
	body = { w = 1.5, h = 1.9, d = 1.3, lean = 18, hipAt = 0.12, taper = { 0.85, 1 } },
	leg = { len = 1.4, thick = 0.55, depth = 0.62, out = 0.08, knee = true, kneeAt = 0.55, footLen = 1.1, footH = 0.3,
		shape = { lean = -12, shinLean = -10, taper = 0.75, flare = 1.35, shinTaper = 0.8, shinFit = true, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 0.55, w = 0.85, d = 0.85, angle = 8 },
	head = { w = 1.6, h = 1.35, len = 1.3, fwd = 0.25, up = 0.2,
		muzzle = { w = 0.7, h = 0.55, len = 0.55, v = -0.45, sink = 0.3, color = "face", taper = { 0.75, { 1, 0.7 } } } },
	arm = { len = 0.9, thick = 0.34, depth = 0.38, at = 0.85, angle = 10, sink = 0.21, taper = 0.85,
		elbow = { len = 0.9, angle = 55, thick = 0.9, taper = 0.85 }, hand = { size = 0.42, color = "finger" } },
	tail = { len = 2.6, w = 0.9, t = 0.9, angle = 140, rise = 0.5, taper = 0.88,
		seg2 = { len = 2.0, w = 0.8, t = 0.8, angle = 172, taper = 0.78 } },
	add = add,
}
