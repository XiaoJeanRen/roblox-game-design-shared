-- Lionfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Deep red-brown body with white vertical stripes
-- (loop), a tall fan of long separate dorsal spines (each a stack of red and white segments, tallest at the front),
-- huge fan-like side fins made of several red and white blades, a small striped head with a red eye, rounded tail.
local body, head = {}, {}
for i = -2, 2 do -- white vertical stripes on both body sides
	table.insert(body, { "box", { 0.24, 1.45, 0.14 }, on = "body", face = "right", uv = { i * 0.36, 0 }, sink = 0.07, color = "white", mirror = true })
end
-- dorsal spines: separate rods built from stacked segments, alternating colours, tallest near the front
local heights = { 1.6, 2.1, 2.3, 2.1, 1.8, 1.4 }
for i, hgt in heights do
	local v = 0.82 - (i - 1) * 0.27
	local host, face, uv, n, left = "body", "top", { 0, v }, 0, hgt
	while left > 0.05 do
		n += 1
		local seg = math.min(0.45, left)
		local name = ("sp%d_%d"):format(i, n)
		local w = (n % 2 == 1) and 0.1 or 0.16 -- alternate widths so stacked segments never share a side plane
		table.insert(body, { "box", { w, w, seg + 0.05 }, on = host, face = face, uv = uv, sink = 0.05,
			color = (n % 2 == 1) and "base" or "white", mat = "smooth", name = name })
		host, uv, left = name, { 0, 0 }, left - seg
	end
end
-- soft rear dorsal and anal fin
table.insert(body, { "box", { 0.12, 0.6, 0.6 }, on = "body", face = "top", uv = { 0, -0.82 }, sink = 0.05, color = "fin" })
table.insert(body, { "box", { 0.12, 0.6, 0.6 }, on = "body", face = "bottom", uv = { 0, -0.6 }, sink = 0.05, color = "fin" })
-- stripes on the head
table.insert(head, { "box", { 0.2, 1.3, 0.14 }, on = "skull", face = "right", uv = { -0.45, 0 }, sink = 0.07, color = "white", mirror = true })
table.insert(head, { "box", { 0.18, 0.7, 0.14 }, on = "skull", face = "right", uv = { 0.55, -0.4 }, sink = 0.07, color = "white", mirror = true })
-- red eye with a black pupil
table.insert(head, { "box", { 0.4, 0.4, 0.12 }, on = "skull", face = "right", uv = { 0.1, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true })
-- small mouth
table.insert(head, { "box", { 0.4, 0.12, 0.09 }, on = "skull", face = "front", uv = { 0, -0.45 }, color = "black", mat = "smooth" })
-- extra blades of the huge pectoral fan, spreading back from the template fin blade
local fin = {}
for i, a in { -22, -44, -66 } do
	table.insert(fin, { "box", { 2.1, 0.08, 0.42 }, { -0.15 * i, -0.06 * i, 0.45 * i }, (i % 2 == 1) and "white" or "base", rel = "fin", rot = { 0, a, 0 } })
end
return {
	archetype = "Swimmer",
	name = "Lionfish",
	scale = 0.8,
	palette = { base = "8E3220", white = "EEE6DA", fin = "C9A890", eye = "D8301E", black = "0C0A09" },
	body = { len = 2.4, w = 1.2, h = 1.8, float = 1.9 },
	head = { len = 1.0, w = 1.1, h = 1.5, up = 0.02 },
	tail = { len = 0.7, w = 0.7, h = 1.0 },
	fluke = { span = 1.7, len = 0.9, t = 0.12, fork = 0, color = "fin" },
	fin = { len = 2.2, w = 0.44, t = 0.1, at = 0.2, v = -0.3, droop = 30, sweep = 20, color = "white" },
	add = { Body = body, Head = head, Fin = fin },
}
