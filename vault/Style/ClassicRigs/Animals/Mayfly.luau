-- Mayfly (v1, 2026-11-27): Flyer template. Slender pale body with a tan thorax and brown abdomen bands, small head
-- with big dark side eyes, two large upright triangular pale wings (wedges standing on a short wing root plate,
-- dark leading-edge and cross veins) with a small hind wing behind each, three very long thin tail threads.
-- Wing root plate: span 0.5, chord 1.2, t 0.12; everything below is placed relative to its centre.
local wing = {
	-- big fore wing: upright wedge, vertical leading edge at the front, sloping back edge
	{ "wedge", { 0.1, 2.4, 1.6 }, { 0, 1.21, 0 }, "wing", rel = "wing", rot = { 0, 180, 0 }, mat = "smooth" },
	{ "box", { 0.16, 2.4, 0.12 }, { 0, 1.21, -0.76 }, "vein", rel = "wing", mat = "smooth" },
	{ "box", { 0.14, 0.08, 0.9 }, { 0, 0.97, -0.33 }, "vein", rel = "wing", mat = "smooth" },
	-- small hind wing
	{ "wedge", { 0.1, 1.0, 0.9 }, { 0, 0.51, 0.95 }, "wing", rel = "wing", rot = { 0, 180, 0 }, mat = "smooth" },
}

local body = {
	-- tan thorax at the front, brown bands round the abdomen
	{ "box", { 0.86, 0.86, 0.8 }, { 0, 0, -0.85 }, "tan", rel = "body" },
}
for _, z in { 0.2, 0.6, 1.0 } do
	table.insert(body, { "box", { 0.78, 0.78, 0.12 }, { 0, 0, z }, "band", rel = "body" })
end

local tail = {}
for _, t in { { x = -0.39, r = -15 }, { x = 0, r = 0 }, { x = 0.39, r = 15 } } do
	table.insert(tail, { "box", { 0.08, 0.08, 3.0 }, { t.x, 0.04, 1.75 }, "band", rel = "tail", rot = { 0, t.r, 0 }, mat = "smooth" })
end

return {
	archetype = "Flyer",
	name = "Mayfly",
	scale = 0.8,
	palette = { base = "E6D9A8", tan = "B8955A", band = "7E5E36", wing = "D2E2EA", vein = "4A4036", black = "141210", white = "FAF8F0" },
	body = { len = 2.6, w = 0.7, h = 0.7, float = 3.0 },
	head = { len = 0.6, w = 0.8, h = 0.7, up = 0.1, color = "tan" },
	wing = { span = 0.5, chord = 1.2, t = 0.12, at = 0.3, v = 0.7, color = "tan" },
	tail = { len = 0.6, w = 0.4, t = 0.3, up = 0.0 },
	feet = { len = 0.6, t = 0.08, color = "tan", at = 0.3 },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.4, 0.4, 0.15 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Wing = wing,
		Tail = tail,
	},
}
