-- Gecko (shaped, 2026-11-28 rollout): Animals/Gecko.luau with the shaping pass. Quadruped template, sprawling.
-- Reads as itself by: tiny bright green body with orange dots; a wide flat head with huge bulging golden eyes
-- (black slit pupils) and a wide smile; wide pale toe pads fanning out on every foot; a fat tail narrowing to a
-- blunt tip.
-- Joints and ends: thigh out sideways to an elbow, short lower leg, foot flat with three splayed round pads; head
-- wide and short, muzzle barely sloping; tail in two pieces, fat at the base.
-- Gait: sprawl walk (QuadrupedS).
local add = { Body = {}, Head = {}, Tail = {}, ShinF = {}, ShinB = {} }

table.insert(add.Body, { "box", { 1.0, 2.1, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })
-- orange dots on the back, staggered rows (v = forward on a top face)
local row = 0
for v = -0.7, 0.71, 0.35 do
	row += 1
	for _, u in ((row % 2 == 1) and { -0.55, 0.0, 0.55 } or { -0.28, 0.28 }) do
		table.insert(add.Body, { "box", { 0.24, 0.24, 0.12 }, on = "body", face = "top", uv = { u, v }, sink = 0.06, color = "dot" })
	end
end
table.insert(add.Body, { "box", { 0.22, 0.22, 0.12 }, on = "body", face = "right", uv = { -0.3, 0.3 }, sink = 0.06, color = "dot", mirror = true })
table.insert(add.Body, { "box", { 0.22, 0.22, 0.12 }, on = "body", face = "right", uv = { 0.35, 0.3 }, sink = 0.06, color = "dot", mirror = true })

-- huge bulging golden eyes on the head sides, high up
table.insert(add.Head, { "box", { 0.62, 0.56, 0.26 }, on = "skull", face = "right", uv = { 0.25, 0.35 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.14, 0.46, 0.08 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", name = "pupil", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.6 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- wide smile line round the muzzle and two nostrils
table.insert(add.Head, { "box", { 1.0, 0.07, 0.09 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, sink = 0.03, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 1.3, 0.07, 0.09 }, on = "skull", face = "right", uv = { 0.0, -0.55 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.14 }, on = "muzzle", face = "top", uv = { 0.45, 0.5 }, sink = 0.1, color = "black", mat = "smooth", mirror = true })
-- dots on the head top
table.insert(add.Head, { "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "top", uv = { -0.3, -0.2 }, sink = 0.06, color = "dot" })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "top", uv = { 0.35, -0.5 }, sink = 0.06, color = "dot" })

-- fat tail in two pieces: orange dots on top of each (a tail box's "back" face is its upper side)
table.insert(add.Tail, { "box", { 0.22, 0.22, 0.12 }, on = "tail", face = "back", uv = { -0.3, 0.3 }, sink = 0.06, color = "dot" })
table.insert(add.Tail, { "box", { 0.22, 0.22, 0.12 }, on = "tail", face = "back", uv = { 0.3, -0.4 }, sink = 0.06, color = "dot" })
table.insert(add.Tail, { "box", { 0.18, 0.18, 0.12 }, on = "tail2", face = "back", uv = { 0, 0.1 }, sink = 0.1, color = "dot" })

-- wide pale toe pads fanning out in front of each foot (flat, rounded off by a small taper)
for _, bone in { "ShinF", "ShinB" } do
	for _, u in { -1, 0, 1 } do
		table.insert(add[bone], { "box", { 0.22, 0.1, 0.36 }, { u * 0.22, -0.05, -0.36 }, "pad", rel = "hoof", rot = { 0, -u * 24, 0 } })
	end
end

return {
	archetype = "Quadruped",
	name = "Gecko",
	scale = 0.6,
	bevel = 0.12,
	palette = { base = "2A9A30", belly = "C4DC7A", dot = "F07418", eye = "E6B020", pad = "D8EC9A", black = "100E0C", white = "FFFFFF", hoof = "2A9A30" },
	body = { len = 2.6, w = 1.6, h = 0.9 },
	leg = { len = 0.5, thick = 0.48, depth = 0.52, hoofH = 0.22, out = 0.25, inset = 0.3, knee = true, kneeAt = 0.72,
		shape = { taper = 0.78, flare = 1.2, shoulder = 0.45, splay = 40, shinTaper = 1.1, hoofSlope = 0.7 },
		hind = { thick = 1.1, depth = 1.12, lean = 0, hock = 0 } },
	neck = { len = 0.7, w = 1.1, d = 0.75, angle = 90, at = 0.0, taper = 0.95 },
	head = { w = 1.75, h = 0.78, len = 1.3, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.3, h = 0.5, len = 0.4, v = -0.3, sink = 0.15, taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 2.4, thick = 0.8, angle = 96, at = 0.05, segments = 2, curve = 6, taper = 0.4 },
	add = add,
}
