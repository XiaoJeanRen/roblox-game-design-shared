-- Lystrosaurus (shaped, 2026-11-28 rollout): squat pig-sized dicynodont. Reads as itself by: a wide deep barrel
-- body, a short deep head with a blunt smooth turtle beak that hooks down at the tip, two ivory tusks hanging
-- straight down from the upper jaw, eyes and nostrils set high, and a stub tail; dull pinkish-tan with brown
-- blotches.
-- Joints and ends: stout legs, front ones sprawled more than the hind (the template splays both alike: splay is
-- kept small), elbow / knee a little out from the body, broad feet with four blunt dark claws; very short neck,
-- head held low; beak ends in a downward hook; tail a short point.
-- Gait: sprawl walk (QuadrupedS).
local body, head, claws = {}, {}, {}

for _, uv in { { 0.45, 0.3 }, { -0.1, 0.45 }, { -0.55, 0.1 }, { 0.15, -0.15 }, { -0.45, -0.25 } } do
	table.insert(body, { "box", { 0.55, 0.4, 0.14 }, on = "body", face = "right", uv = uv, sink = 0.07, color = "blotch", mirror = true })
end
for _, uv in { { 0.5, 0.3 }, { -0.3, -0.1 }, { 0.1, -0.6 } } do
	table.insert(body, { "box", { 0.5, 0.45, 0.14 }, on = "body", face = "top", uv = uv, sink = 0.07, color = "blotch" })
end
table.insert(body, { "box", { 1.6, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "belly" })

-- beak: a blunt smooth block on the lower skull front, its top sloping down to the tip, a hook hanging from the
-- tip's lower edge (unrotated tapered piece) and a smaller lower beak set back under it
table.insert(head, { "box", { 1.05, 0.75, 0.6 }, on = "skull", face = "front", uv = { 0, -0.4 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.8, { 1, 0.6 }, axis = "-z" } })
table.insert(head, { "box", { 0.62, 0.3, 0.2 }, on = "beak", face = "bottom", uv = { 0, 0.72 }, sink = 0.04, color = "beak", mat = "smooth",
	taper = { 0.7, { 1, 0.3 }, axis = "-y" } })
table.insert(head, { "box", { 0.8, 0.26, 0.35 }, on = "skull", face = "bottom", uv = { 0, 0.82 }, sink = 0.06, color = "beak", mat = "smooth" })
-- tusks hanging straight down from the upper jaw, beside the beak, pointed
table.insert(head, { "box", { 0.24, 0.24, 0.62 }, on = "skull", face = "bottom", uv = { 0.72, 0.6 }, sink = 0.1, color = "tusk", mat = "smooth", mirror = true,
	taper = { 0.45, 0.45, axis = "-y" } })
-- eyes high on the skull sides, nostrils high on the front above the beak
table.insert(head, { "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.12, 0.12, 0.1 }, on = "skull", face = "front", uv = { 0.35, 0.45 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.4, 0.35, 0.14 }, on = "skull", face = "top", uv = { 0.3, -0.4 }, sink = 0.07, color = "blotch" })

for _, c in { { -0.7, 0.2 }, { -0.23, 0.24 }, { 0.23, 0.24 }, { 0.7, 0.2 } } do
	table.insert(claws, { "box", { 0.14, 0.14, c[2] }, on = "hoof", face = "front", uv = { c[1], -0.25 }, sink = 0.08, color = "claw", mat = "smooth",
		taper = { 0.5, { 1, 0.45 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Lystrosaurus",
	scale = 0.9,
	bevel = 0.14,
	palette = { base = "8A6655", blotch = "4E3426", belly = "A88672", beak = "4A3E34", tusk = "D6CAAE", claw = "3A2E24", black = "120E0A", white = "FFFFFF", hoof = "4A3A30" },
	body = { len = 3.3, w = 2.5, h = 1.7, tuck = 0.82 },
	leg = { len = 0.85, thick = 0.72, depth = 0.8, hoofH = 0.3, out = 0.2, inset = 0.35, knee = true, kneeAt = 0.62,
		shape = { taper = 0.75, flare = 1.3, shoulder = 0.45, splay = 22, shinTaper = 0.95, hoofSlope = 0.65 },
		hind = { thick = 1.08, depth = 1.12, lean = 0, hock = 0 } },
	neck = { len = 0.8, w = 1.45, d = 1.25, angle = 78, at = 0.15, taper = 0.9 },
	head = { w = 1.6, h = 1.35, len = 1.25, pitch = 12, up = 0.2, fwd = 0.3 },
	tail = { len = 0.7, thick = 0.5, angle = 70, at = 0.3, segments = 2, curve = 10, taper = 0.4 },
	add = { Body = body, Head = head, ShinF = claws, ShinB = claws },
}
