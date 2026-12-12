-- Ichthyosaur (v1, 2026-11-27): Swimmer template, side-to-side swim (a reptile with an upright tail, unlike the
-- Dolphin's level fluke). Dolphin-shaped body, a long thin snout with a black mouth line and rows of white teeth,
-- a very large round eye in a pale bony ring, four flippers (the template front pair plus static rear plates),
-- a triangular dorsal, an upright crescent tail, dark grey back and a pale belly.
local head = {
	-- very large round eye: two crossed pale ring boxes, a dark iris, a glint
	{ "box", { 0.86, 0.62, 0.12 }, on = "skull", face = "right", uv = { 0.05, 0.12 }, sink = 0.05, color = "ring", mat = "smooth", name = "ring", mirror = true },
	{ "box", { 0.62, 0.86, 0.13 }, on = "skull", face = "right", uv = { 0.05, 0.12 }, sink = 0.06, color = "ring", mat = "smooth", mirror = true },
	{ "box", { 0.5, 0.5, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, color = "iris", mat = "smooth", name = "iris", mirror = true },
	{ "box", { 0.14, 0.14, 0.09 }, on = "iris", face = "right", uv = { 0.4, 0.4 }, color = "shine", mat = "smooth", mirror = true },
	-- mouth line along the snout, with teeth above and below it
	{ "box", { 1.9, 0.08, 0.09 }, on = "snout", face = "right", uv = { 0, -0.15 }, color = "black", mat = "smooth", mirror = true },
}
for i = -2, 3 do
	local up = (i % 2 == 0)
	table.insert(head, { "box", { 0.1, 0.13, 0.11 }, on = "snout", face = "right", uv = { i * 0.24 + 0.05, up and 0.2 or -0.5 },
		sink = 0.05, color = "tooth", mat = "smooth", mirror = true })
end
local body = {
	-- rear flippers: plates hanging from the belly near the back, swept back
	{ "box", { 0.42, 0.7, 0.55 }, on = "body", face = "bottom", uv = { 0.58, -0.5 }, sink = 0.08, color = "fin", rot = { -25, 0, 0 }, mirror = true },
}
return {
	archetype = "Swimmer",
	name = "Ichthyosaur",
	scale = 0.75,
	palette = { base = "45403A", fin = "2E2A26", belly = "E3DCCB", ring = "D9CDA6", iris = "1B1410", shine = "FFFFFF",
		black = "0C0A08", tooth = "F6F2E6" },
	body = { len = 3.4, w = 1.5, h = 1.6, float = 1.6, belly = { color = "belly", h = 0.42 } },
	head = { len = 1.3, w = 1.3, h = 1.3, up = 0.02,
		snout = { len = 2.1, w = 0.44, h = 0.44, v = -0.25, sink = 0.15 } },
	tail = { len = 1.2, w = 1.0, h = 1.0, seg2 = { len = 0.9, w = 0.5, h = 0.6 } },
	fluke = { span = 3.0, len = 0.8, t = 0.16, fork = 42, color = "fin" },
	fin = { len = 1.4, w = 0.6, t = 0.16, at = 0.22, v = -0.6, droop = 35, sweep = 35, color = "fin" },
	dorsal = { h = 1.0, len = 1.2, t = 0.2, at = 0.45, shape = "wedge", color = "fin" },
	add = { Body = body, Head = head },
}
