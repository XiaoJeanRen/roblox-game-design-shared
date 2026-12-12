-- Angelfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Tall thin diamond of a body (the main box plus
-- a box turned 45 degrees about X), very tall dorsal and anal fins swept back (two blades each, black tips), two
-- long thread fins hanging below (the template fin pair, drooping almost straight down), silver with black bars.
local body = {
	-- diamond outline, a little thinner than the body box so no side planes are shared
	{ "box", { 0.52, 2.0, 2.0 }, { 0, 0, 0 }, "base", rel = "body", rot = { 45, 0, 0 } },
	-- tall swept dorsal (up and back) and anal fin (down and back): a long blade and a wider short one each
	{ "box", { 0.1, 2.4, 0.8 }, { 0, 1.8, 0.6 }, "fin", rel = "body", rot = { 32, 0, 0 } },
	{ "box", { 0.08, 1.5, 1.3 }, { 0, 1.25, 0.45 }, "fin", rel = "body", rot = { 32, 0, 0 } },
	{ "box", { 0.1, 2.4, 0.8 }, { 0, -1.8, 0.6 }, "fin", rel = "body", rot = { -32, 0, 0 } },
	{ "box", { 0.08, 1.5, 1.3 }, { 0, -1.25, 0.45 }, "fin", rel = "body", rot = { -32, 0, 0 } },
	-- black tips on the long blades
	{ "box", { 0.14, 0.5, 0.84 }, { 0, 2.6, 1.1 }, "black", rel = "body", rot = { 32, 0, 0 } },
	{ "box", { 0.14, 0.5, 0.84 }, { 0, -2.6, 1.1 }, "black", rel = "body", rot = { -32, 0, 0 } },
}
-- black vertical bars on both body sides (u = forward), kept inside the diamond outline
for _, b in { { 0.25, 1.7 }, { -0.55, 1.5 } } do
	table.insert(body, { "box", { 0.24, b[2], 0.14 }, on = "body", face = "right", uv = { b[1], 0 }, sink = 0.07, color = "black", mirror = true })
end
local head = {
	{ "box", { 0.22, 0.96, 0.14 }, on = "skull", face = "right", uv = { 0.1, 0 }, sink = 0.07, color = "black", name = "headbar", mirror = true },
	{ "box", { 0.36, 0.36, 0.12 }, on = "headbar", face = "right", uv = { 0, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.18, 0.18, 0.09 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", mirror = true },
	{ "box", { 0.26, 0.1, 0.09 }, on = "snout", face = "front", uv = { 0, -0.2 }, color = "black", mat = "smooth" },
}
local tail = {
	{ "box", { 0.48, 0.68, 0.14 }, { 0, 0, 0 }, "black", rel = "tail" },
}
return {
	archetype = "Swimmer",
	name = "Angelfish",
	scale = 0.85,
	palette = { base = "7C766A", fin = "B3AC9C", black = "15120F", eye = "C8962E" },
	body = { len = 1.6, w = 0.6, h = 1.9, float = 2.85 },
	head = { len = 0.8, w = 0.68, h = 0.9, up = 0.05,
		snout = { len = 0.25, w = 0.36, h = 0.3, v = -0.2, sink = 0.3 } },
	tail = { len = 0.5, w = 0.4, h = 0.6 },
	fluke = { span = 1.5, len = 0.9, t = 0.1, fork = 0, color = "fin" },
	fin = { len = 2.6, w = 0.12, t = 0.1, at = 0.25, v = -0.85, droop = 75, sweep = 12, color = "fin" },
	add = { Body = body, Head = head, Tail = tail },
}
