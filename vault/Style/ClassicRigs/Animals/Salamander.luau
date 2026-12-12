-- Salamander (v1, 2026-11-27, Opus batch): Quadruped template. Fire salamander: low smooth glossy-black body with
-- rounded (bevelled) boxes, bright yellow blotches scattered by loop over the back, flanks, head and tail, a broad
-- round flat head with bulging black eyes, short legs set wide, and a long round tail stepping down to a point.
local body, head, tail = {}, {}, {}

-- yellow blotches on the back: two staggered rows (v = forward on a top face)
local back = { { 0.45, 0.75 }, { -0.4, 0.45 }, { 0.38, 0.05 }, { -0.45, -0.3 }, { 0.4, -0.7 } }
for i, p in back do
	table.insert(body, { "box", { 0.5, 0.55 + (i % 2) * 0.15, 0.14 }, on = "body", face = "top", uv = p, sink = 0.07, color = "yellow" })
end
-- flank blotches (u = forward on side faces)
for _, u in { -0.6, 0.05, 0.6 } do
	table.insert(body, { "box", { 0.5, 0.3, 0.12 }, on = "body", face = "right", uv = { u, 0.05 }, sink = 0.06, color = "yellow", mirror = true })
end

-- bulging eyes on the skull top corners, big glints
table.insert(head, { "box", { 0.5, 0.5, 0.38 }, on = "skull", face = "top", uv = { 0.6, 0.3 }, sink = 0.08, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "front", uv = { -0.3, 0.35 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- yellow gland patches behind the eyes and a blotch on the snout
table.insert(head, { "box", { 0.42, 0.5, 0.14 }, on = "skull", face = "top", uv = { 0.55, -0.5 }, sink = 0.07, color = "yellow", mirror = true })
table.insert(head, { "box", { 0.4, 0.3, 0.12 }, on = "skull", face = "top", uv = { 0, 0.55 }, sink = 0.06, color = "yellow" })
-- wide smile line on the front
table.insert(head, { "box", { 1.1, 0.07, 0.09 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.03, color = "mouth", mat = "smooth" })

-- tail: two narrower steps beyond the far end (face "bottom" = far end), blotches on top (face "back" = up)
table.insert(tail, { "box", { 0.44, 0.44, 1.1 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.12, color = "base", name = "tip1" })
table.insert(tail, { "box", { 0.26, 0.26, 0.8 }, on = "tip1", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "base", name = "tip2" })
for _, p in { { 0.3, 0.5 }, { -0.3, -0.2 } } do
	table.insert(tail, { "box", { 0.26, 0.5, 0.12 }, on = "tail", face = "back", uv = p, sink = 0.06, color = "yellow" })
end
table.insert(tail, { "box", { 0.22, 0.4, 0.12 }, on = "tip1", face = "back", uv = { 0.1, 0 }, sink = 0.06, color = "yellow" })

-- short toes, yellow tips on the front feet
local toes = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(toes, { "box", { 0.12, 0.12, 0.24 }, on = "hoof", face = "front", uv = { u, -0.4 }, sink = 0.04, color = "toe" })
end

return {
	archetype = "Quadruped",
	name = "Salamander",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "1C1A18", yellow = "F4C415", toe = "3A3630", mouth = "4A4038", black = "0A0909", white = "FFFFFF", hoof = "2A2724" },
	body = { len = 3.4, w = 1.5, h = 0.8 },
	leg = { len = 0.4, thick = 0.42, depth = 0.46, hoofH = 0.2, out = 0.55, inset = 0.3 },
	neck = { len = 0.7, w = 1.1, d = 0.7, angle = 92, at = 0.0 },
	head = { w = 1.65, h = 0.7, len = 1.15, pitch = 0, up = 0.15, fwd = 0.3 },
	tail = { len = 1.6, thick = 0.62, angle = 95, at = 0.1 },
	add = { Body = body, Head = head, Tail = tail, LegF = toes, LegB = toes },
}
