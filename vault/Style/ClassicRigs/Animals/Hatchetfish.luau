-- Hatchetfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Tiny deep-sea fish: a very deep, thin silver
-- body with a deep axe-blade belly hanging below it (a wide plate on the body bottom), a dark back, a row of blue
-- glowing belly lights, big tube eyes on the head top looking upward, a thin tail.
local body = {
	-- axe-blade belly, deepest at the front
	{ "wedge", { 0.42, 1.7, 1.5 }, on = "body", face = "bottom", uv = { 0, 0.02 }, sink = 0.06, spin = 180, color = "silver2", name = "blade" },
	-- dark back stripe
	{ "box", { 1.5, 0.3, 0.12 }, on = "body", face = "right", uv = { 0, 0.75 }, sink = 0.06, color = "dark", mirror = true },
}
for i, u in { -0.5, -0.1, 0.3 } do -- belly lights on the blade side
	table.insert(body, { "box", { 0.16, 0.16, 0.1 }, on = "blade", face = "right", uv = { u, 0.1 }, sink = 0.04, color = "glow", mat = "neon", mirror = true })
end
local head = {
	-- big upward-looking tube eyes on the head top
	{ "box", { 0.42, 0.42, 0.5 }, on = "skull", face = "top", uv = { 0.2, 0 }, sink = 0.1, color = "silver", mat = "smooth", name = "eyetube", mirror = true },
	{ "box", { 0.3, 0.3, 0.1 }, on = "eyetube", face = "top", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.08, 0.08, 0.09 }, on = "pupil", face = "top", uv = { 0.3, 0.3 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- small upturned mouth
	{ "box", { 0.3, 0.14, 0.2 }, on = "skull", face = "front", uv = { 0, 0.3 }, sink = 0.08, color = "dark" },
}
return {
	archetype = "Swimmer",
	name = "Hatchetfish",
	scale = 0.7,
	palette = { base = "AEB8C2", silver = "D8E0E8", silver2 = "8E9AA6", dark = "2C3440", glow = "4FC3F7", black = "0C0D0E", white = "FFFFFF" },
	body = { len = 1.8, w = 0.55, h = 1.6, float = 2.2 },
	head = { len = 0.9, w = 0.5, h = 1.3, up = 0.1 },
	tail = { len = 0.9, w = 0.3, h = 0.35 },
	fluke = { span = 1.1, len = 0.5, t = 0.1, fork = 30, color = "silver2" },
	fin = { len = 0.5, w = 0.3, t = 0.08, at = 0.4, v = 0.1, droop = 20, sweep = 35, color = "silver" },
	dorsal = { h = 0.4, len = 0.5, t = 0.1, at = 0.65, shape = "wedge", color = "dark" },
	add = { Body = body, Head = head },
}
