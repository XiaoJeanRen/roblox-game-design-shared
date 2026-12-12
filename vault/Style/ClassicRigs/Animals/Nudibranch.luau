-- Nudibranch (v1, 2026-11-27): Crawler template, inching (crawl = "inch"). Low flat electric-blue sea slug with a
-- yellow-orange stripe along both lower edges, two orange ribbed horn stalks (rhinophores) on the head, short oral
-- feelers in front, and a flower-like tuft of feathery white gills standing up on the rear back.
local SEGS, W, H, LEN, TAPER, FROM = 6, 1.3, 0.6, 0.85, 0.75, 5
-- the same sizes the template computes (taper, then -0.1 when a neighbour would match)
local segs = {}
for i = 1, SEGS do
	local k = (i >= FROM) and TAPER ^ (i - FROM + 1) or 1
	local s = { w = W * k, h = H * k }
	if i > 1 then
		if math.abs(s.w - segs[i - 1].w) < 0.04 then s.w -= 0.1 end
		if math.abs(s.h - segs[i - 1].h) < 0.04 then s.h -= 0.1 end
	end
	segs[i] = s
end
local add = {
	Head = {
		-- rhinophores: orange stalks with deep-blue rib rings
		{ "box", { 0.16, 0.16, 0.75 }, on = "skull", face = "top", uv = { 0.45, -0.1 }, sink = 0.1, rot = { 0, 0, -10 }, color = "edge", mat = "smooth", name = "rhino", mirror = true },
		{ "box", { 0.26, 0.07, 0.26 }, rel = "rhino", at = { 0, -0.05, 0 }, color = "deep", mat = "smooth", mirror = true },
		{ "box", { 0.24, 0.07, 0.24 }, rel = "rhino", at = { 0, 0.1, 0 }, color = "deep", mat = "smooth", mirror = true },
		{ "box", { 0.22, 0.07, 0.22 }, rel = "rhino", at = { 0, 0.25, 0 }, color = "deep", mat = "smooth", mirror = true },
		-- oral feelers
		{ "box", { 0.12, 0.12, 0.4 }, on = "skull", face = "front", uv = { 0.6, -0.4 }, sink = 0.06, rot = { -10, -20, 0 }, color = "edge", mat = "smooth", mirror = true },
		-- small eyes
		{ "box", { 0.14, 0.14, 0.1 }, on = "skull", face = "front", uv = { 0.35, 0.3 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
	},
}
for i = 1, SEGS do
	local bone, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[bone] = add[bone] or {}
	-- yellow-orange edge stripe low on both sides (protrudes 0.09, so it never lands on a neighbour's side plane)
	local len = LEN * ((i % 2 == 0) and 0.8 or 0.9)
	table.insert(add[bone], { "box", { len, 0.13, 0.14 }, on = host, face = "right", uv = { 0, -0.55 }, sink = 0.05, color = "edge", mirror = true })
end
-- gill flower on the rear back (Seg4 = 5th segment): six feathery plumes leaning outward round a short stem
local gills = {}
table.insert(gills, { "box", { 0.4, 0.4, 0.2 }, on = "seg4", face = "top", uv = { 0, 0 }, sink = 0.05, color = "deep", name = "gstem" })
local ring = {
	{ 0.0, 0.6, { -35, 0, 0 } }, { 0.0, -0.6, { 35, 0, 0 } },
	{ 0.55, 0.3, { -20, 0, 32 } }, { -0.55, 0.3, { -20, 0, -32 } },
	{ 0.55, -0.3, { 20, 0, 32 } }, { -0.55, -0.3, { 20, 0, -32 } },
}
for j, r in ring do
	local nm = "plume" .. j
	table.insert(gills, { "box", { 0.13, 0.13, 0.85 }, on = "gstem", face = "top", uv = { r[1], r[2] }, sink = 0.12, rot = r[3], color = "white", name = nm })
	table.insert(gills, { "box", { 0.2, 0.2, 0.14 }, on = nm, face = "top", uv = { 0, 0 }, sink = 0.05, color = "edge", mat = "smooth" })
end
for _, p in gills do table.insert(add.Seg4, p) end
return {
	archetype = "Crawler",
	name = "Nudibranch",
	crawl = "inch",
	scale = 1,
	palette = { base = "1E5BFF", edge = "FF8A14", deep = "0E2A80", white = "F4F4F4", black = "0A0A14" },
	body = { segs = SEGS, len = LEN, w = W, h = H, overlap = 0.15, taper = TAPER, taperFrom = FROM, lift = 0.08 },
	head = { len = 0.6, w = 1.0, h = 0.5, up = 0.1 },
	add = add,
}
