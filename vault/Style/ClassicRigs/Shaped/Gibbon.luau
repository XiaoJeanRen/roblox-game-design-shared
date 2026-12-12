-- Gibbon (shaped, 2026-11-28 rollout): Animals/Gibbon.luau with the shaping pass. Biped template, normal walk.
-- Joints and ends: small slim black ape, narrow at the shoulders; thin legs in a slight crouch (knee forward, ankle
-- back), fitted shins, small white wedge feet; VERY long thin arms raised overhead for balance (upper arm up,
-- forearm leaning forward), white hands; small round head; no tail.
-- Reads as itself: the arms longer than the whole body, held up; the white ring framing a dark bare face with amber
-- eyes; white hands and feet on a black coat.
local add = { Head = {}, Shin = {} }

-- face: white ring (frame) with the dark bare face on it, eyes, short snout with nostrils
table.insert(add.Head, { "box", { 1.24, 1.2, 0.12 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "white", name = "ring" })
table.insert(add.Head, { "box", { 0.86, 0.82, 0.12 }, on = "ring", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "face", name = "face" })
table.insert(add.Head, { "box", { 0.24, 0.22, 0.09 }, on = "face", face = "front", uv = { 0.48, 0.4 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.08 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.42, 0.3, 0.26 }, on = "face", face = "front", uv = { 0, -0.45 }, sink = 0.05, color = "face", name = "snout",
	taper = { 0.8, { 1, 0.7 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.06 }, on = "snout", face = "front", uv = { 0.4, 0.1 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
-- small round ears
table.insert(add.Head, { "box", { 0.4, 0.4, 0.14 }, on = "skull", face = "right", uv = { 0.1, 0.05 }, sink = 0.05, color = "face", mirror = true })

-- white toes on the white feet
for _, u in { -0.45, 0.45 } do
	table.insert(add.Shin, { "box", { 0.14, 0.12, 0.2 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.05, color = "white" })
end

return {
	archetype = "Biped",
	name = "Gibbon",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "1A1816", face = "3A302A", white = "F0ECE2", eye = "B0702A", black = "0A0A0A" },
	body = { w = 1.7, h = 2.1, d = 1.2, lean = 8, hipAt = 0.12, taper = { 0.88, 1 } },
	leg = { len = 1.4, thick = 0.45, depth = 0.5, out = 0.08, knee = true, kneeAt = 0.55, footLen = 0.9, footH = 0.26, foot = "white",
		shape = { lean = -10, shinLean = -8, taper = 0.75, flare = 1.3, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.55 } } } },
	neck = { len = 0.5, w = 0.7, d = 0.7, angle = 0 },
	head = { w = 1.42, h = 1.4, len = 1.3, fwd = 0.15, up = 0.2 },
	arm = { len = 1.7, thick = 0.36, depth = 0.4, at = 0.9, angle = 165, sink = 0.06, taper = 0.9,
		elbow = { len = 1.7, angle = 145, thick = 0.9, taper = 0.88 }, hand = { size = 0.48, color = "white" } },
	add = add,
}
