-- Guitarfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Half ray, half shark: a flat wide body with flat
-- side fins and a pointed flat head (a box turned 45 degrees about Y) make the guitar-body front; behind it a thick
-- shark-like tail with two back fins and a shark tail fin. Sandy brown on top, pale underneath, pale spots.
local body = {
	{ "box", { 1.5, 1.7, 0.1 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "white" },
	{ "box", { 0.24, 0.24, 0.12 }, on = "body", face = "top", uv = { 0.4, 0.2 }, sink = 0.06, color = "spot" },
	{ "box", { 0.24, 0.24, 0.12 }, on = "body", face = "top", uv = { -0.4, 0.2 }, sink = 0.06, color = "spot" },
	{ "box", { 0.24, 0.24, 0.12 }, on = "body", face = "top", uv = { 0, -0.45 }, sink = 0.06, color = "spot" },
}
local head = {
	-- pointed flat snout: a box turned 45 degrees about Y, a little thinner than the skull
	{ "box", { 0.95, 0.3, 0.95 }, { 0, -0.02, -0.5 }, "base", rel = "skull", rot = { 0, 45, 0 } },
	{ "box", { 0.3, 0.3, 0.22 }, on = "skull", face = "top", uv = { 0.3, -0.25 }, sink = 0.06, color = "spot", name = "eyelid", mirror = true },
	{ "box", { 0.2, 0.2, 0.1 }, on = "eyelid", face = "top", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "top", uv = { 0.3, 0.3 }, color = "shine", mat = "smooth", mirror = true },
	{ "box", { 1.0, 0.7, 0.1 }, on = "skull", face = "bottom", uv = { 0, -0.1 }, sink = 0.05, color = "white" },
}
local tail = {
	-- two shark back fins on the thick tail, the front one taller
	{ "box", { 0.12, 0.6, 0.5 }, on = "tail", face = "top", uv = { 0, 0.25 }, sink = 0.05, color = "fin" },
	{ "box", { 0.2, 0.45, 0.36 }, on = "tail", face = "top", uv = { 0, -0.3 }, sink = 0.07, color = "fin" },
}
return {
	archetype = "Swimmer",
	name = "Guitarfish",
	scale = 0.9,
	palette = { base = "6E5232", fin = "4F3B25", spot = "C9B48A", white = "E6E0D0", black = "0C0A08", shine = "FFFFFF" },
	body = { len = 1.8, w = 1.7, h = 0.5, float = 2.0 },
	head = { len = 0.9, w = 1.2, h = 0.4, up = -0.04 },
	tail = { len = 2.4, w = 0.55, h = 0.55 },
	fluke = { span = 1.4, len = 0.8, t = 0.16, fork = 30, color = "fin" },
	fin = { len = 1.0, w = 1.6, t = 0.24, at = 0.45, v = 0, droop = 0, sweep = 10 },
	add = { Body = body, Head = head, Tail = tail },
}
