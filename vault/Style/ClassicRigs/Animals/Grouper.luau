-- Grouper (v1, 2026-11-27): Swimmer template, side-to-side swim. Big fat heavy brown fish with pale blotches,
-- a huge wide mouth with thick pale lips (a wide jaw bone under a thick upper lip), small eyes, rounded fins.
local body = {}
local blotches = { { -0.7, 0.35 }, { -0.2, -0.3 }, { 0.3, 0.4 }, { 0.65, -0.25 }, { -0.75, -0.35 }, { 0.15, 0 } }
for i, p in blotches do
	table.insert(body, { "box", { 0.55, 0.5, 0.14 }, on = "body", face = "right", uv = { p[1], p[2] }, sink = (i % 2 == 0) and 0.07 or 0.08, color = "pale", mirror = true })
end
table.insert(body, { "box", { 0.16, 1.2, 0.45 }, on = "body", face = "bottom", uv = { 0, -0.45 }, sink = 0.05, color = "fin" })
local head = {
	-- thick upper lip across the whole front
	{ "box", { 1.9, 0.55, 0.75 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.1, color = "lip", name = "lip" },
	-- dark open mouth gap under the lip
	{ "box", { 1.6, 0.3, 0.3 }, on = "skull", face = "front", uv = { 0, -0.7 }, sink = 0.12, color = "mouth" },
	{ "box", { 0.45, 0.45, 0.14 }, on = "skull", face = "right", uv = { -0.3, 0.1 }, sink = 0.07, color = "pale", mirror = true },
	-- small eye high on the head
	{ "box", { 0.36, 0.36, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.5 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.2, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
}
local jaw = {
	{ "box", { 1.75, 0.45, 0.65 }, on = "jaw", face = "front", uv = { 0, 0 }, sink = 0.1, color = "lip" },
}
return {
	archetype = "Swimmer",
	name = "Grouper",
	scale = 1.1,
	palette = { base = "5E4632", pale = "C9B48E", lip = "D2BC98", fin = "4A3626", mouth = "2A1A12", eye = "E8C547", black = "0C0D0E", white = "FFFFFF" },
	body = { len = 4.2, w = 2.2, h = 2.6, float = 1.3 },
	head = { len = 1.5, w = 2.1, h = 2.3, up = 0.02, jaw = { len = 1.3, w = 1.95, h = 0.6, fwd = 0.2 } },
	tail = { len = 1.0, w = 1.2, h = 1.6 },
	fluke = { span = 2.0, len = 1.0, t = 0.2, fork = 0, color = "fin" },
	fin = { len = 0.9, w = 0.9, t = 0.14, at = 0.3, v = -0.25, droop = 25, sweep = 30, color = "fin" },
	dorsal = { h = 0.5, len = 3.2, t = 0.16, at = 0.5, shape = "box", color = "fin" },
	add = { Body = body, Head = head, Jaw = jaw },
}
