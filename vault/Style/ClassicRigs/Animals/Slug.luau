-- Slug (v1, 2026-11-27): Crawler template, inching (crawl = "inch"). Fat orange-brown body tapering to a pointed tail,
-- a darker mantle hump over the front half, two long eye stalks with black tips and two short feelers, a pale foot
-- strip along the underside of every segment.
local SEGS, W, LEN, TAPER = 7, 1.5, 1.2, 0.88
local add = {
	Body = {
		{ "box", { 1.36, 1.0, 0.36 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.06, color = "mantle", name = "mantle" },
		{ "box", { 1.0, 0.7, 0.2 }, on = "mantle", face = "top", uv = { 0, 0 }, sink = 0.05, color = "mantle" },
	},
	Seg1 = {
		{ "box", { 1.1, 0.8, 0.3 }, on = "seg1", face = "top", uv = { 0, 0.15 }, sink = 0.06, color = "mantle" },
	},
	Head = {
		{ "box", { 0.15, 0.15, 1.15 }, on = "skull", face = "top", uv = { 0.42, -0.1 }, sink = 0.1, rot = { 0, 0, -12 }, color = "base", name = "stalk", mirror = true },
		{ "box", { 0.3, 0.3, 0.3 }, on = "stalk", face = "top", uv = { 0, 0 }, sink = 0.08, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.13, 0.13, 0.45 }, on = "skull", face = "front", uv = { 0.5, -0.45 }, sink = 0.08, rot = { -15, -15, 0 }, color = "base", mirror = true },
		{ "box", { 0.34, 0.07, 0.08 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.03, color = "black", mat = "smooth" },
	},
}
-- pale foot strip under every segment, a little wider than the segment (sizes follow the template's taper)
for i = 1, SEGS do
	local k = (i >= 2) and TAPER ^ (i - 1) or 1
	local bone, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[bone] = add[bone] or {}
	table.insert(add[bone], { "box", { W * k * 1.1, LEN * k * 0.95, 0.14 }, on = host, face = "bottom", uv = { 0, 0 }, sink = 0.06, color = "foot" })
end
return {
	archetype = "Crawler",
	name = "Slug",
	crawl = "inch",
	scale = 0.85,
	palette = { base = "C4652A", mantle = "7A3816", foot = "EED6AE", black = "16100C" },
	body = { segs = SEGS, len = LEN, w = W, h = 1.1, overlap = 0.25, taper = TAPER, taperFrom = 2, taperLen = true, lift = 0.08 },
	head = { len = 1.0, w = 1.3, h = 0.9, up = 0.1 },
	add = add,
}
