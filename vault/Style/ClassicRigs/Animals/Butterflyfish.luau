-- Butterflyfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Flat round disc of a body (main box plus a
-- box turned 45 degrees about X), long thin tube snout, a dark band through the eye, a dark false eye-spot near
-- the tail, white front half and yellow back half with yellow fins.
local body = {
	-- disc outline, a little thinner than the body box so no side planes are shared
	{ "box", { 0.5, 1.7, 1.7 }, { 0, 0, 0 }, "white", rel = "body", rot = { 45, 0, 0 } },
	-- low rounded dorsal and anal fins along the back half
	{ "box", { 0.1, 0.7, 1.4 }, { 0, 1.05, -0.3 }, "yellow", rel = "body", rot = { 12, 0, 0 } },
	{ "box", { 0.12, 0.6, 1.2 }, { 0, -1.0, -0.3 }, "yellow", rel = "body", rot = { -12, 0, 0 } },
}
-- yellow back half on both sides (u = forward) with the false eye-spot on it
table.insert(body, { "box", { 0.8, 1.3, 0.14 }, on = "body", face = "right", uv = { -0.35, 0 }, sink = 0.07, color = "yellow", name = "rearpatch", mirror = true })
table.insert(body, { "box", { 0.42, 0.42, 0.12 }, on = "rearpatch", face = "right", uv = { -0.1, 0.25 }, color = "white", mat = "smooth", name = "spotring", mirror = true })
table.insert(body, { "box", { 0.28, 0.28, 0.09 }, on = "spotring", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", mirror = true })
local head = {
	{ "box", { 0.24, 0.84, 0.14 }, on = "skull", face = "right", uv = { 0.05, 0 }, sink = 0.07, color = "black", name = "headbar", mirror = true },
	{ "box", { 0.3, 0.3, 0.12 }, on = "headbar", face = "right", uv = { 0, 0.15 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.15, 0.15, 0.09 }, on = "eye", face = "right", uv = { 0.05, 0 }, color = "black", mat = "smooth", mirror = true },
	{ "box", { 0.16, 0.08, 0.09 }, on = "snout", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth" },
}
return {
	archetype = "Swimmer",
	name = "Butterflyfish",
	scale = 0.8,
	palette = { base = "E6E2D6", white = "D9D4C6", yellow = "C99E0E", black = "15120F", eye = "D8D2C0" },
	body = { len = 1.5, w = 0.56, h = 1.5, float = 2.4 },
	head = { len = 0.6, w = 0.64, h = 0.8, up = 0.05,
		snout = { len = 0.75, w = 0.2, h = 0.18, v = -0.05, sink = 0.2 } },
	tail = { len = 0.4, w = 0.36, h = 0.5 },
	fluke = { span = 0.9, len = 0.6, t = 0.1, fork = 0, color = "yellow" },
	fin = { len = 0.6, w = 0.3, t = 0.1, at = 0.25, v = -0.3, droop = 30, sweep = 20, color = "yellow" },
	add = { Body = body, Head = head },
}
