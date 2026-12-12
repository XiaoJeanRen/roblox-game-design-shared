-- Sunfish (v1, 2026-11-27): Swimmer template, side-to-side swim. A huge tall flat disc of a body (the main box
-- plus two narrower cross boxes stepping out the round outline), one tall fin straight up and one straight down
-- near the back, almost no tail: a short tall rudder with a frilled back edge, a tiny round mouth and a small eye,
-- pale grey with white blotches.
local body = {
	-- disc outline: two cross boxes, a little thinner than the body so no side planes are shared
	{ "box", { 0.94, 3.6, 2.4 }, { 0, 0, 0 }, "base", rel = "body" },
	{ "box", { 0.9, 4.1, 1.5 }, { 0, 0, 0.1 }, "base", rel = "body" },
	-- fin straight down, under the dorsal
	{ "box", { 0.22, 0.9, 2.4 }, on = "body", face = "bottom", uv = { 0, -0.44 }, sink = 0.06, color = "fin", name = "anal" },
	{ "box", { 0.18, 0.5, 0.5 }, on = "anal", face = "bottom", uv = { 0, -0.3 }, sink = 0.06, color = "fin" },
	{ "box", { 0.18, 0.5, 0.5 }, on = "dorsal", face = "top", uv = { 0, -0.3 }, sink = 0.06, color = "fin" },
}
-- white blotches on both sides, different on each
local blotches = {
	{ "right", { 0.35, 0.45 }, 0.75 }, { "right", { -0.3, -0.2 }, 0.62 }, { "right", { 0.5, -0.55 }, 0.48 }, { "right", { -0.6, 0.6 }, 0.4 },
	{ "left", { -0.35, 0.4 }, 0.72 }, { "left", { 0.35, -0.15 }, 0.6 }, { "left", { -0.5, -0.6 }, 0.46 }, { "left", { 0.6, 0.6 }, 0.4 },
}
for _, b in blotches do
	table.insert(body, { "box", { b[3], b[3], 0.14 }, on = "body", face = b[1], uv = b[2], sink = 0.07, color = "blotch" })
end
local tail = {}
-- frilled back edge of the rudder (clavus)
for _, v in { -0.75, -0.25, 0.25, 0.75 } do
	table.insert(tail, { "box", { 0.4, 0.42, 0.32 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.06, color = "fin" })
end
return {
	archetype = "Swimmer",
	name = "Sunfish",
	scale = 0.8,
	palette = { base = "8D8983", blotch = "E9E7E1", fin = "46423D", black = "0C0B0A", shine = "FFFFFF", lips = "D8D2C8" },
	body = { len = 3.0, w = 1.0, h = 3.0, float = 3.0 },
	head = { len = 0.6, w = 0.8, h = 2.2, up = 0.02,
		snout = { len = 0.3, w = 0.36, h = 0.36, v = -0.15, sink = 0.3, color = "lips" } },
	tail = { len = 0.7, w = 0.7, h = 2.6 },
	fin = { len = 0.55, w = 0.4, t = 0.12, at = 0.25, v = 0.1, droop = 10, sweep = 20, color = "fin" },
	dorsal = { h = 2.4, len = 0.9, t = 0.22, at = 0.72, shape = "box", color = "fin" },
	add = {
		Body = body,
		Tail = tail,
		Head = {
			{ "box", { 0.26, 0.26, 0.09 }, on = "skull", face = "right", uv = { 0.1, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
			{ "box", { 0.16, 0.16, 0.09 }, on = "snout", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth" },
		},
	},
}
