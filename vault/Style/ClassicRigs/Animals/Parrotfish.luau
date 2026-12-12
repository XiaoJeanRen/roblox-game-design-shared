-- Parrotfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Chunky deep turquoise body covered in large
-- square scales (darker scale lines) with pink and yellow patches, a blunt rounded head (a forehead block on the
-- skull front), a hard smooth white parrot beak in two halves, orange eye, pink fins and a square (one-plate) tail.
local body = {}
for _, u in { -0.6, -0.2, 0.2, 0.6 } do -- vertical scale lines
	table.insert(body, { "box", { 0.08, 1.7, 0.18 }, on = "body", face = "right", uv = { u, 0 }, sink = 0.09, color = "line", mirror = true })
end
-- pink and yellow patches between the scale lines
local patches = { { -0.8, 0.4, "pink" }, { -0.4, -0.35, "yellow" }, { 0, 0.4, "yellow" }, { 0.4, -0.35, "pink" }, { 0.4, 0.4, "pink" }, { -0.4, 0.4, "pink" }, { 0, -0.35, "pink" } }
for _, p in patches do
	table.insert(body, { "box", { 0.45, 0.6, 0.14 }, on = "body", face = "right", uv = { p[1], p[2] }, sink = 0.07, color = p[3], mirror = true })
end
-- anal fin
table.insert(body, { "box", { 0.14, 1.6, 0.4 }, on = "body", face = "bottom", uv = { 0, -0.4 }, sink = 0.05, color = "pink" })
local head = {
	-- blunt rounded forehead
	{ "box", { 1.1, 0.9, 0.3 }, on = "skull", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "base", name = "brow" },
	-- parrot beak: upper and lower halves, smooth white
	{ "box", { 0.8, 0.34, 0.5 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.08, color = "beak", mat = "smooth", name = "beak" },
	{ "box", { 0.7, 0.26, 0.4 }, on = "skull", face = "front", uv = { 0, -0.72 }, sink = 0.1, color = "beak", mat = "smooth" },
	-- pink cheek patch
	{ "box", { 0.5, 0.4, 0.14 }, on = "skull", face = "right", uv = { 0.3, -0.45 }, sink = 0.07, color = "pink", mirror = true },
	-- orange eye with black pupil
	{ "box", { 0.42, 0.42, 0.12 }, on = "skull", face = "right", uv = { 0.25, 0.4 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.24, 0.24, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
}
return {
	archetype = "Swimmer",
	name = "Parrotfish",
	scale = 0.9,
	palette = { base = "1FB5A8", line = "0E6E68", pink = "F27AAE", yellow = "F4D23C", beak = "F6F3EA", eye = "F59A2A", black = "0C0D0E", white = "FFFFFF" },
	body = { len = 3.4, w = 1.4, h = 2.2, float = 1.4 },
	head = { len = 1.1, w = 1.3, h = 1.8, up = 0 },
	tail = { len = 0.9, w = 0.9, h = 1.3 },
	fluke = { span = 2.1, len = 0.8, t = 0.16, fork = 0, color = "pink" },
	fin = { len = 0.8, w = 0.6, t = 0.12, at = 0.35, v = -0.2, droop = 25, sweep = 35, color = "pink" },
	dorsal = { h = 0.4, len = 2.8, t = 0.14, at = 0.5, shape = "box", color = "pink" },
	add = { Body = body, Head = head },
}
