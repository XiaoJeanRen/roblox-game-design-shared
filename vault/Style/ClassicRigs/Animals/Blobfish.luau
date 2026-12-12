-- Blobfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Saggy pale pink blob: a big wide head bigger than
-- the short body, a fat drooping nose hanging over a wide downturned mouth, small dark eyes, tiny fins.
local body = {
	-- sagging belly under the body
	{ "box", { 1.3, 0.4, 1.0 }, { 0, -0.7, 0.1 }, "sag", rel = "body" },
}
local head = {
	-- drooping nose on the skull front, hanging low
	{ "box", { 0.7, 0.6, 0.4 }, on = "skull", face = "front", uv = { 0, 0.07 }, sink = 0.1, color = "nose", name = "nose" },
	-- wide downturned mouth: a flat bar plus two corners dropping lower
	{ "box", { 1.0, 0.1, 0.14 }, on = "skull", face = "front", uv = { 0, -0.36 }, sink = 0.05, color = "mouth", name = "mouth" },
	{ "box", { 0.12, 0.24, 0.12 }, on = "skull", face = "front", uv = { 0.5, -0.45 }, sink = 0.04, color = "mouth" },
	{ "box", { 0.12, 0.24, 0.12 }, on = "skull", face = "front", uv = { -0.5, -0.45 }, sink = 0.04, color = "mouth" },
	-- small dark eyes high on the sides, with a pale glint
	{ "box", { 0.18, 0.18, 0.12 }, on = "skull", face = "right", uv = { 0.25, 0.3 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "right", uv = { 0.03, 0.03 }, color = "glint", mat = "smooth", mirror = true },
}
return {
	archetype = "Swimmer",
	name = "Blobfish",
	scale = 1.0,
	palette = { base = "C48B86", sag = "B57D78", nose = "AE716D", mouth = "6E3438", black = "15120F", glint = "E6E2D6" },
	body = { len = 1.4, w = 1.2, h = 1.0, float = 2.2 },
	head = { len = 1.2, w = 1.6, h = 1.4, up = -0.05,
		snout = { len = 0.1, w = 0.5, h = 0.2, v = -0.55, sink = 0.08 } },
	tail = { len = 0.5, w = 0.4, h = 0.4 },
	fluke = { span = 0.7, len = 0.4, t = 0.1, fork = 0, color = "sag" },
	fin = { len = 0.35, w = 0.25, t = 0.1, at = 0.3, v = -0.2, droop = 40, sweep = 20, color = "sag" },
	add = { Body = body, Head = head },
}
