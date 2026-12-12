-- Diplocaulus (shaped, 2026-11-28 rollout): Permian amphibian. Reads as itself by: a very wide flat boomerang head
-- (two horn wings off the skull sides, each tapering to a point swept back), small eyes close together on top, a
-- low flat olive body with dark spots on tiny sprawled legs, and a long tail thinning in three pieces with a low
-- fin ridge.
-- Joints and ends: tiny sprawled legs, elbow / knee beside the body, small flat feet with four blunt toes (no
-- claws); no neck; snout blunt and rounded; boomerang horns end in points; tail tip pointed.
-- Gait: sprawl walk (QuadrupedS).
local body, head, tail, toes = {}, {}, {}, {}

-- dark spots on the back, staggered
local back = { { 0.45, 0.7 }, { -0.4, 0.4 }, { 0.35, 0.0 }, { -0.45, -0.35 }, { 0.4, -0.72 } }
for i, p in back do
	table.insert(body, { "box", { 0.32, 0.3 + (i % 2) * 0.1, 0.12 }, on = "body", face = "top", uv = p, sink = 0.06, color = "spot" })
end
for _, u in { -0.55, 0.1, 0.6 } do
	table.insert(body, { "box", { 0.3, 0.22, 0.11 }, on = "body", face = "right", uv = { u, 0.2 }, sink = 0.05, color = "spot", mirror = true })
end
table.insert(body, { "box", { 1.0, 2.9, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })

-- boomerang horns: a flat plate off each skull side, its outer end tapered thin and cut back to a point at the
-- rear corner (taper axis x: y = {bottom, top}, z = {front, back}); written per side, a side taper does not mirror
for _, s in { { "right", "x", 1 }, { "left", "-x", -1 } } do
	local nm = "horn" .. s[1]
	table.insert(head, { "box", { 1.4, 0.36, 2.1 }, on = "skull", face = s[1], uv = { -0.3, -0.1 }, sink = 0.2, color = "base", name = nm,
		rot = { 0, -30 * s[3], 0 }, taper = { 0.45, { 0.05, 0.45 }, axis = s[2] } })
	table.insert(head, { "box", { 0.32, 0.3, 0.1 }, on = nm, face = "top", uv = { 0, 0.1 }, sink = 0.04, color = "spot" })
end
-- small eyes on the skull top, close together near the front: pale patch, then pupil
table.insert(head, { "box", { 0.34, 0.34, 0.16 }, on = "skull", face = "top", uv = { 0.35, 0.45 }, sink = 0.06, color = "patch", mat = "smooth", name = "eyepatch", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.2 }, on = "eyepatch", face = "top", uv = { 0, 0 }, sink = 0.08, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "top", uv = { -0.3, 0.3 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- smile on the snout front, a spot on the crown
table.insert(head, { "box", { 0.85, 0.07, 0.12 }, on = "muzzle", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "mouth", mat = "smooth" })
table.insert(head, { "box", { 0.34, 0.3, 0.12 }, on = "skull", face = "top", uv = { 0, -0.4 }, sink = 0.06, color = "spot" })

-- tail: spots and a low fin ridge on top of each piece (face "back" = up, v + = toward the body)
-- piece thickness at the base end: 0.55, 0.37, 0.25 (taper 0.3 over 3 pieces)
for _, r in { { "tail", 0.12 }, { "tail2", 0.1 }, { "tail3", 0.08 } } do
	table.insert(tail, { "box", { r[2], 0.9, 0.16 }, on = r[1], face = "back", uv = { 0, 0.05 }, sink = 0.06, color = "fin",
		taper = { 1, 0.4, axis = "z" } })
end
for _, r in { { "tail", 0.2, 0.45 }, { "tail2", 0.14, 0.4 } } do
	table.insert(tail, { "box", { r[2], 0.22, 0.11 }, on = r[1], face = "right", uv = { r[3], 0 }, sink = 0.07, color = "spot", mirror = true })
end

for _, c in { { -0.7, 0.16 }, { -0.23, 0.2 }, { 0.23, 0.2 }, { 0.7, 0.16 } } do
	table.insert(toes, { "box", { 0.1, 0.1, c[2] }, on = "hoof", face = "front", uv = { c[1], -0.4 }, sink = 0.05, color = "toe",
		taper = { 0.75, { 1, 0.7 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Diplocaulus",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "4E5A26", spot = "232814", fin = "3E4820", belly = "8A8A58", toe = "6E6A44", mouth = "1E2210", black = "0A0909", white = "FFFFFF", patch = "C8C090", hoof = "3E4820" },
	body = { len = 3.6, w = 1.5, h = 0.7, tuck = 0.9 },
	leg = { len = 0.38, thick = 0.34, depth = 0.38, hoofH = 0.18, out = 0.3, inset = 0.35, knee = true, kneeAt = 0.72,
		shape = { taper = 0.8, flare = 1.2, shoulder = 0.45, splay = 38, shinTaper = 1.05, hoofSlope = 0.6 },
		hind = { thick = 1.1, depth = 1.12, lean = 0, hock = 0 } },
	neck = { len = 0.55, w = 1.1, d = 0.58, angle = 92, at = 0.0, taper = 0.95 },
	head = { w = 1.4, h = 0.5, len = 1.2, pitch = 0, up = 0.15, fwd = 0.3,
		muzzle = { w = 1.1, h = 0.36, len = 0.3, v = -0.1, sink = 0.3, taper = { 0.8, { 1, 0.8 } } } },
	tail = { len = 2.9, thick = 0.55, angle = 95, at = 0.25, segments = 3, curve = 2, taper = 0.3 },
	add = { Body = body, Head = head, Tail = tail, ShinF = toes, ShinB = toes },
}
