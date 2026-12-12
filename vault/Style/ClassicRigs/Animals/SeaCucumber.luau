-- SeaCucumber (v1, 2026-11-27): Crawler template, inching (crawl = "inch"). Fat dark red-brown sausage body with
-- staggered blunt pale-tipped bumps on top and sides, a short blunt head with a ring of short feathery feelers around
-- the mouth, a paler underside strip.
local SEGS = 6
local add = {
	Head = {
		{ "box", { 0.5, 0.5, 0.1 }, on = "skull", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "mouth" },
	},
}
-- ring of feelers around the mouth: top, bottom and sides, each a stalk with a pale frond tip
local ring = {
	{ uv = { 0, 0.42 }, rot = { 0, 0, 0 } }, { uv = { 0, -0.42 }, rot = { 0, 0, 0 } },
	{ uv = { 0.42, 0 }, rot = { 0, 0, 0 } }, { uv = { -0.42, 0 }, rot = { 0, 0, 0 } },
	{ uv = { 0.32, 0.32 }, rot = { 0, 0, 45 } }, { uv = { -0.32, 0.32 }, rot = { 0, 0, -45 } },
	{ uv = { 0.32, -0.32 }, rot = { 0, 0, -45 } }, { uv = { -0.32, -0.32 }, rot = { 0, 0, 45 } },
}
for i, r in ring do
	local th = (i % 2 == 0) and 0.12 or 0.16
	table.insert(add.Head, { "box", { th, th, 0.8 }, on = "skull", face = "front", uv = r.uv, sink = 0.06, color = "base", name = "feel" .. i })
	table.insert(add.Head, { "box", { 0.36, 0.36, 0.14 + i * 0.01 }, on = "feel" .. i, face = "front", uv = { 0, 0 }, sink = 0.04, rot = r.rot, color = "pale", mat = "smooth" })
end
-- blunt bumps: two on top of each segment (staggered), one per side, belly strip
for i = 1, SEGS do
	local bone, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[bone] = add[bone] or {}
	local off = (i % 2 == 0) and 0.2 or -0.2
	table.insert(add[bone], { "box", { 0.38, 0.38, 0.3 }, on = host, face = "top", uv = { 0.28, off }, sink = 0.08, color = "bump", mirror = true })
	table.insert(add[bone], { "box", { 0.34, 0.34, 0.24 }, on = host, face = "right", uv = { -off, 0.1 }, sink = 0.07, color = "bump", mirror = true })
	table.insert(add[bone], { "box", { 0.9, 0.7, 0.12 }, on = host, face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "belly" })
end
return {
	archetype = "Crawler",
	name = "SeaCucumber",
	crawl = "inch",
	scale = 0.9,
	palette = { base = "3A1A12", bump = "5E3224", belly = "8A6048", pale = "D8B898", black = "140A08" },
	body = { segs = SEGS, len = 1.2, w = 1.6, h = 1.4, overlap = 0.3, taper = 0.92, taperFrom = 5, lift = 0.1 },
	head = { len = 0.7, w = 1.3, h = 1.15, up = 0.12 },
	add = add,
}
