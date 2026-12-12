-- Gecko (v1, 2026-11-27, Opus batch): Quadruped template. Tiny bright green lizard with orange dots: a wide flat
-- head with huge bulging smooth golden eyes (black slit pupils) on its sides, a wide smiling mouth line, short
-- sprawled legs ending in wide pale toe pads, a pale belly and a fat tail that narrows in one step.
local body, head, tail, feet = {}, {}, {}, {}

table.insert(body, { "box", { 1.0, 2.1, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })
-- orange dots on the back, staggered rows (v = forward on a top face)
local row = 0
for v = -0.7, 0.71, 0.35 do
	row += 1
	local us = (row % 2 == 1) and { -0.55, 0.0, 0.55 } or { -0.28, 0.28 }
	for _, u in us do
		table.insert(body, { "box", { 0.24, 0.24, 0.12 }, on = "body", face = "top", uv = { u, v }, sink = 0.06, color = "dot" })
	end
end
table.insert(body, { "box", { 0.22, 0.22, 0.12 }, on = "body", face = "right", uv = { -0.3, 0.3 }, sink = 0.06, color = "dot", mirror = true })
table.insert(body, { "box", { 0.22, 0.22, 0.12 }, on = "body", face = "right", uv = { 0.35, 0.3 }, sink = 0.06, color = "dot", mirror = true })

-- huge bulging golden eyes on the head sides, high up
table.insert(head, { "box", { 0.62, 0.56, 0.26 }, on = "skull", face = "right", uv = { 0.25, 0.35 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.14, 0.46, 0.08 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", name = "pupil", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.6 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- wide smile line round the muzzle and two nostrils
table.insert(head, { "box", { 1.1, 0.07, 0.09 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, sink = 0.03, color = "black", mat = "smooth" })
table.insert(head, { "box", { 1.3, 0.07, 0.09 }, on = "skull", face = "right", uv = { 0.0, -0.55 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.1, 0.1, 0.1 }, on = "muzzle", face = "top", uv = { 0.5, 0.6 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- dots on the head top
table.insert(head, { "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "top", uv = { -0.3, -0.2 }, sink = 0.06, color = "dot" })
table.insert(head, { "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "top", uv = { 0.35, -0.5 }, sink = 0.06, color = "dot" })

-- fat tail: one narrower step beyond the far end (face "bottom" = far end), orange dots on top (face "back" = up)
table.insert(tail, { "box", { 0.5, 0.46, 1.0 }, on = "tail", face = "bottom", uv = { 0, 0.1 }, sink = 0.12, color = "base", name = "tip1" })
for _, u in { -0.5, 0.1 } do
	table.insert(tail, { "box", { 0.22, 0.22, 0.12 }, on = "tail", face = "back", uv = { (u > 0) and 0.3 or -0.3, u }, sink = 0.06, color = "dot" })
end

-- wide pale toe pads fanning out in front of each foot
for i, u in { -1, 0, 1 } do
	table.insert(feet, { "box", { 0.22, 0.1, 0.36 }, { u * 0.24, -0.04, -0.42 }, "pad", rel = "hoof", rot = { 0, -u * 22, 0 } })
end

return {
	archetype = "Quadruped",
	name = "Gecko",
	scale = 0.6,
	palette = { base = "2A9A30", belly = "C4DC7A", dot = "F07418", eye = "E6B020", pad = "D8EC9A", black = "100E0C", white = "FFFFFF", hoof = "2A9A30" },
	body = { len = 2.6, w = 1.6, h = 0.9 },
	leg = { len = 0.4, thick = 0.5, depth = 0.55, hoofH = 0.22, out = 0.45, inset = 0.25 },
	neck = { len = 0.7, w = 1.2, d = 0.8, angle = 92, at = 0.0 },
	head = { w = 1.75, h = 0.78, len = 1.3, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.3, h = 0.5, len = 0.35, v = -0.3, sink = 0.15 } },
	tail = { len = 1.6, thick = 0.78, angle = 96, at = 0.05 },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
		LegF = feet,
		LegB = feet,
	},
}
