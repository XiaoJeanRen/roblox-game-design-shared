-- Mosquito (v1, 2026-11-27): Flyer template. Small grey-brown thorax with pale back stripes, a thin waist (the tail
-- bone's main box) and a long slim abdomen with pale bands, small head with big dark eyes, a very long straight smooth
-- needle proboscis with two short palps, short feelers, three pairs of very long thin legs hanging down and back with
-- pale bands (a loop), two narrow pale wings raised and swept back with a dark vein.
local body = {
	{ "box", { 0.16, 0.8, 0.14 }, on = "body", face = "top", uv = { 0.45, 0 }, sink = 0.07, color = "pale", mirror = true },
}
-- long legs: front, middle, hind pair, each tilted further back; pale bands along each
for i, l in { { v = 0.6, len = 2.1, a = 18 }, { v = 0.0, len = 2.4, a = -22 }, { v = -0.6, len = 2.8, a = -55 } } do
	local nm = "leg" .. i
	table.insert(body, { "box", { 0.09, 0.09, l.len }, on = "body", face = "bottom", uv = { 0.45, l.v }, sink = 0.35, rot = { l.a, 0, 14 },
		color = "dark", mat = "smooth", name = nm, mirror = true })
	for _, y in { 0.15, -0.55 } do
		table.insert(body, { "box", { 0.15, 0.18, 0.15 }, { 0, y * l.len / 2, 0 }, "pale", rel = nm, mat = "smooth", mirror = true })
	end
end

local abd = {
	{ "box", { 0.62, 0.56, 2.4 }, { 0, -0.12, 1.4 }, "base", rel = "tail", rot = { 8, 0, 0 }, name = "abd" },
	{ "box", { 0.4, 0.36, 0.4 }, { 0, 0, 1.3 }, "dark", rel = "abd" },
}
for _, z in { -0.75, -0.25, 0.25, 0.75 } do
	table.insert(abd, { "box", { 0.7, 0.64, 0.16 }, { 0, 0, z }, "pale", rel = "abd" })
end

return {
	archetype = "Flyer",
	name = "Mosquito",
	scale = 0.8,
	palette = { base = "6A5847", dark = "2E2620", pale = "D9CDB4", wing = "C8D0D4", vein = "4A4038", black = "141110", white = "FAF8F0" },
	body = { len = 1.2, w = 0.9, h = 1.0, float = 3.4 },
	head = { len = 0.7, w = 0.8, h = 0.75, up = 0.1 },
	wing = { span = 0.5, chord = 0.45, t = 0.1, at = 0.35, v = 0.9, back = 0, color = "wing" },
	tail = { len = 0.5, w = 0.3, t = 0.3, up = -0.05 },
	add = {
		Body = body,
		Head = {
			-- big dark eyes wrapping the front corners, with a glint
			{ "box", { 0.34, 0.5, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.4, 0.5, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.2 }, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- needle proboscis straight ahead and two short palps beside it
			{ "box", { 0.1, 0.1, 2.0 }, on = "skull", face = "front", uv = { 0, -0.4 }, sink = 0.1, color = "dark", mat = "smooth" },
			{ "box", { 0.08, 0.08, 0.6 }, on = "skull", face = "front", uv = { 0.28, -0.45 }, sink = 0.08, color = "dark", mat = "smooth", mirror = true },
			-- short feelers
			{ "box", { 0.07, 0.07, 0.8 }, on = "skull", face = "top", uv = { 0.3, 0.6 }, sink = 0.1, rot = { -40, 0, -18 }, color = "dark", mirror = true },
		},
		Wing = {
			{ "box", { 2.2, 0.08, 0.72 }, { 1.0, 0.25, 0.4 }, "wing", rel = "wing", rot = { 0, -25, 16 }, name = "blade" },
			{ "box", { 1.6, 0.12, 0.1 }, on = "blade", face = "top", uv = { -0.05, 0.6 }, sink = 0.06, color = "vein" },
		},
		Tail = abd,
	},
}
