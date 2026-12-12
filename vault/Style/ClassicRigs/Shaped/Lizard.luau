-- Lizard (shaped pilot, 2026-11-27): Animals/Lizard.luau with the shaping pass. Quadruped template, sprawling.
-- Species notes: legs stand out sideways (thigh out and down to an elbow beside the body, short lower leg, foot
-- flat on the ground with splayed pointed toes); low flat body; short neck as wide as the head base, head
-- carried low and level, snout narrowing and sloping to the nose; long tail in pieces thinning to a point with dark
-- rings; orange back crest; big yellow side eyes with slit pupils. Gait: sprawl walk (QuadrupedS).
local body, head, tail, toes = {}, {}, {}, {}

-- back crest: one centre row of spaced 45-degree boxes (v positive = forward on a top face)
for i = 0, 4 do
	table.insert(body, { "box", { 0.14, 0.34, 0.34 }, on = "body", face = "top", uv = { 0, 0.75 - i * 0.36 }, sink = 0.17, rot = { 45, 0, 0 }, color = "crest" })
end
table.insert(body, { "box", { 1.2, 2.7, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })
-- dark side stripe along each flank
table.insert(body, { "box", { 2.6, 0.2, 0.12 }, on = "body", face = "right", uv = { 0, 0.35 }, sink = 0.06, color = "dark", mirror = true })

-- big eyes on the head sides (u = forward on side faces), slit pupils
table.insert(head, { "box", { 0.5, 0.48, 0.22 }, on = "skull", face = "right", uv = { 0.15, 0.3 }, sink = 0.06, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.12, 0.4, 0.1 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- smile line and nostrils: sunk deeper, the muzzle sides and top slope in toward the nose
table.insert(head, { "box", { 0.45, 0.07, 0.14 }, on = "muzzle", face = "right", uv = { -0.15, -0.4 }, sink = 0.1, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.12, 0.12, 0.2 }, on = "muzzle", face = "top", uv = { 0.35, 0.55 }, sink = 0.17, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.12, 0.28, 0.28 }, on = "skull", face = "top", uv = { 0, -0.45 }, sink = 0.14, rot = { 45, 0, 0 }, color = "crest" })

-- tail: a dark ring around the middle of every piece (sizes follow the template taper: 0.75 -> 0.22 over 3 pieces)
for _, r in { { "tail", 0.69 }, { "tail2", 0.47 }, { "tail3", 0.33 } } do
	table.insert(tail, { "box", { r[2], 0.2, r[2] }, { 0, 0, 0 }, "dark", rel = r[1] })
end

-- splayed pointed toes, the middle one longest
for _, c in { { -0.65, 0.26 }, { 0, 0.34 }, { 0.65, 0.26 } } do
	table.insert(toes, { "box", { 0.13, 0.13, c[2] }, on = "hoof", face = "front", uv = { c[1], -0.4 }, sink = 0.08, color = "toe",
		taper = { 0.35, { 1, 0.35 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Lizard",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "3E9E2A", dark = "1D5016", belly = "D6D86C", crest = "E8901C", eye = "F2D23A", black = "121212", toe = "2E7A20", hoof = "2E7A20" },
	body = { len = 3.2, w = 1.7, h = 0.95 },
	leg = { len = 0.55, thick = 0.48, depth = 0.52, hoofH = 0.22, out = 0.25, inset = 0.35, color = "toe", knee = true, kneeAt = 0.72,
		shape = { taper = 0.78, flare = 1.2, shoulder = 0.45, splay = 40, shinTaper = 1.1, hoofSlope = 0.6 },
		hind = { thick = 1.1, depth = 1.15, lean = 0, hock = 0 } },
	neck = { len = 0.8, w = 1.0, d = 0.75, angle = 90, at = 0.02, taper = 0.95 },
	head = { w = 1.4, h = 0.9, len = 1.15, pitch = 0, up = 0.1, fwd = 0.3,
		muzzle = { w = 1.0, h = 0.5, len = 0.6, v = -0.25, sink = 0.2, taper = { 0.75, { 1, 0.7 } } } },
	tail = { len = 3.6, thick = 0.75, angle = 96, at = 0.15, segments = 3, curve = 3, taper = 0.3 },
	add = { Body = body, Head = head, Tail = tail, ShinF = toes, ShinB = toes },
}
