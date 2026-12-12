-- Betta (v1, 2026-11-27): Swimmer template, side-to-side swim. A small deep-red body with huge flowing fins: a big
-- fan tail (a centre plate and two lobes, hand-placed in add.Tail), a long swept dorsal and a long hanging belly
-- fin. Every big fin is a red plate on a slightly bigger, thinner blue plate, so the fins shade to blue at the edges.
local function fin(list, size, at, rot)
	-- red plate on a bigger, thinner blue plate with the same centre, relative to the body / tail centre.
	-- Body fins and tail fins overlap from the side, so they use different thicknesses (no shared side planes).
	local t = list.thick
	table.insert(list, { "box", { t[1], size[1], size[2] }, at, "red", rel = list.host, rot = rot })
	table.insert(list, { "box", { t[2], size[1] + 0.4, size[2] + 0.4 }, at, "blue", rel = list.host, rot = rot })
end
local body = { host = "body", thick = { 0.12, 0.04 } }
fin(body, { 1.2, 1.4 }, { 0, 0.95, 0.3 }, { 20, 0, 0 })      -- long swept dorsal
fin(body, { 1.6, 1.5 }, { 0, -1.15, 0.25 }, { -15, 0, 0 })  -- long hanging belly fin
-- a few blue scales towards the back of the body
for _, u in { -0.25, -0.6 } do
	table.insert(body, { "box", { 0.22, 0.22, 0.14 }, on = "body", face = "right", uv = { u, 0.1 }, sink = 0.07, color = "blue", mirror = true })
end
body.host, body.thick = nil, nil
local tail = { host = "tail", thick = { 0.3, 0.2 } }
fin(tail, { 2.0, 1.6 }, { 0, 0, 1.0 }, { 0, 0, 0 })          -- fan centre
fin(tail, { 1.4, 1.4 }, { 0, 0.85, 0.85 }, { 28, 0, 0 })     -- upper lobe
fin(tail, { 1.4, 1.4 }, { 0, -0.85, 0.85 }, { -28, 0, 0 })   -- lower lobe
tail.host, tail.thick = nil, nil
local head = {
	{ "box", { 0.32, 0.32, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
	{ "box", { 0.3, 0.1, 0.09 }, on = "skull", face = "front", uv = { 0, 0.1 }, color = "black", mat = "smooth" },
}
return {
	archetype = "Swimmer",
	name = "Betta",
	scale = 0.7,
	palette = { base = "8E0E1E", red = "B0122A", blue = "2341B0", black = "0C0608", shine = "FFFFFF" },
	body = { len = 1.8, w = 0.8, h = 1.0, float = 2.0 },
	head = { len = 0.7, w = 0.74, h = 0.86, up = 0.04 },
	tail = { len = 0.5, w = 0.5, h = 0.7 },
	fin = { len = 1.2, w = 0.18, t = 0.1, at = 0.3, v = -0.7, droop = 68, sweep = 15, color = "red" },
	add = { Body = body, Head = head, Tail = tail },
}
