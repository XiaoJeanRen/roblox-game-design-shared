-- MahiMahi (v1, 2026-11-27): Swimmer template, side-to-side swim. Long body, a very tall blunt square forehead (head
-- box taller than the body), one long back fin from the head to the tail, deeply forked tail, green-blue back and
-- yellow sides.
local body = {
	-- green-blue back: a wrap a little wider than the body, ending inside the body ends
	{ "box", { 0.74, 0.4, 2.9 }, { 0, 0.4, -0.05 }, "green", rel = "body" },
	-- one long back fin running the whole body
	{ "box", { 0.12, 0.9, 2.7 }, { 0, 1.01, -0.25 }, "green", rel = "body" },
	-- low anal fin on the back half
	{ "box", { 0.1, 0.35, 1.4 }, { 0, -0.65, -0.7 }, "yellow", rel = "body" },
}
local head = {
	{ "box", { 0.7, 0.6, 0.14 }, on = "skull", face = "right", uv = { -0.02, 0.6 }, sink = 0.07, color = "green", mirror = true },
	{ "box", { 0.26, 0.26, 0.12 }, on = "skull", face = "right", uv = { 0.15, -0.05 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "right", uv = { 0.03, 0 }, color = "black", mat = "smooth", mirror = true },
	{ "box", { 0.3, 0.08, 0.09 }, on = "snout", face = "front", uv = { 0, -0.05 }, color = "black", mat = "smooth" },
}
return {
	archetype = "Swimmer",
	name = "MahiMahi",
	scale = 1.0,
	palette = { base = "B39A10", yellow = "C9B22A", green = "1E6B63", black = "15120F", eye = "D8D2C0" },
	body = { len = 3.2, w = 0.6, h = 1.1, float = 2.4 },
	head = { len = 0.8, w = 0.66, h = 1.9, up = 0.35,
		snout = { len = 0.2, w = 0.46, h = 0.36, v = -0.6, sink = 0.15 } },
	tail = { len = 0.6, w = 0.36, h = 0.5 },
	fluke = { span = 2.2, len = 1.0, t = 0.16, fork = 42, color = "yellow" },
	fin = { len = 0.7, w = 0.22, t = 0.1, at = 0.25, v = -0.3, droop = 30, sweep = 30, color = "yellow" },
	add = { Body = body, Head = head },
}
