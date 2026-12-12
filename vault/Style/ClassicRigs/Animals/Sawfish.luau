-- Sawfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Flattened brown-olive shark-like body (wider than
-- tall) with a white belly, a very long flat saw snout with white teeth along both edges, wide flat pectoral fins,
-- two dorsal fins and a shark tail (long upper lobe). Unlike the Swordfish: flat saw with side teeth, flat body.
local head = {
	{ "box", { 0.26, 0.26, 0.09 }, on = "skull", face = "top", uv = { 0.6, -0.1 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "top", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
	{ "box", { 1.4, 0.9, 0.12 }, on = "skull", face = "bottom", uv = { 0, -0.2 }, sink = 0.06, color = "belly" },
	{ "box", { 0.6, 0.2, 0.09 }, on = "skull", face = "bottom", uv = { 0, 0.55 }, color = "mouth", mat = "smooth" },
	-- a slightly darker ridge down the middle of the saw
	{ "box", { 0.16, 3.2, 0.1 }, on = "snout", face = "top", uv = { 0, 0.05 }, sink = 0.05, color = "dark" },
}
-- teeth along both edges of the saw
for i = 0, 8 do
	table.insert(head, { "box", { 0.12, 0.12, 0.24 }, on = "snout", face = "right", uv = { 0.92 - i * 0.21, 0 }, sink = 0.06, color = "tooth", mat = "smooth", mirror = true })
end
local body = {
	-- second, smaller dorsal fin near the tail
	{ "wedge", { 0.18, 0.7, 0.6 }, on = "body", face = "top", uv = { 0, -0.75 }, sink = 0.06, color = "base" },
	-- gill slits on the underside
	{ "box", { 0.5, 0.08, 0.1 }, on = "belly", face = "bottom", uv = { 0.45, 0.85 }, color = "dark", mat = "smooth", mirror = true },
	{ "box", { 0.5, 0.08, 0.11 }, on = "belly", face = "bottom", uv = { 0.45, 0.74 }, sink = 0.06, color = "dark", mat = "smooth", mirror = true },
}
-- shark tail fin: long upper lobe, short lower one
local tail2 = {
	{ "box", { 0.18, 2.2, 0.55 }, { 0, 0.62, 1.2 }, "base", rel = "tail2", rot = { 55, 0, 0 }, name = "fluke" },
	{ "box", { 0.18, 0.9, 0.45 }, { 0, -0.3, 0.7 }, "base", rel = "tail2", rot = { -40, 0, 0 } },
}
return {
	archetype = "Swimmer",
	name = "Sawfish",
	scale = 0.8,
	palette = { base = "4D412E", dark = "30281B", belly = "EDE8DC", tooth = "F7F4EA", black = "0E0C08", shine = "FFFFFF", mouth = "2A2018" },
	body = { len = 4.6, w = 2.1, h = 0.95, float = 1.2, belly = { color = "belly", h = 0.3 } },
	head = { len = 1.3, w = 1.8, h = 0.8, up = -0.05,
		snout = { len = 3.6, w = 0.7, h = 0.2, v = -0.1, sink = 0.08 } },
	tail = { len = 1.8, w = 1.0, h = 0.75, seg2 = { len = 1.2, w = 0.55, h = 0.5 } },
	fin = { len = 1.7, w = 1.3, t = 0.15, at = 0.2, v = -0.5, droop = 5, sweep = 30 },
	dorsal = { h = 1.2, len = 1.1, t = 0.22, at = 0.4 },
	add = { Head = head, Body = body, Tail2 = tail2 },
}
