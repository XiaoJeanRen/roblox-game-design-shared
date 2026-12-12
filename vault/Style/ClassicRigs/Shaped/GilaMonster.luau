-- GilaMonster (shaped, 2026-11-28 rollout): Animals/GilaMonster.luau with the shaping pass. Quadruped template,
-- sprawling. Reads as itself by: black bead skin with bold orange-pink blotches and bands (no other lizard in the
-- batch is black and pink); a fat wide body low on short stubby legs; a blunt rounded head; a short fat tail
-- that stays thick almost to its blunt end.
-- Joints and ends: short thigh out to an elbow beside the body, stubby lower leg, round foot with three short
-- dark claws; muzzle blunt, barely tapered; tail in two fat pieces.
-- Gait: sprawl walk (QuadrupedS).
local add = { Body = {}, Neck = {}, Head = {}, Tail = {}, LegF = {}, LegB = {}, ShinF = {}, ShinB = {} }

table.insert(add.Body, { "box", { 1.4, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pink" })
-- orange-pink blotches on the back, staggered rows with gaps
local row = 0
for v = -0.75, 0.76, 0.5 do
	row += 1
	for _, u in ((row % 2 == 1) and { -0.5, 0.5 } or { 0 }) do
		table.insert(add.Body, { "box", { 0.62, 0.5, 0.12 }, on = "body", face = "top", uv = { u, v }, sink = 0.06, color = "pink" })
	end
end
for _, u in { -0.5, 0.35 } do
	table.insert(add.Body, { "box", { 0.6, 0.4, 0.12 }, on = "body", face = "right", uv = { u, 0.1 }, sink = 0.06, color = "orange", mirror = true })
end
-- a pink band round the neck
table.insert(add.Neck, { "box", { 1.48, 0.24, 1.08 }, { 0, 0, 0 }, "pink", rel = "neck" })

-- blunt head: mouth line, nostrils, small dark eyes on pink patches, a pink cap blotch, dark tongue tip
table.insert(add.Head, { "box", { 1.0, 0.07, 0.09 }, on = "skull", face = "right", uv = { 0.3, -0.5 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.14 }, on = "muzzle", face = "top", uv = { 0.45, 0.6 }, sink = 0.1, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.36, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, sink = 0.06, color = "pink", name = "eyep", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.18, 0.1 }, on = "eyep", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.3 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.6, 0.5, 0.12 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.06, color = "pink" })
table.insert(add.Head, { "box", { 0.14, 0.06, 0.3 }, on = "muzzle", face = "front", uv = { 0, -0.55 }, sink = 0.05, color = "tongue", mat = "smooth" })

-- fat tail in two pieces with pink bands (middles about 0.83 / 0.61)
table.insert(add.Tail, { "box", { 0.91, 0.28, 0.91 }, { 0, 0, 0 }, "pink", rel = "tail" })
table.insert(add.Tail, { "box", { 0.69, 0.26, 0.69 }, { 0, 0, 0 }, "pink", rel = "tail2" })

-- pink band round each upper leg, three short dark claws on every foot
for _, bone in { "LegF", "LegB" } do
	table.insert(add[bone], { "box", { 0.5, 0.4, 0.12 }, on = "leg", face = "right", uv = { 0, 0.1 }, sink = 0.08, color = "pink" })
end
for _, bone in { "ShinF", "ShinB" } do
	for _, u in { -0.6, 0, 0.6 } do
		table.insert(add[bone], { "box", { 0.14, 0.14, 0.24 }, on = "hoof", face = "front", uv = { u, -0.25 }, sink = 0.08, color = "claw", mat = "smooth",
			taper = { 0.35, { 1, 0.35 }, axis = "-z" } })
	end
end

return {
	archetype = "Quadruped",
	name = "GilaMonster",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "1A1614", pink = "C8603E", orange = "B85A2A", tongue = "3A2A3A", claw = "C8B8A8", black = "0C0A0A", white = "F6F0E4", hoof = "2A2420" },
	body = { len = 3.2, w = 2.0, h = 1.3 },
	leg = { len = 0.5, thick = 0.66, depth = 0.7, hoofH = 0.25, out = 0.25, inset = 0.35, knee = true, kneeAt = 0.72,
		shape = { taper = 0.8, flare = 1.2, shoulder = 0.4, splay = 38, shinTaper = 1.1, hoofSlope = 0.7 },
		hind = { thick = 1.08, depth = 1.1, lean = 0, hock = 0 } },
	neck = { len = 0.7, w = 1.4, d = 1.0, angle = 92, at = 0.0, taper = 0.95 },
	head = { w = 1.5, h = 0.9, len = 1.0, pitch = 0, up = 0.2, fwd = 0.25,
		muzzle = { w = 1.15, h = 0.66, len = 0.45, v = -0.15, sink = 0.2, taper = { 0.88, { 1, 0.8 } } } },
	tail = { len = 2.0, thick = 0.95, angle = 97, at = 0.05, segments = 2, curve = 5, taper = 0.55 },
	add = add,
}
