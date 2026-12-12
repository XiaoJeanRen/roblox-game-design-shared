-- Opossum (v1, 2026-11-27, Opus batch): Quadruped template. Grey scruffy body (pale guard-hair tufts poking out of
-- the back), a long white pointed face with a pink nose, black round ears, dark legs with pink toes and a long
-- bare pink tail that tapers in steps.
local body, head, tail, toes = {}, {}, {}, {}

-- scruffy back: staggered pale tufts (thin boxes turned 45 degrees, half sunk) in two rows
for i, v in { -0.6, -0.25, 0.1, 0.45, 0.8 } do
	local u = (i % 2 == 0) and 0.35 or -0.35
	table.insert(body, { "box", { 0.4, 0.3, 0.3 }, on = "body", face = "top", uv = { u, v }, sink = 0.15, rot = { 45, 0, 0 }, color = "frost" })
end
-- shaggy fringe along the lower sides
table.insert(body, { "box", { 2.6, 0.3, 0.14 }, on = "body", face = "right", uv = { 0, -0.7 }, sink = 0.07, color = "frost", mirror = true })

-- face: grey stripe up the forehead, eyes, pink nose, black round ears
table.insert(head, { "box", { 0.3, 0.5, 0.14 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.07, color = "base" })
table.insert(head, { "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.34, 0.26, 0.4 }, on = "muzzle", face = "front", uv = { 0, -0.05 }, sink = 0.1, color = "white", name = "snout" })
table.insert(head, { "box", { 0.28, 0.2, 0.12 }, on = "snout", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "pink", mat = "smooth" })
table.insert(head, { "box", { 0.46, 0.42, 0.42 }, on = "skull", face = "top", uv = { 0.55, -0.55 }, sink = 0.06, color = "black", mat = "smooth", mirror = true })

-- bare tail tapering to a point (face "bottom" = far end)
table.insert(tail, { "box", { 0.26, 0.26, 1.0 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "pink", name = "tip1" })
table.insert(tail, { "box", { 0.17, 0.17, 0.6 }, on = "tip1", face = "bottom", uv = { 0, 0 }, sink = 0.08, color = "pink" })

-- pink toes on the dark feet
table.insert(toes, { "box", { 0.5, 0.14, 0.18 }, on = "hoof", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "pink" })

return {
	archetype = "Quadruped",
	name = "Opossum",
	scale = 0.85,
	palette = { base = "4A433D", frost = "B8B0A6", white = "F4F0EA", black = "141212", pink = "E9A6AC", dark = "262120", hoof = "262120" },
	body = { len = 3.6, w = 1.8, h = 1.5 },
	leg = { len = 0.8, thick = 0.55, depth = 0.6, hoofH = 0.25, out = 0.08, inset = 0.25, color = "dark" },
	neck = { len = 1.0, w = 1.2, d = 1.1, angle = 70, at = 0.15, color = "white" },
	head = { w = 1.3, h = 1.0, len = 1.0, pitch = 8, up = 0.15, fwd = 0.3, color = "white",
		muzzle = { w = 0.62, h = 0.5, len = 0.9, v = -0.3, sink = 0.15, color = "white" } },
	tail = { len = 1.8, thick = 0.36, angle = 95, at = 0.3, color = "pink" },
	add = { Body = body, Head = head, Tail = tail, LegF = toes, LegB = toes },
}
