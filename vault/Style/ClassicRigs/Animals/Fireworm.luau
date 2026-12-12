-- Fireworm (v1, 2026-11-27): Crawler template, slither. Flat wide orange-red sea worm with even segments, a fan of
-- three white bristles sticking out of both sides of every segment, small dark-red gill tufts along both back edges,
-- and a blunt square head with a red fleshy crest (caruncle) and small black eyes.
local SEGS, W, H, LEN = 9, 1.3, 0.45, 0.6
local add = {
	Head = {
		{ "box", { 0.3, 0.5, 0.16 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.05, color = "gill", name = "crest" },
		{ "box", { 0.2, 0.3, 0.12 }, on = "crest", face = "top", uv = { 0, 0 }, sink = 0.04, color = "gill" },
		{ "box", { 0.14, 0.14, 0.1 }, on = "skull", face = "top", uv = { 0.55, 0.55 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.5, 0.08, 0.08 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.03, color = "black", mat = "smooth" },
	},
}
for i = 1, SEGS do
	local bone, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[bone] = add[bone] or {}
	local even = (i % 2 == 0)
	-- bristle fan on both sides: two straight sticks and a middle one tilted up
	local bl = even and 0.42 or 0.5
	table.insert(add[bone], { "box", { 0.08, 0.08, bl }, on = host, face = "right", uv = { -0.45, 0 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
	table.insert(add[bone], { "box", { 0.08, 0.08, bl }, on = host, face = "right", uv = { 0.45, 0 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
	table.insert(add[bone], { "box", { 0.09, 0.09, bl + 0.08 }, on = host, face = "right", uv = { 0, 0.1 }, sink = 0.08, rot = { 0, 0, -25 }, color = "white", mat = "smooth", mirror = true })
	-- dark-red gill tuft on each back edge
	local g = even and 0.2 or 0.24
	table.insert(add[bone], { "box", { g, g, 0.14 }, on = host, face = "top", uv = { 0.72, 0 }, sink = 0.05, color = "gill", name = "gill", mirror = true })
	table.insert(add[bone], { "box", { g - 0.08, g - 0.08, 0.12 }, on = "gill", face = "top", uv = { 0, 0 }, sink = 0.04, color = "gill", mirror = true })
end
return {
	archetype = "Crawler",
	name = "Fireworm",
	scale = 1,
	palette = { base = "E03A1C", gill = "9A1414", white = "F6F2EA", black = "120A08" },
	body = { segs = SEGS, len = LEN, w = W, h = H, overlap = 0.1, taperFrom = 99, lift = 0.05 },
	head = { len = 0.5, w = 1.1, h = 0.42, up = 0.07 },
	add = add,
}
