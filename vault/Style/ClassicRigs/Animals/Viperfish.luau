-- Viperfish (v1, 2026-11-27): Swimmer template, side swim. Thin dark deep-sea fish, a big pale eye, huge needle fangs
-- sticking out past the jaws, a small neon light on a thin stalk above the back, a row of neon dots along the belly.
local head = {
	{ "box", { 0.5, 0.5, 0.09 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.26, 0.26, 0.09 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	{ "box", { 0.7, 0.3, 0.13 }, on = "skull", face = "front", uv = { 0, -0.55 }, sink = 0.03, color = "mouth", mat = "smooth" },
}
-- upper fangs hanging from the snout front, long enough to pass the jaw
for i, x in { -0.55, 0.55 } do
	table.insert(head, { "box", { 0.1, 0.1, 1.0 + i * 0.1 }, on = "snout", face = "bottom", uv = { x, 0.85 }, sink = 0.04 + i * 0.01, color = "tooth", mat = "smooth" })
end
table.insert(head, { "box", { 0.08, 0.08, 0.5 }, on = "snout", face = "bottom", uv = { 0, 0.4 }, sink = 0.06, color = "tooth", mat = "smooth" })
-- lower fangs standing up past the snout
local jaw = {}
for i, x in { -0.3, 0.3 } do
	table.insert(jaw, { "box", { 0.1, 0.1, 1.1 + i * 0.12 }, on = "jaw", face = "top", uv = { x, 0.9 }, sink = 0.04 + i * 0.01, color = "tooth", mat = "smooth" })
end
-- light on a thin stalk above the back, belly light dots
local body = {
	{ "box", { 0.08, 0.08, 1.3 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.05, color = "stalk", mat = "smooth", name = "stalk" },
	{ "box", { 0.28, 0.28, 0.28 }, on = "stalk", face = "front", uv = { 0, 0.9 }, sink = 0.05, color = "glow", mat = "neon" },
}
for i = 0, 4 do
	table.insert(body, { "box", { 0.14, 0.14, 0.1 }, on = "body", face = "right", uv = { -0.8 + i * 0.4, -0.75 }, sink = 0.04, color = "glow", mat = "neon", mirror = true })
end
local tail = {}
for i = 0, 2 do
	table.insert(tail, { "box", { 0.12, 0.12, 0.1 }, on = "tail", face = "right", uv = { -0.6 + i * 0.6, -0.65 }, sink = 0.04, color = "glow", mat = "neon", mirror = true })
end
return {
	archetype = "Swimmer",
	name = "Viperfish",
	scale = 0.8,
	palette = { base = "1C2026", belly = "2E3440", mouth = "3A0E14", tooth = "EDEBE2", eye = "A9C4D6", black = "060708",
		stalk = "2A2F38", glow = "6FE9FF" },
	body = { len = 3.0, w = 0.8, h = 1.3, float = 1.2, belly = { color = "belly", h = 0.3 } },
	head = { len = 1.2, w = 0.9, h = 1.2, up = 0.05,
		snout = { len = 0.4, w = 0.8, h = 0.35, v = 0.3, sink = 0.25 },
		jaw = { len = 1.4, w = 0.75, h = 0.3, fwd = 0.45 } },
	tail = { len = 1.4, w = 0.6, h = 0.9, seg2 = { len = 1.0, w = 0.4, h = 0.6 } },
	fluke = { span = 1.0, len = 0.6, t = 0.12, fork = 30 },
	fin = { len = 0.5, w = 0.4, t = 0.1, at = 0.2, v = -0.5, droop = 30, sweep = 35 },
	dorsal = { h = 0.5, len = 0.5, t = 0.12, at = 0.75 },
	add = { Head = head, Jaw = jaw, Body = body, Tail = tail },
}
