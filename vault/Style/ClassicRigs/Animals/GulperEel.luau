-- GulperEel (v1, 2026-11-27): Swimmer template, side-to-side swim. Deep-sea eel that is almost all mouth: a thin
-- black whip body, a flat upper jaw and an enormous hinged pouch jaw much wider and deeper than the body, tiny pale
-- eyes near the snout tip, a long tapering two-part tail ending in a small pink-red neon tip.
local head = {
	{ "box", { 0.22, 0.22, 0.12 }, on = "skull", face = "right", uv = { 0.7, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.11, 0.11, 0.07 }, on = "eye", face = "right", uv = { 0.2, 0 }, color = "black", mat = "smooth", mirror = true },
	-- pink mouth lining showing along the lip line
	{ "box", { 1.3, 1.7, 0.12 }, on = "skull", face = "bottom", uv = { 0, -0.05 }, sink = 0.04, color = "lining" },
}
local jaw = {
	-- pouch: a darker throat bag and a pale rim along the top edge
	{ "box", { 1.7, 0.9, 0.09 }, on = "jaw", face = "right", uv = { -0.1, -0.3 }, color = "pouch", mirror = true },
	{ "box", { 2.0, 2.0, 0.14 }, on = "jaw", face = "top", uv = { 0, 0.1 }, sink = 0.06, color = "rim" },
}
local tail2 = {
	{ "box", { 0.3, 0.3, 0.45 }, on = "tail2", face = "back", uv = { 0, 0 }, sink = 0.1, color = "glow", mat = "neon" },
}
return {
	archetype = "Swimmer",
	name = "GulperEel",
	scale = 0.95,
	palette = { base = "1C1A20", pouch = "3E2E3A", rim = "5A4652", lining = "B0506A", eye = "D8E4EC", glow = "FF4A6E", fin = "2C2830", black = "0C0C0E" },
	body = { len = 2.4, w = 0.6, h = 0.7, float = 2.2 },
	head = { len = 2.0, w = 1.5, h = 0.8, up = 0.35,
		jaw = { len = 2.6, w = 1.9, h = 1.6, fwd = 0.18 } },
	tail = { len = 3.4, w = 0.45, h = 0.5, seg2 = { len = 3.2, w = 0.22, h = 0.26 } },
	fin = { len = 0.35, w = 0.3, t = 0.08, at = 0.15, v = 0, droop = 20, sweep = 40, color = "fin" },
	add = { Head = head, Jaw = jaw, Tail2 = tail2 },
}
