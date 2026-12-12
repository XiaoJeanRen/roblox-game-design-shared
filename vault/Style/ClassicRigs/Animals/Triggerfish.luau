-- Triggerfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Tall flat diamond body (wedge fins above and
-- below), a long tapering head with a small orange mouth far forward, the eye set high and far back, one upright
-- black spine on the back, bold black / yellow / white patches.
local body = {
	-- bold patches
	{ "box", { 1.0, 0.9, 0.14 }, on = "body", face = "right", uv = { 0.1, 0.35 }, sink = 0.07, color = "black", mirror = true },
	{ "box", { 0.7, 0.6, 0.14 }, on = "body", face = "right", uv = { -0.45, -0.4 }, sink = 0.08, color = "yellow", mirror = true },
	{ "box", { 0.5, 0.5, 0.14 }, on = "body", face = "right", uv = { 0.5, -0.35 }, sink = 0.07, color = "white", mirror = true },
	-- belly keel (lower half of the diamond)
	{ "wedge", { 0.2, 1.8, 0.8 }, on = "body", face = "bottom", uv = { 0, -0.1 }, sink = 0.05, spin = 180, color = "black", name = "keel" },
	-- the trigger spine, upright near the front of the back
	{ "box", { 0.14, 0.14, 1.0 }, on = "body", face = "top", uv = { 0, 0.55 }, sink = 0.05, color = "black", mat = "smooth", name = "spine" },
}
local head = {
	-- small mouth far forward
	{ "box", { 0.4, 0.3, 0.35 }, on = "snout", face = "front", uv = { 0, -0.2 }, sink = 0.08, color = "mouth", mat = "smooth" },
	-- yellow face stripe
	{ "box", { 0.8, 0.2, 0.14 }, on = "skull", face = "right", uv = { 0.1, -0.2 }, sink = 0.07, color = "yellow", mirror = true },
	-- eye high and far back
	{ "box", { 0.4, 0.4, 0.12 }, on = "skull", face = "right", uv = { -0.6, 0.6 }, color = "eyering", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.22, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
}
return {
	archetype = "Swimmer",
	name = "Triggerfish",
	scale = 0.85,
	palette = { base = "2F6FB8", black = "141414", yellow = "F2C81E", white = "F4F1E8", mouth = "E8742A", eyering = "F2C81E" },
	body = { len = 2.8, w = 1.0, h = 2.6, float = 2.0 },
	head = { len = 1.6, w = 0.9, h = 1.8, up = 0.08, snout = { len = 0.6, w = 0.6, h = 0.7, v = -0.35, sink = 0.4 } },
	tail = { len = 0.8, w = 0.5, h = 0.8 },
	fluke = { span = 1.8, len = 0.7, t = 0.14, fork = 25, color = "black" },
	fin = { len = 0.6, w = 0.5, t = 0.12, at = 0.3, v = -0.1, droop = 20, sweep = 30, color = "yellow" },
	dorsal = { h = 0.8, len = 1.8, t = 0.22, at = 0.62, shape = "wedge", color = "black" },
	add = { Body = body, Head = head },
}
