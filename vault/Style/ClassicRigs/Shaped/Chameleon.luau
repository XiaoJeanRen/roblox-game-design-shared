-- Chameleon (shaped, 2026-11-28 rollout): Animals/Chameleon.luau with the shaping pass. Quadruped template, legs
-- only slightly splayed. Reads as itself by: a tall, narrow, arched body (no other lizard in the batch is taller
-- than wide) with a back crest of spaced triangles; a head casque pointing back and up; big turret eyes on the head
-- sides; a tail rolled down and forward into a spiral (a real chain of five pieces now, not hand-placed boxes).
-- Joints and ends: long thin thigh down and a little out, elbow under the body side, long thin lower leg, grasping
-- foot with a toe pad in front and one behind; short snout sloping down; yellow stripe and blue bands on the side.
-- Gait: sprawl walk (QuadrupedS, small splay).
local add = { Body = {}, Head = {}, Tail = {}, ShinF = {}, ShinB = {} }

-- back crest: spaced triangles along the body top (v = forward on a top face)
for i = 0, 4 do
	table.insert(add.Body, { "box", { 0.12, 0.38, 0.38 }, on = "body", face = "top", uv = { 0, 0.8 - i * 0.4 }, sink = 0.19, rot = { 45, 0, 0 }, color = "dark" })
end
-- side markings: yellow stripe low, blue bands above it (u = forward on side faces)
table.insert(add.Body, { "box", { 2.2, 0.22, 0.14 }, on = "body", face = "right", uv = { 0.05, -0.3 }, sink = 0.07, color = "yellow", mirror = true })
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Body, { "box", { 0.26, 0.7, 0.14 }, on = "body", face = "right", uv = { u, 0.3 }, sink = 0.07, color = "blue", mirror = true })
end

-- casque: a long box on the skull top, tilted so it points back and up, with a yellow edge
table.insert(add.Head, { "box", { 0.42, 0.4, 1.35 }, { 0, 0.55, 0.5 }, "base", rel = "skull", rot = { -35, 0, 0 }, name = "casque" })
table.insert(add.Head, { "box", { 0.5, 0.12, 0.6 }, { 0, -0.1, 0.1 }, "yellow", rel = "casque" })
-- turret eyes: three stacked boxes on each head side, black pupil at the tip
table.insert(add.Head, { "box", { 0.6, 0.6, 0.22 }, on = "skull", face = "right", uv = { 0.2, 0.2 }, sink = 0.05, color = "light", name = "eye1", mirror = true })
table.insert(add.Head, { "box", { 0.44, 0.44, 0.18 }, on = "eye1", face = "right", uv = { 0, 0 }, sink = 0.04, color = "yellow", name = "eye2", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "eye2", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- mouth line on the skull side (the muzzle sides slope in)
table.insert(add.Head, { "box", { 0.8, 0.07, 0.09 }, on = "skull", face = "right", uv = { 0.5, -0.45 }, sink = 0.03, color = "dark", mat = "smooth", mirror = true })

-- tail spiral: yellow / blue bands on the pieces (middles about 0.50 / 0.40 / 0.33 / 0.27)
for i, r in { { "tail", 0.5 }, { "tail2", 0.4 }, { "tail3", 0.33 }, { "tail4", 0.27 } } do
	table.insert(add.Tail, { "box", { r[2] + 0.06, 0.16, r[2] + 0.06 }, { 0, 0, 0 }, (i % 2 == 1) and "yellow" or "blue", rel = r[1] })
end

-- grasping toes: a pad in front and one behind each foot
for _, bone in { "ShinF", "ShinB" } do
	for _, side in { "front", "back" } do
		table.insert(add[bone], { "box", { 0.3, 0.12, 0.16 }, on = "hoof", face = side, uv = { 0, -0.1 }, sink = 0.04, color = "dark" })
	end
end

return {
	archetype = "Quadruped",
	name = "Chameleon",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "3FA82A", light = "2A7A1C", dark = "1C4A14", yellow = "F2D02A", blue = "2A6ED8", black = "121212", hoof = "2E7A20" },
	body = { len = 2.6, w = 1.1, h = 1.95, tuck = 0.8 },
	-- owner fix 2026-11-28 ("legs a bit too long"): 30% shorter, body closer to the ground
	leg = { len = 0.7, thick = 0.32, depth = 0.36, hoofH = 0.2, out = 0.1, inset = 0.25, color = "base", knee = true, kneeAt = 0.55,
		shape = { taper = 0.75, flare = 1.3, shoulder = 0.35, splay = 16, shinTaper = 0.95, hoofSlope = 0.8 },
		hind = { thick = 1.1, depth = 1.1, lean = 0, hock = 0 } },
	neck = { len = 0.7, w = 0.85, d = 0.8, angle = 82, at = 0.15, taper = 0.95 },
	head = { w = 1.25, h = 1.15, len = 1.2, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.7, h = 0.55, len = 0.45, v = -0.3, sink = 0.2, taper = { 0.8, { 1, 0.7 } } } },
	tail = { len = 3.2, thick = 0.55, angle = 92, at = 0.1, segments = 5, curve = 55, taper = 0.35 },
	add = add,
}
