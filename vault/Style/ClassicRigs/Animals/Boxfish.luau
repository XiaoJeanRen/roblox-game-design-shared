-- Boxfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Hard cube-shaped bright yellow body covered in
-- small black dots, a tiny puckered mouth, big eyes, very small fins and a small fan tail on a short stalk.
local body, head, tail = {}, {}, {}
local D = { 0.2, 0.2, 0.09 }
for _, uv in { { -0.6, 0.55 }, { 0, 0.6 }, { 0.6, 0.5 }, { -0.3, 0.1 }, { 0.35, 0.05 }, { -0.65, -0.35 }, { 0, -0.4 }, { 0.6, -0.45 } } do
	table.insert(body, { "box", D, on = "body", face = "right", uv = uv, color = "dot", mat = "smooth", mirror = true })
end
for _, uv in { { -0.5, -0.6 }, { 0.5, -0.6 }, { 0, -0.1 }, { -0.55, 0.4 }, { 0.55, 0.4 } } do
	table.insert(body, { "box", D, on = "body", face = "top", uv = uv, color = "dot", mat = "smooth" })
end
for _, uv in { { -0.5, 0.6 }, { 0.5, 0.6 }, { 0, 0.15 } } do
	table.insert(head, { "box", D, on = "skull", face = "top", uv = uv, color = "dot", mat = "smooth" })
end
table.insert(head, { "box", D, on = "skull", face = "right", uv = { -0.55, -0.55 }, color = "dot", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.85, 0.85, 0.2 }, on = "skull", face = "right", uv = { 0.1, 0.35 }, color = "white", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.48, 0.48, 0.09 }, on = "eye", face = "right", uv = { 0.25, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true })
table.insert(head, { "box", { 0.13, 0.13, 0.06 }, on = "pupil", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true })
-- puckered lips: a ring of four small boxes around a dark hole
table.insert(head, { "box", { 0.18, 0.12, 0.09 }, on = "snout", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth" })
return {
	archetype = "Swimmer",
	name = "Boxfish",
	scale = 0.9,
	palette = { base = "F2C81E", dot = "15161A", fin = "E0A81A", lip = "E8903A", black = "111418", white = "F8F8F2" },
	body = { len = 2.4, w = 2.2, h = 2.2, float = 1.4 },
	head = { len = 0.9, w = 2.0, h = 2.0, up = -0.02,
		snout = { len = 0.3, w = 0.42, h = 0.36, v = -0.45, sink = 0.3, color = "lip" } },
	tail = { len = 1.1, w = 0.4, h = 0.4 },
	fluke = { span = 1.2, len = 0.6, t = 0.12, fork = 0, color = "fin" },
	fin = { len = 0.4, w = 0.3, t = 0.1, at = 0.15, v = -0.1, droop = 15, sweep = 40, color = "fin" },
	dorsal = { h = 0.3, len = 0.35, t = 0.12, at = 0.85, shape = "box", color = "fin" },
	add = { Body = body, Head = head, Tail = tail },
}
