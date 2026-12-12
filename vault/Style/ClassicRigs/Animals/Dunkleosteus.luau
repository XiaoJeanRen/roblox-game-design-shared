-- Dunkleosteus (v1, 2026-11-27): Swimmer template, side-to-side swim. Armoured prehistoric fish: a massive blunt
-- head (wider and taller than the body) in bone-brown armour with darker cheek plates and a dark joint line at its
-- back edge, a small black eye in a pale ring, sharp smooth blade plates instead of teeth (diamonds poking from the
-- skull front and the jutting jaw), a plain grey body with a pale belly, a shark-like forked tail.
local head = {
	-- dark joint line between head armour and body (back edge of the skull sides and top)
	{ "box", { 0.14, 1.7, 0.14 }, on = "skull", face = "right", uv = { -0.8, 0 }, sink = 0.07, color = "joint", mirror = true },
	{ "box", { 1.5, 0.14, 0.14 }, on = "skull", face = "top", uv = { 0, -0.8 }, sink = 0.07, color = "joint" },
	-- darker cheek plates and a top plate
	{ "box", { 0.8, 0.8, 0.12 }, on = "skull", face = "right", uv = { 0.15, -0.3 }, sink = 0.05, color = "plate", mirror = true },
	{ "box", { 1.0, 0.9, 0.12 }, on = "skull", face = "top", uv = { 0, 0.25 }, sink = 0.05, color = "plate" },
	-- small eye in a pale ring
	{ "box", { 0.4, 0.4, 0.12 }, on = "skull", face = "right", uv = { 0.45, 0.45 }, sink = 0.04, color = "ring", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.18, 0.18, 0.06 }, on = "eye", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.06, 0.06, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- upper blade plates: diamonds poking forward from the low skull front
	{ "box", { 0.14, 0.5, 0.5 }, on = "skull", face = "front", uv = { 0.45, -0.7 }, sink = 0.25, rot = { 45, 0, 0 }, color = "blade", mat = "smooth", mirror = true },
}
local jaw = {
	-- lower blade plates rising from the jutting jaw front
	{ "box", { 0.14, 0.45, 0.45 }, on = "jaw", face = "top", uv = { 0.5, 0.75 }, sink = 0.22, rot = { 45, 0, 0 }, color = "blade", mat = "smooth", mirror = true },
}
return {
	archetype = "Swimmer",
	name = "Dunkleosteus",
	scale = 0.9,
	palette = { base = "66655F", bone = "7A5A38", plate = "5A4230", joint = "2A2118", belly = "C8C2B4", ring = "E2D6B0", blade = "EEE8D8", black = "0C0D0E", white = "FFFFFF" },
	body = { len = 4.2, w = 1.6, h = 1.8, float = 1.5, belly = { color = "belly", h = 0.35 } },
	head = { len = 1.9, w = 1.9, h = 2.0, up = 0.05, color = "bone",
		jaw = { len = 1.6, w = 1.5, h = 0.5, fwd = 0.25, color = "plate" } },
	tail = { len = 1.4, w = 1.0, h = 1.1, seg2 = { len = 0.8, w = 0.6, h = 0.7 } },
	fluke = { span = 2.8, len = 1.0, t = 0.16, fork = 34 },
	fin = { len = 1.1, w = 0.6, t = 0.14, at = 0.2, v = -0.6, droop = 30, sweep = 35 },
	dorsal = { h = 1.1, len = 1.1, t = 0.16, at = 0.4, shape = "wedge" },
	add = { Head = head, Jaw = jaw },
}
