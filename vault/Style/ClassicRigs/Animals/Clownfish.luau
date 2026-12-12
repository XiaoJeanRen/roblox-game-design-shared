-- Clownfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Small stubby orange fish with three white bands
-- edged in black (head, mid body, tail base), rounded orange fins with black edges, big black eyes.
local function band(host, w, h, z)
	return {
		{ "box", { w + 0.1, h + 0.1, 0.42 }, { 0, 0, z }, "white", rel = host },
		{ "box", { w + 0.18, h + 0.18, 0.12 }, { 0, 0, z - 0.27 }, "black", rel = host },
		{ "box", { w + 0.18, h + 0.18, 0.12 }, { 0, 0, z + 0.27 }, "black", rel = host },
	}
end
local BW, BH, HW, HH, TW, TH = 1.4, 1.8, 1.25, 1.6, 1.0, 1.3
local body = band("body", BW, BH, 0.05)
local head = band("skull", HW, HH, 0.3)
table.remove(head, 3) -- the back edge would sit on the body's front face
local tail = band("tail", TW, TH, -0.05)
table.insert(body, { "box", { 0.32, 1.58, 0.14 }, on = "dorsal", face = "top", uv = { 0, 0 }, sink = 0.07, color = "black" })
table.insert(head, { "box", { 0.52, 0.52, 0.16 }, on = "skull", face = "right", uv = { 0.55, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.45, 0.12, 0.09 }, on = "snout", face = "front", uv = { 0, -0.2 }, color = "black", mat = "smooth" })
-- black edges on the rounded fins
local fin = {
	{ "box", { 0.18, 0.21, 0.86 }, { 0.42, 0, 0 }, "black", rel = "fin" },
}
return {
	archetype = "Swimmer",
	name = "Clownfish",
	scale = 0.75,
	palette = { base = "F06A12", white = "F7F5EF", black = "15110E", shine = "FFFFFF" },
	body = { len = 2.2, w = BW, h = BH, float = 1.4 },
	head = { len = 1.1, w = HW, h = HH, up = 0.0,
		snout = { len = 0.35, w = 0.8, h = 0.6, v = -0.25, sink = 0.3 } },
	tail = { len = 0.9, w = TW, h = TH, seg2 = { len = 0.5, w = 0.55, h = 0.8 } },
	fluke = { span = 1.9, len = 0.9, t = 0.2, fork = 12 },
	fin = { len = 0.9, w = 0.8, t = 0.15, at = 0.25, v = -0.4, droop = 30, sweep = 20 },
	dorsal = { h = 0.55, len = 1.5, t = 0.2, at = 0.55, shape = "box" },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
		Fin = fin,
	},
}
