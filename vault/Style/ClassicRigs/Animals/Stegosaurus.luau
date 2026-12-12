-- Stegosaurus (v1, 2026-11-27, Opus batch): Quadruped template. Ochre-brown body with a pale belly and a tall
-- arched back (a 1-stud hump over most of the body), two staggered rows of big red-orange diamond plates, small low
-- head on a forward neck, thick hind legs, long raised tail ending in four ivory spikes.
local tail = {}

-- arched back
local body = {
	{ "box", { 2.3, 3.8, 1.0 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.1, color = "base", name = "hump" },
	{ "box", { 1.8, 3.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
}
-- diamond plates: two staggered rows, bigger in the middle (box turned 45 degrees, seen from the side)
for _, p in { { -0.35, -0.85, 1.0 }, { -0.35, 0, 1.25 }, { -0.35, 0.85, 1.0 }, { 0.35, -0.42, 1.5 }, { 0.35, 0.42, 1.55 } } do
	local a = p[3]
	table.insert(body, { "box", { 0.2, a, a }, on = "hump", face = "top", uv = { p[1], p[2] }, sink = a * 0.12, rot = { 45, 0, 0 }, color = "plate", mat = "smooth" })
end

-- tail: back face points up; bottom face is the far end
table.insert(tail, { "box", { 0.6, 0.6, 1.5 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "base", name = "t2" })
for _, v in { 0.4, -0.1 } do
	table.insert(tail, { "box", { 0.2, 0.6, 0.6 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.2, rot = { 45, 0, 0 }, color = "plate", mat = "smooth" })
end
-- four spikes near the tip, out and up
for _, v in { 0.35, -0.35 } do
	table.insert(tail, { "box", { 0.22, 0.22, 1.3 }, on = "t2", face = "right", uv = { 0.2, v }, sink = 0.1, rot = { 0, -30, 0 }, color = "horn", mat = "smooth", mirror = true })
end

local nails = {}
for _, u in { -0.5, 0.5 } do
	table.insert(nails, { "box", { 0.24, 0.2, 0.14 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.05, color = "horn", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Stegosaurus",
	scale = 1.0,
	palette = { base = "6E5530", belly = "D9C79A", plate = "B8402A", horn = "EFE6CF", beak = "3A2C1C", black = "120F0D", white = "FFFFFF", hoof = "5C4624" },
	body = { len = 4.8, w = 2.6, h = 2.0 },
	leg = { len = 1.6, thick = 0.85, depth = 0.95, hoofH = 0.35, hind = { thick = 1.35, depth = 1.45, lean = 0 } },
	neck = { len = 1.5, w = 1.2, d = 1.1, angle = 98, at = -0.15 },
	head = { w = 1.3, h = 1.0, len = 1.5, pitch = 10, up = 0.1, fwd = 0.3, muzzle = { w = 0.9, h = 0.6, len = 0.6, v = -0.3, sink = 0.3, color = "beak" } },
	tail = { len = 2.8, thick = 0.95, angle = 100, at = 0.3 },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "right", uv = { -0.2, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Tail = tail,
		LegF = nails,
		LegB = nails,
	},
}
