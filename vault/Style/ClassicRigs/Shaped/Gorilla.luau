-- Gorilla (shaped pilot, 2026-11-27): Animals/Gorilla.luau with the shaping pass. Biped template.
-- Species notes: massive shoulders and chest, narrower hips (torso wider at the top); long arms in two pieces,
-- upper arm thick at the shoulder, slight bend at the elbow, huge forearm and knuckled hand near the ground;
-- short bowed legs with the knee slightly forward and a flat wide foot with toes; head carried low and forward
-- on a thick short neck; heavy brow, pointed sagittal crest, snout narrowing a little to the front.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {} }

-- face: grey skin panel, heavy brow, eyes, dark smooth muzzle with nostrils
table.insert(add.Head, { "box", { 1.9, 1.6, 0.14 }, on = "skull", face = "front", uv = { 0, -0.18 }, sink = 0.07, color = "face", name = "face" })
table.insert(add.Head, { "box", { 2.1, 0.4, 0.4 }, on = "face", face = "front", uv = { 0, 0.72 }, sink = 0.05, color = "base", name = "brow", bevel = 0.08 })
table.insert(add.Head, { "box", { 0.34, 0.3, 0.09 }, on = "face", face = "front", uv = { 0.42, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.5, 0.72, 0.5 }, on = "face", face = "front", uv = { 0, -0.45 }, sink = 0.05, color = "skin", mat = "smooth", name = "snout",
	taper = { 0.88, { 1, 0.82 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.24, 0.18, 0.09 }, on = "snout", face = "front", uv = { 0.35, 0.2 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.9, 0.09, 0.09 }, on = "snout", face = "front", uv = { 0, -0.5 }, color = "black", mat = "smooth" })
-- pointed sagittal crest and small ears
table.insert(add.Head, { "box", { 1.1, 1.4, 0.6 }, on = "skull", face = "top", uv = { 0, -0.15 }, sink = 0.12, color = "base", taper = { 0.45, 0.7, axis = "y" } })
table.insert(add.Head, { "box", { 0.5, 0.6, 0.2 }, on = "skull", face = "right", uv = { -0.1, 0.1 }, sink = 0.05, color = "face", mirror = true })

-- grey chest, silver back panel
table.insert(add.Body, { "box", { 2.2, 1.8, 0.14 }, on = "body", face = "front", uv = { 0, 0.4 }, sink = 0.07, color = "face" })
table.insert(add.Body, { "box", { 2.6, 2.6, 0.2 }, on = "body", face = "back", uv = { 0, 0.15 }, sink = 0.07, color = "silver" })

-- toes on the wide flat feet
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Shin, { "box", { 0.24, 0.18, 0.2 }, on = "foot", face = "front", uv = { u, -0.5 }, sink = 0.05, color = "skin", mat = "smooth" })
end
-- knuckles on the front of each hand
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(add.Arm, { "box", { 0.22, 0.3, 0.16 }, on = "hand", face = "front", uv = { u, -0.45 }, sink = 0.05, color = "skin", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Gorilla",
	scale = 1,
	bevel = 0.12,
	palette = { base = "262220", face = "5C5450", skin = "3A3432", silver = "7A726C", black = "100E0E", white = "FFFFFF" },
	-- a factor above 1 widens the shoulder end; the hips come out narrower
	body = { w = 3.4, h = 3.4, d = 2.6, lean = 15, hipAt = 0.1, taper = { 1.2, 1.05 } },
	leg = { len = 1.6, thick = 1.1, depth = 1.2, x = 0.95, knee = true, kneeAt = 0.7, footLen = 1.4, -- knee high: BipedWalk's 45 deg swing-knee key dips long toes under a low knee footH = 0.5, foot = "face",
		shape = { lean = -10, shinLean = -3, taper = 0.72, flare = 1.3, shinTaper = 0.8, shinFit = true, footTaper = { 0.88, { 1, 0.55 } } } },
	neck = { len = 0.6, w = 1.9, d = 1.8, angle = 22, taper = 0.9 },
	head = { w = 2.4, h = 2.3, len = 2.1, fwd = 0.25, up = 0.0 },
	arm = { len = 2.0, thick = 1.2, depth = 1.3, at = 0.85, angle = 4, taper = 0.85,
		elbow = { len = 1.8, angle = 12, thick = 1.0, taper = 0.9 }, hand = { size = 1.15, color = "face" } },
	add = add,
}
