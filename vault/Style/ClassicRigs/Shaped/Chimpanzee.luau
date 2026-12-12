-- Chimpanzee (shaped, 2026-11-28 rollout): Animals/Chimpanzee.luau with the shaping pass. Biped template.
-- Joints and ends: slim upright black ape, torso a little wider at the shoulders; short legs in a slight crouch
-- (knee forward, ankle back), fitted shins, pale wedge feet with toes; long arms in two pieces hanging to the knees,
-- pale hands with knuckles; no tail.
-- Reads as itself: the bare pale tan face with a brow ridge, the wide pale muzzle narrowing to the front, the big
-- round ears standing out sideways, black hair with pale hands and feet (slimmer and paler-faced than the Gorilla).
local add = { Head = {}, Shin = {}, Arm = {} }

-- face: tan skin panel, brow ridge, eyes, wide pale muzzle narrowing to the front with nostrils and a mouth line
table.insert(add.Head, { "box", { 1.5, 1.4, 0.14 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "face", name = "face" })
table.insert(add.Head, { "box", { 1.6, 0.3, 0.3 }, on = "face", face = "front", uv = { 0, 0.62 }, sink = 0.05, color = "face", name = "brow", bevel = 0.08 })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.09 }, on = "face", face = "front", uv = { 0.4, 0.22 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.4, 0.75, 0.55 }, on = "face", face = "front", uv = { 0, -0.5 }, sink = 0.05, color = "muzzle", mat = "smooth", name = "snout",
	taper = { 0.85, { 1, 0.8 }, axis = "-z" }, bevel = 0.1 })
table.insert(add.Head, { "box", { 0.16, 0.12, 0.09 }, on = "snout", face = "front", uv = { 0.2, 0.3 }, sink = 0.07, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.9, 0.09, 0.09 }, on = "snout", face = "front", uv = { 0, -0.4 }, sink = 0.04, color = "dark", mat = "smooth" })
-- big round ears standing out sideways: forward-facing plates with a darker inner panel
table.insert(add.Head, { "box", { 0.2, 0.95, 0.75 }, on = "skull", face = "right", uv = { 0.05, 0.1 }, sink = 0.08, color = "face", name = "ear", mirror = true, bevel = 0.08 })
table.insert(add.Head, { "box", { 0.42, 0.55, 0.08 }, on = "ear", face = "front", uv = { 0.1, 0 }, sink = 0.03, color = "dark", mat = "smooth", mirror = true })

-- pale toes and knuckles
for _, u in { -0.5, 0.05, 0.55 } do
	table.insert(add.Shin, { "box", { 0.2, 0.16, 0.18 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.05, color = "hand", mat = "smooth" })
end
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(add.Arm, { "box", { 0.18, 0.26, 0.14 }, on = "hand", face = "front", uv = { u, -0.45 }, sink = 0.05, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Chimpanzee",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "1E1A18", face = "C8986C", muzzle = "DCBC94", hand = "D2AC84", dark = "5A3E2C", black = "100E0E", white = "FFFFFF" },
	body = { w = 2.3, h = 2.8, d = 1.8, lean = 18, hipAt = 0.1, taper = { 1.1, 1 } },
	leg = { len = 1.6, thick = 0.8, depth = 0.9, out = 0.08, knee = true, kneeAt = 0.6, footLen = 1.3, footH = 0.38, foot = "hand",
		shape = { lean = -10, shinLean = -5, taper = 0.72, flare = 1.3, shinTaper = 0.8, shinFit = true, footTaper = { 0.88, { 1, 0.55 } } } },
	neck = { len = 0.5, w = 1.1, d = 1.1, angle = 15, taper = 0.9 },
	head = { w = 1.9, h = 1.8, len = 1.7, fwd = 0.25, up = 0.05 },
	arm = { len = 1.6, thick = 0.72, depth = 0.8, at = 0.86, angle = 8, taper = 0.88,
		elbow = { len = 1.8, angle = 8, thick = 0.92, taper = 0.88 }, hand = { size = 0.85, color = "hand" } },
	add = add,
}
