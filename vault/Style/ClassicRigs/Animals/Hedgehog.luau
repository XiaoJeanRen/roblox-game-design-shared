-- Hedgehog (v1, 2026-11-27, Opus batch): Quadruped template. Small and round: a tall short dark-brown body covered
-- on the top, sides and back in lighter spike triangles, pale cream face, chest and belly, a small head with a
-- narrow pointed snout and black nose, tiny round ears and stubby legs.
local body = {}
local S = { 0.42, 0.5, 0.5 }

-- spikes on the top (v = forward), turned to read as triangles from the side; rows staggered, with gaps so
-- each one reads on its own
for i, v in { -0.8, -0.27, 0.27, 0.8 } do
	local us = (i % 2 == 1) and { -0.62, 0, 0.62 } or { -0.31, 0.31 }
	for _, u in us do
		table.insert(body, { "box", S, on = "body", face = "top", uv = { u, v }, sink = 0.25, rot = { 45, 0, 0 }, color = "spike" })
	end
end
-- spikes on the sides (u = forward), turned to read as triangles from the front; two staggered rows
for r, v in { 0.55, 0.0 } do
	local off = (r == 2) and 0.2 or 0
	for _, u in { -0.65, -0.25, 0.15, 0.55 } do
		table.insert(body, { "box", { 0.42, 0.46, 0.46 }, on = "body", face = "right", uv = { u + off, v }, sink = 0.23, rot = { 45, 0, 0 }, color = "spike", mirror = true })
	end
end
-- spikes on the back face, pointing back (kept off the tail)
for _, uv in { { -0.55, 0.55 }, { 0, 0.6 }, { 0.55, 0.55 }, { -0.6, 0.05 }, { 0.6, 0.05 } } do
	table.insert(body, { "box", S, on = "body", face = "back", uv = uv, sink = 0.22, rot = { 45, 0, 0 }, color = "spike" })
end
-- pale belly and chest
table.insert(body, { "box", { 1.2, 1.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" })
table.insert(body, { "box", { 1.3, 1.0, 0.14 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "pale" })

local spikeCap = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(spikeCap, { "box", { 0.32, 0.4, 0.4 }, on = "cap", face = "top", uv = { u, 0 }, sink = 0.2, rot = { 45, 0, 0 }, color = "spike" })
end

local head = {
	{ "box", { 0.28, 0.24, 0.2 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.28, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
	-- tiny round ears
	{ "box", { 0.3, 0.22, 0.28 }, on = "skull", face = "top", uv = { 0.7, -0.1 }, sink = 0.08, color = "base", name = "ear", mirror = true },
	{ "box", { 0.18, 0.12, 0.12 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.06, color = "pink", mirror = true },
	-- dark spiny cap over the back of the head
	{ "box", { 1.3, 0.5, 0.5 }, on = "skull", face = "top", uv = { 0, -0.6 }, sink = 0.15, color = "base", name = "cap" },
}
for _, p in spikeCap do table.insert(head, p) end

return {
	archetype = "Quadruped",
	name = "Hedgehog",
	scale = 0.85,
	palette = { base = "452A16", spike = "9A6A3E", pale = "EAD3AC", black = "121212", white = "FFFFFF", hoof = "3A2414", pink = "E89A9A" },
	body = { len = 2.5, w = 2.1, h = 1.7 },
	leg = { len = 0.45, thick = 0.5, depth = 0.55, hoofH = 0.2, out = 0.05, inset = 0.25, color = "pale" },
	neck = { len = 0.8, w = 0.95, d = 0.95, angle = 88, at = -0.05, color = "pale" },
	head = { w = 1.2, h = 1.0, len = 0.9, pitch = 0, up = 0.2, fwd = 0.3, color = "pale", muzzle = { w = 0.48, h = 0.4, len = 0.95, v = -0.35, sink = 0.2 } },
	add = { Body = body, Head = head },
}
