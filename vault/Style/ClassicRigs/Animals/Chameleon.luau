-- Chameleon (v1, 2026-11-27, Opus batch): Quadruped template. Bright green, tall and narrow body with a back
-- crest of spaced triangles, a yellow stripe low along each side and blue bands above it, a head casque pointing
-- back and up, big turret eyes on the head sides (stacked boxes with a black pupil), thin legs with grasping
-- toes, and a tail curled into a square spiral of chained boxes under its end.
local body, head, tail, toes = {}, {}, {}, {}

-- back crest: spaced triangles along the body top (v = forward on a top face)
for i = 0, 4 do
	table.insert(body, { "box", { 0.12, 0.38, 0.38 }, on = "body", face = "top", uv = { 0, 0.8 - i * 0.4 }, sink = 0.19, rot = { 45, 0, 0 }, color = "dark" })
end
-- side markings: yellow stripe low, blue bands above it (u = forward on side faces)
table.insert(body, { "box", { 2.2, 0.22, 0.14 }, on = "body", face = "right", uv = { 0, -0.35 }, sink = 0.07, color = "yellow", mirror = true })
for _, u in { -0.5, 0, 0.5 } do
	table.insert(body, { "box", { 0.26, 0.7, 0.14 }, on = "body", face = "right", uv = { u, 0.3 }, sink = 0.07, color = "blue", mirror = true })
end

-- casque: a long box on the skull top, tilted so it points back and up
table.insert(head, { "box", { 0.42, 0.4, 1.35 }, { 0, 0.55, 0.5 }, "base", rel = "skull", rot = { -35, 0, 0 }, name = "casque" })
table.insert(head, { "box", { 0.5, 0.12, 0.6 }, { 0, -0.1, 0.1 }, "yellow", rel = "casque" })
-- turret eyes: three stacked boxes on each head side, black pupil at the tip
table.insert(head, { "box", { 0.6, 0.6, 0.22 }, on = "skull", face = "right", uv = { 0.2, 0.2 }, sink = 0.05, color = "light", name = "eye1", mirror = true })
table.insert(head, { "box", { 0.44, 0.44, 0.18 }, on = "eye1", face = "right", uv = { 0, 0 }, sink = 0.04, color = "yellow", name = "eye2", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.1 }, on = "eye2", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- mouth line
table.insert(head, { "box", { 0.6, 0.07, 0.09 }, on = "muzzle", face = "right", uv = { -0.2, -0.3 }, sink = 0.03, color = "dark", mat = "smooth", mirror = true })

-- tail spiral (level tail: local y runs toward the body, local z is up; tail spans y -0.8..0.8)
table.insert(tail, { "box", { 0.4, 0.42, 1.42 }, { 0, -0.99, -0.5 }, "base", rel = "tail", name = "sA" })
table.insert(tail, { "box", { 0.38, 1.0, 0.4 }, { 0, -0.7, -1.0 }, "base", rel = "tail", name = "sB" })
table.insert(tail, { "box", { 0.36, 0.38, 0.62 }, { 0, -0.39, -0.7 }, "base", rel = "tail", name = "sC" })
table.insert(tail, { "box", { 0.32, 0.34, 0.3 }, { 0, -0.62, -0.55 }, "base", rel = "tail", name = "sD" })
-- yellow bands on the tail and spiral
table.insert(tail, { "box", { 0.5, 0.18, 0.52 }, { 0, 0.2, 0 }, "yellow", rel = "tail" })
table.insert(tail, { "box", { 0.48, 0.2, 0.5 }, { 0, 0, 0 }, "blue", rel = "sA" })
table.insert(tail, { "box", { 0.46, 0.2, 0.48 }, { 0, 0, 0 }, "yellow", rel = "sB" })

-- grasping toes: two pads, front and back
for _, side in { "front", "back" } do
	table.insert(toes, { "box", { 0.34, 0.12, 0.16 }, on = "hoof", face = side, uv = { 0, -0.3 }, sink = 0.04, color = "dark" })
end

return {
	archetype = "Quadruped",
	name = "Chameleon",
	scale = 0.8,
	palette = { base = "3FA82A", light = "2A7A1C", dark = "1C4A14", yellow = "F2D02A", blue = "2A6ED8", black = "121212", hoof = "2E7A20" },
	body = { len = 2.6, w = 1.1, h = 1.95 },
	leg = { len = 0.9, thick = 0.32, depth = 0.36, hoofH = 0.2, out = 0.12, inset = 0.25, color = "base" },
	neck = { len = 0.7, w = 0.9, d = 0.8, angle = 85, at = 0.15 },
	head = { w = 1.25, h = 1.15, len = 1.2, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.7, h = 0.55, len = 0.4, v = -0.3, sink = 0.2 } },
	tail = { len = 1.6, thick = 0.42, angle = 90, at = 0.1 },
	add = { Body = body, Head = head, Tail = tail, LegF = toes, LegB = toes },
}
