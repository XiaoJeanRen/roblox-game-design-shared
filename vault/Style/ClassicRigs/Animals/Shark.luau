-- Shark (v1, 2026-11-27): Swimmer template, side-to-side swim. Long slate body with a white belly, pointed snout,
-- hinged white jaw with a row of teeth above it, tall dorsal wedge, swept side fins, two-segment tail with a
-- forked fin. Second example of the Swimmer archetype.
local head = {
	{ "box", { 0.34, 0.34, 0.08 }, on = "skull", face = "right", uv = { 0.35, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "white", mat = "smooth", mirror = true },
	{ "box", { 1.8, 1.5, 0.12 }, on = "skull", face = "bottom", uv = { 0, 0.2 }, sink = 0.06, color = "mouth", mat = "smooth" },
}
-- upper teeth along the front edge of the head underside
for i = -2, 2 do
	table.insert(head, { "box", { 0.2, 0.2, 0.34 }, on = "skull", face = "bottom", uv = { i * 0.36, 0.84 }, sink = 0.08, color = "white", mat = "smooth" })
end
local body = {}
for i = 0, 2 do -- gill slits
	table.insert(body, { "box", { 0.1, 0.9, 0.06 }, on = "body", face = "right", uv = { 0.82 - i * 0.12, 0.15 }, color = "dark", mat = "smooth", mirror = true })
end
return {
	archetype = "Swimmer",
	name = "Shark",
	scale = 0.85,
	palette = { base = "4E6076", white = "F4F6F8", black = "101318", dark = "33404F", mouth = "B8323A" },
	body = { len = 5.0, w = 2.2, h = 2.0, float = 1.8, belly = { color = "white", h = 0.38 } },
	head = { len = 2.2, w = 2.0, h = 1.7, snout = { len = 1.3, w = 1.5, h = 0.9, v = 0.3, sink = 0.3 },
		jaw = { len = 1.5, w = 1.6, h = 0.5, fwd = 0.05, color = "white" } },
	tail = { len = 1.9, w = 1.4, h = 1.4, seg2 = { len = 1.4, w = 0.8, h = 0.9 } },
	fluke = { span = 3.6, len = 1.0, t = 0.3, fork = 35 },
	fin = { len = 1.7, w = 1.1, t = 0.25, at = 0.22, v = -0.6, droop = 28, sweep = 35 },
	dorsal = { h = 1.5, len = 1.6, t = 0.3, at = 0.42 },
	add = { Head = head, Body = body },
}
