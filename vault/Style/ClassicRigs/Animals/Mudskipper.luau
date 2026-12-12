-- Mudskipper (v1, 2026-11-27): Swimmer template, side-to-side swim. Long brown-grey body lying low over the mud,
-- a blunt head with a wide dark mouth, big bulging eyes on top of the head, two strong arm-like front fins that
-- reach down to the ground and prop it up, a tall blue-spotted back fin, light speckles on the sides.
local body = {}
for i, p in { { -0.6, 0.3 }, { -0.2, -0.1 }, { 0.2, 0.35 }, { 0.55, 0 }, { -0.45, -0.3 } } do
	table.insert(body, { "box", { 0.22, 0.22, 0.12 }, on = "body", face = "right", uv = { p[1], p[2] }, sink = (i % 2 == 0) and 0.06 or 0.07, color = "speck", mirror = true })
end
-- blue spots on the tall back fin
for i, v in { -0.4, 0.3 } do
	table.insert(body, { "box", { 0.2, 0.2, 0.1 }, on = "dorsal", face = "right", uv = { v, 0.2 }, sink = (i == 1) and 0.04 or 0.05, color = "blue", mirror = true })
end
local head = {
	-- wide mouth across the whole front
	{ "box", { 1.3, 0.18, 0.2 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.08, color = "mouth" },
	-- bulging eyes on top of the head
	{ "box", { 0.5, 0.5, 0.5 }, on = "skull", face = "top", uv = { 0.28, 0.25 }, sink = 0.1, color = "eyeball", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.28, 0.28, 0.08 }, on = "eye", face = "right", uv = { 0.1, 0.1 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
}
return {
	archetype = "Swimmer",
	name = "Mudskipper",
	scale = 0.9,
	palette = { base = "5C4A38", speck = "B8A888", fin = "3E3226", blue = "3D8FD1", mouth = "2A2018", eyeball = "D9CFA8", black = "0C0D0E", white = "FFFFFF" },
	body = { len = 3.4, w = 1.1, h = 1.0, float = 0.7 },
	head = { len = 1.2, w = 1.4, h = 1.1, up = 0.15 },
	tail = { len = 1.4, w = 0.7, h = 0.7, seg2 = { len = 0.8, w = 0.45, h = 0.5 } },
	fluke = { span = 1.2, len = 0.6, t = 0.12, fork = 0, color = "fin" },
	fin = { len = 1.0, w = 0.5, t = 0.22, at = 0.12, v = -0.4, droop = 65, sweep = 10, color = "fin" },
	dorsal = { h = 1.2, len = 1.8, t = 0.14, at = 0.55, shape = "box", color = "fin" },
	add = { Body = body, Head = head },
}
