-- Narwhal (v1, 2026-11-27): Swimmer template, up-down swim. Pale mottled grey body with dark spots and a pale belly,
-- small rounded head (melon front as the template snout), no dorsal fin, small paddle flippers, level fluke, and one
-- very long straight tusk: a chain of tapering smooth segments with ring bands turned 45 degrees in turn (spiral).
local head = {
	{ "box", { 0.26, 0.26, 0.09 }, on = "skull", face = "right", uv = { 0.35, -0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
	{ "box", { 1.5, 1.2, 0.12 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.06, color = "belly" },
	{ "box", { 0.6, 0.08, 0.09 }, on = "skull", face = "right", uv = { 0.55, -0.6 }, color = "dark", mat = "smooth", mirror = true },
}
-- the tusk: segments chained on each other's front face, getting thinner, with a ring between each two
local host, w = "snout", 0.36
for i = 1, 5 do
	local seg = "tusk" .. i
	table.insert(head, { "box", { w, w, 0.8 }, on = host, face = "front", uv = (i == 1) and { -0.3, -0.25 } or { 0, 0 },
		sink = (i == 1) and 0.1 or 0.03, color = "tusk", mat = "smooth", name = seg })
	if i < 5 then
		local ring = "ring" .. i
		table.insert(head, { "box", { w + 0.07, w + 0.07, 0.12 }, on = seg, face = "front", uv = { 0, 0 }, sink = 0.03,
			spin = (i % 2 == 0) and 45 or 0, color = "band", mat = "smooth", name = ring })
		host = ring
	end
	w -= 0.035
end
-- mottling: dark spots on the back and on the upper sides (clear of the belly panel)
local body = {}
local topSpots = { { -0.5, 0.6 }, { 0.4, 0.3 }, { -0.2, -0.1 }, { 0.55, -0.45 }, { -0.55, -0.6 }, { 0.1, 0.75 } }
for _, p in topSpots do
	table.insert(body, { "box", { 0.32, 0.32, 0.1 }, on = "body", face = "top", uv = p, sink = 0.05, color = "spot" })
end
local sideSpots = { { 0.6, 0.45 }, { 0.15, 0.7 }, { -0.3, 0.35 }, { -0.7, 0.65 } }
for _, p in sideSpots do
	table.insert(body, { "box", { 0.3, 0.3, 0.1 }, on = "body", face = "right", uv = p, sink = 0.05, color = "spot", mirror = true })
end
local tail = {
	{ "box", { 0.28, 0.28, 0.1 }, on = "tail", face = "top", uv = { 0.3, 0.2 }, sink = 0.05, color = "spot" },
	{ "box", { 0.28, 0.28, 0.1 }, on = "tail", face = "top", uv = { -0.35, -0.4 }, sink = 0.05, color = "spot" },
}

return {
	archetype = "Swimmer",
	name = "Narwhal",
	scale = 0.82,
	swim = "updown",
	palette = { base = "625E58", belly = "CFCBC3", spot = "34312D", dark = "3A3733", black = "0E0F11", shine = "FFFFFF",
		tusk = "EDE5CC", band = "C9B98E" },
	body = { len = 4.4, w = 2.1, h = 2.0, float = 1.5, belly = { color = "belly", h = 0.35 } },
	head = { len = 1.8, w = 1.9, h = 1.7, up = 0.02,
		snout = { len = 0.45, w = 1.5, h = 1.2, v = 0.1, sink = 0.3 } },
	tail = { len = 2.0, w = 1.5, h = 1.4, seg2 = { len = 1.3, w = 0.9, h = 0.8 } },
	fluke = { span = 3.0, len = 1.0, t = 0.25, level = true, fork = 25 },
	fin = { len = 1.0, w = 0.6, t = 0.2, at = 0.2, v = -0.6, droop = 35, sweep = 30 },
	add = { Head = head, Body = body, Tail = tail },
}
