-- Salamander (shaped, 2026-11-28 rollout): fire salamander. Reads as itself by: glossy black body with bright
-- yellow blotches (back, flanks, gland patches behind the eyes, tail), a broad round flat head with bulging eyes
-- on top, short sprawled legs with four blunt rounded toes, and a long round tail thinning in three pieces.
-- Joints and ends: elbow / knee stand out beside the body (sprawl), lower leg down to a flat foot with blunt toes
-- (no claws: amphibian); no visible neck, the head sits straight on the shoulders; snout rounded, not pointed;
-- tail long, level, ending in a blunt point. Gait: sprawl walk (QuadrupedS).
local body, head, tail, toes = {}, {}, {}, {}

-- yellow blotches on the back: two staggered rows (v = forward on a top face)
local back = { { 0.45, 0.75 }, { -0.4, 0.45 }, { 0.38, 0.05 }, { -0.45, -0.3 }, { 0.4, -0.7 } }
for i, p in back do
	table.insert(body, { "box", { 0.5, 0.55 + (i % 2) * 0.15, 0.14 }, on = "body", face = "top", uv = p, sink = 0.07, color = "yellow" })
end
-- flank blotches (u = forward on side faces)
for _, u in { -0.55, 0.05, 0.6 } do
	table.insert(body, { "box", { 0.5, 0.3, 0.12 }, on = "body", face = "right", uv = { u, 0.15 }, sink = 0.06, color = "yellow", mirror = true })
end
-- dark grey belly
table.insert(body, { "box", { 1.0, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })

-- bulging eyes on the skull top corners, big glints
table.insert(head, { "box", { 0.46, 0.46, 0.36 }, on = "skull", face = "top", uv = { 0.6, 0.3 }, sink = 0.08, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "front", uv = { -0.3, 0.35 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- yellow gland patches behind the eyes and a blotch on the crown
table.insert(head, { "box", { 0.42, 0.5, 0.14 }, on = "skull", face = "top", uv = { 0.55, -0.5 }, sink = 0.07, color = "yellow", mirror = true })
table.insert(head, { "box", { 0.36, 0.3, 0.12 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.06, color = "yellow" })
-- wide smile line along the rounded snout front, nostrils
table.insert(head, { "box", { 1.0, 0.07, 0.12 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "mouth", mat = "smooth" })
table.insert(head, { "box", { 0.08, 0.08, 0.1 }, on = "muzzle", face = "front", uv = { 0.45, 0.35 }, sink = 0.06, color = "black", mat = "smooth", mirror = true })

-- tail: a yellow blotch on top of each piece near its base end (face "back" = up, v + = toward the body)
-- piece thickness at the base end: 0.62, 0.41, 0.28 (taper 0.3 over 3 pieces)
for _, r in { { "tail", 0.32, 0.25 }, { "tail2", 0.22, -0.25 }, { "tail3", 0.16, 0 } } do
	table.insert(tail, { "box", { r[2], 0.42, 0.12 }, on = r[1], face = "back", uv = { r[3], 0.45 }, sink = 0.08, color = "yellow" })
end

-- four short blunt toes, rounded (light taper)
for _, c in { { -0.7, 0.2 }, { -0.23, 0.26 }, { 0.23, 0.26 }, { 0.7, 0.2 } } do
	table.insert(toes, { "box", { 0.12, 0.12, c[2] }, on = "hoof", face = "front", uv = { c[1], -0.4 }, sink = 0.06, color = "toe",
		taper = { 0.75, { 1, 0.7 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Salamander",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "1C1A18", yellow = "F4C415", toe = "2E2B27", belly = "2E2B27", mouth = "4A4038", black = "0A0909", white = "FFFFFF", hoof = "2E2B27" },
	body = { len = 3.4, w = 1.5, h = 0.8, tuck = 0.9 },
	leg = { len = 0.45, thick = 0.4, depth = 0.44, hoofH = 0.2, out = 0.3, inset = 0.35, knee = true, kneeAt = 0.72,
		shape = { taper = 0.8, flare = 1.2, shoulder = 0.45, splay = 38, shinTaper = 1.1, hoofSlope = 0.6 },
		hind = { thick = 1.1, depth = 1.12, lean = 0, hock = 0 } },
	neck = { len = 0.6, w = 1.15, d = 0.66, angle = 92, at = 0.0, taper = 0.95 },
	head = { w = 1.65, h = 0.66, len = 1.05, pitch = 0, up = 0.12, fwd = 0.3,
		muzzle = { w = 1.35, h = 0.48, len = 0.4, v = -0.2, sink = 0.3, taper = { 0.8, { 1, 0.75 } } } },
	tail = { len = 3.0, thick = 0.62, angle = 96, at = 0.15, segments = 3, curve = 3, taper = 0.3 },
	add = { Body = body, Head = head, Tail = tail, ShinF = toes, ShinB = toes },
}
