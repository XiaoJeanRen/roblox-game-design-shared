-- Anteater (shaped, 2026-11-28 rollout): Animals/Anteater.luau with the shaping pass. Quadruped template.
-- Species notes: giant anteater - tall grey body, belly rising a little to the rear; thick neck tapering into a
-- small head with tiny round ears and a very long thin tube snout sloping down; pale front legs with a black wrist
-- cuff, walking on the knuckles with big white claws curled down in front of the paw; thinner bent hind legs; a
-- huge dark bushy flag tail, flat side to side, the plume hanging below the tail line.
-- Reads as itself by: the longest, thinnest snout of the batch, the black-and-white diagonal shoulder band, the
-- banner tail and the curled knuckle claws (aardvark: rabbit ears, pig disc; numbat: small, striped).
local body, head, tail, pawF, pawB = {}, {}, {}, {}, {}

-- diagonal shoulder band (side faces: u = forward), white edge above it, black chest panel below the neck
table.insert(body, { "box", { 2.6, 0.7, 0.14 }, on = "body", face = "right", uv = { 0.3, -0.05 }, sink = 0.07, rot = { -20, 0, 0 }, color = "black", mirror = true })
table.insert(body, { "box", { 2.3, 0.22, 0.18 }, on = "body", face = "right", uv = { 0.37, 0.32 }, sink = 0.1, rot = { -20, 0, 0 }, color = "white", mirror = true })
table.insert(body, { "box", { 1.3, 0.9, 0.14 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "black" })

-- eyes on the head sides, tiny round ears, dark snout tip
table.insert(head, { "box", { 0.18, 0.2, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.3 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.28, 0.26, 0.22 }, on = "skull", face = "top", uv = { 0.6, -0.55 }, sink = 0.06, color = "base", mirror = true, bevel = 0.06 })
table.insert(head, { "box", { 0.3, 0.26, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth" })

-- banner tail: a flat plume on each chain piece, hanging below the tail line (rel: local +z = up, -y = tip; measured)
table.insert(tail, { "box", { 0.72, 1.2, 1.8 }, { 0, 0, -0.5 }, "tailc", rel = "tail", bevel = 0.12, taper = { 1, 0.9, axis = "-y" } })
table.insert(tail, { "box", { 0.7, 1.2, 2.2 }, { 0, 0, -0.65 }, "tailc", rel = "tail2", bevel = 0.12, taper = { 1, 0.85, axis = "-y" } })
table.insert(tail, { "box", { 0.66, 1.2, 1.9 }, { 0, 0, -0.6 }, "tailc", rel = "tail3", bevel = 0.12, taper = { 0.8, 0.55, axis = "-y" } })

-- front paws: black wrist cuff on the paw top, two big claws curled down in front (knuckle walking)
table.insert(pawF, { "box", { 0.72, 0.66, 0.26 }, on = "hoof", face = "top", uv = { 0, 0 }, sink = 0.04, color = "black" })
for _, u in { -0.38, 0.38 } do
	table.insert(pawF, { "box", { 0.18, 0.26, 0.2 }, on = "hoof", face = "front", uv = { u, 0.15 }, sink = 0.08, color = "claw", mat = "smooth",
		taper = { 0.5, 0.55, axis = "-y" } })
end
for _, u in { -0.45, 0, 0.45 } do
	table.insert(pawB, { "box", { 0.1, 0.09, 0.2 }, on = "hoof", face = "front", uv = { u, 0.4 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Anteater",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "5E564C", black = "161414", white = "F2EEE6", pale = "A39A8C", tailc = "2E2925", claw = "EDE6D6", hoof = "8E8578" },
	body = { len = 4.0, w = 1.8, h = 1.9, tuck = 0.85 },
	leg = { len = 1.3, thick = 0.8, depth = 0.85, hoofH = 0.3, knee = true, kneeAt = 0.5, out = 0.06, inset = 0.25, color = "pale",
		shape = { taper = 0.65, flare = 1.35, shoulder = 0.42, lean = -2, shinLean = 2, shinTaper = 0.85, hoofSlope = 0.9 },
		hind = { thick = 0.82, depth = 0.95, lean = 10, hock = 8 } },
	neck = { len = 1.3, w = 1.1, d = 1.2, angle = 72, at = 0.2, taper = 0.75 },
	head = { w = 0.9, h = 0.85, len = 1.0, pitch = 14, up = 0.1, fwd = 0.3,
		muzzle = { w = 0.46, h = 0.44, len = 2.5, v = -0.25, sink = 0.1, taper = { 0.75, { 1, 0.75 } } } },
	tail = { len = 3.0, thick = 0.6, angle = 104, at = 0.3, segments = 3, curve = 12, taper = 0.75, color = "tailc" },
	add = { Body = body, Head = head, Tail = tail, ShinF = pawF, ShinB = pawB },
}
