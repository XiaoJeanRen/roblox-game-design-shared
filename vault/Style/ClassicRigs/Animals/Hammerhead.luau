-- Hammerhead (v1, 2026-11-27): Swimmer template, side-to-side swim. Slim grey-brown shark with a very wide flat
-- hammer across the front of the head (an eye on each end), tall dorsal, swept side fins, white belly and a tail
-- fin with a long upper lobe and a short lower one (built here instead of the template's even fork).
local head = {
	-- the hammer: a wide flat bar sunk into the front of the skull
	{ "box", { 4.0, 0.5, 1.0 }, on = "skull", face = "front", uv = { 0, 0.15 }, sink = 0.45, color = "base", name = "hammer" },
	{ "box", { 3.6, 0.8, 0.1 }, on = "hammer", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "white" },
	-- an eye on each end of the hammer
	{ "box", { 0.34, 0.34, 0.09 }, on = "hammer", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "white", mat = "smooth", mirror = true },
	-- small mouth under the skull
	{ "box", { 0.7, 0.25, 0.09 }, on = "skull", face = "bottom", uv = { 0, 0.4 }, color = "mouth", mat = "smooth" },
	{ "box", { 1.0, 0.8, 0.12 }, on = "skull", face = "bottom", uv = { 0, -0.3 }, sink = 0.06, color = "white" },
}
local body = {}
for i = 0, 2 do -- gill slits
	table.insert(body, { "box", { 0.08, 0.7, 0.06 }, on = "body", face = "right", uv = { 0.82 - i * 0.11, 0.1 }, color = "dark", mat = "smooth", mirror = true })
end
-- second small dorsal and anal fin near the tail
table.insert(body, { "wedge", { 0.18, 0.5, 0.45 }, on = "body", face = "top", uv = { 0, -0.85 }, sink = 0.06, color = "base" })
-- tail fin: long upper lobe swept far back, short lower lobe
local tail2 = {
	{ "box", { 0.2, 2.6, 0.6 }, { 0, 0.72, 1.45 }, "base", rel = "tail2", rot = { 55, 0, 0 }, name = "fluke" },
	{ "box", { 0.2, 1.1, 0.5 }, { 0, -0.38, 0.85 }, "base", rel = "tail2", rot = { -40, 0, 0 } },
}
return {
	archetype = "Swimmer",
	name = "Hammerhead",
	scale = 0.85,
	palette = { base = "6B5F52", white = "EEEAE2", black = "100E0C", dark = "40372E", mouth = "2A1E1A" },
	body = { len = 4.4, w = 1.5, h = 1.5, float = 1.7, belly = { color = "white", h = 0.38 } },
	head = { len = 1.3, w = 1.3, h = 1.15, up = 0.02 },
	tail = { len = 1.7, w = 1.1, h = 1.1, seg2 = { len = 1.3, w = 0.6, h = 0.7 } },
	fin = { len = 1.5, w = 0.9, t = 0.2, at = 0.22, v = -0.6, droop = 25, sweep = 38 },
	dorsal = { h = 2.0, len = 1.4, t = 0.28, at = 0.38 },
	add = { Head = head, Body = body, Tail2 = tail2 },
}
