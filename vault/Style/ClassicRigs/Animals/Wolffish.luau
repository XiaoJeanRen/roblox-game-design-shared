-- Wolffish (v1, 2026-11-27): Swimmer template, side swim. Long thick eel-like blue-grey body with dark vertical bars,
-- a big blunt head, an open mouth full of large uneven white teeth, one long low back fin, a long two-part tail.
local head = {
	{ "box", { 1.3, 0.45, 0.06 }, on = "skull", face = "front", uv = { 0, -0.6 }, color = "mouth", mat = "smooth" },
	{ "box", { 0.36, 0.36, 0.09 }, on = "skull", face = "right", uv = { 0.35, 0.35 }, color = "eyew", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.2, 0.2, 0.09 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	{ "box", { 1.0, 0.7, 0.12 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.05, color = "dark" },
}
-- big uneven upper teeth hanging from the snout
local up = { { -0.6, 0.55 }, { -0.25, 0.75 }, { 0.1, 0.5 }, { 0.45, 0.7 } }
for i, t in up do
	table.insert(head, { "box", { (i % 2 == 0) and 0.2 or 0.16, (i % 2 == 0) and 0.16 or 0.2, t[2] }, on = "snout", face = "bottom", uv = { t[1], 0.7 }, sink = 0.04 + i * 0.01, color = "tooth", mat = "smooth" })
end
local jaw = {}
local lo = { { -0.45, 0.6 }, { -0.1, 0.42 }, { 0.25, 0.65 }, { 0.6, 0.45 } }
for i, t in lo do
	table.insert(jaw, { "box", { (i % 2 == 0) and 0.16 or 0.2, 0.25, t[2] }, on = "jaw", face = "top", uv = { t[1], 0.8 }, sink = 0.04 + i * 0.01, color = "tooth", mat = "smooth" })
end
-- dark bars on the body sides (wrap-around bands)
local body = {}
for i, z in { -1.2, -0.2, 0.8 } do
	table.insert(body, { "box", { 0.35, 1.3, 0.1 }, on = "body", face = "right", uv = { z / 1.9, 0.1 }, sink = 0.05, color = "dark", mirror = true })
end
local tail = {
	{ "box", { 0.3, 0.9, 0.1 }, on = "tail", face = "right", uv = { 0, 0.05 }, sink = 0.05, color = "dark", mirror = true },
}
return {
	archetype = "Swimmer",
	name = "Wolffish",
	scale = 0.85,
	palette = { base = "3A4853", belly = "7E8A92", dark = "26313C", mouth = "4A1A1E", tooth = "F3EFE0", eyew = "C9CDB8", black = "0B0C0E" },
	body = { len = 3.8, w = 1.5, h = 1.7, float = 1.0, belly = { color = "belly", h = 0.3 } },
	head = { len = 1.6, w = 1.6, h = 1.8, up = 0.05,
		snout = { len = 0.6, w = 1.4, h = 0.6, v = 0.35, sink = 0.3 },
		jaw = { len = 1.6, w = 1.3, h = 0.5, fwd = 0.45 } },
	tail = { len = 1.6, w = 1.2, h = 1.4, seg2 = { len = 1.4, w = 0.9, h = 1.0 } },
	fluke = { span = 1.1, len = 0.7, t = 0.14, fork = 0 },
	fin = { len = 0.8, w = 0.7, t = 0.12, at = 0.15, v = -0.3, droop = 25, sweep = 30 },
	dorsal = { h = 0.5, len = 3.4, t = 0.16, at = 0.5, shape = "box", color = "dark" },
	add = { Head = head, Jaw = jaw, Body = body, Tail = tail },
}
