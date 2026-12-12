-- Lizard (v1, 2026-11-27, Opus batch): Quadruped template. Bright green gecko / iguana: low flat body on short legs
-- set wide outside the body, yellow belly, an orange back crest of spaced triangles, big yellow eyes with slit
-- pupils on the head sides, splayed toes, and a long tail stepping down in three boxes with dark rings.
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
-- smile line, nostrils, crest start on the head
table.insert(head, { "box", { 0.5, 0.07, 0.09 }, on = "muzzle", face = "right", uv = { 0, -0.4 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.12, 0.12, 0.1 }, on = "muzzle", face = "top", uv = { 0.4, 0.75 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.12, 0.28, 0.28 }, on = "skull", face = "top", uv = { 0, -0.45 }, sink = 0.14, rot = { 45, 0, 0 }, color = "crest" })

-- tail: main box (rings around it), then two narrower steps beyond its far end (face "bottom" = far end)
for _, y in { -0.4, 0.3 } do
	table.insert(tail, { "box", { 0.82, 0.22, 0.82 }, { 0, y, 0 }, "dark", rel = "tail" })
end
table.insert(tail, { "box", { 0.52, 0.5, 1.3 }, on = "tail", face = "bottom", uv = { 0, 0.15 }, sink = 0.12, color = "base", name = "tip1" })
table.insert(tail, { "box", { 0.3, 0.3, 1.1 }, on = "tip1", face = "bottom", uv = { 0, 0.1 }, sink = 0.1, color = "base", name = "tip2" })
table.insert(tail, { "box", { 0.58, 0.56, 0.22 }, { 0, 0, 0 }, "dark", rel = "tip1" })
table.insert(tail, { "box", { 0.36, 0.36, 0.2 }, { 0, 0, 0 }, "dark", rel = "tip2" })

-- splayed toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(toes, { "box", { 0.13, 0.12, 0.26 }, on = "hoof", face = "front", uv = { u, -0.4 }, sink = 0.04, color = "toe" })
end

return {
	archetype = "Quadruped",
	name = "Lizard",
	scale = 0.85,
	palette = { base = "3E9E2A", dark = "1D5016", belly = "D6D86C", crest = "E8901C", eye = "F2D23A", black = "121212", toe = "2E7A20", hoof = "2E7A20" },
	body = { len = 3.2, w = 1.7, h = 0.95 },
	leg = { len = 0.45, thick = 0.45, depth = 0.5, hoofH = 0.22, out = 0.6, inset = 0.3, color = "toe" },
	neck = { len = 0.8, w = 1.1, d = 0.8, angle = 92, at = 0.05 },
	head = { w = 1.4, h = 0.9, len = 1.15, pitch = 0, up = 0.12, fwd = 0.3,
		muzzle = { w = 1.0, h = 0.5, len = 0.6, v = -0.25, sink = 0.2 } },
	tail = { len = 1.7, thick = 0.75, angle = 95, at = 0.2 },
	add = { Body = body, Head = head, Tail = tail, LegF = toes, LegB = toes },
}
