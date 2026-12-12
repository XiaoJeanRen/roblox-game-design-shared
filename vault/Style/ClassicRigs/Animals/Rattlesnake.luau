-- Rattlesnake (v1, 2026-11-27): Crawler template, slither. Thick sandy body with a dark brown diamond (on a pale
-- outline diamond) on the back of every segment, dark and pale bands near the tail, a wide flat triangular head
-- (wide skull -> narrower cheek block -> narrow snout) with black heat pits and yellow slit eyes, and a rattle of
-- five pale ring segments stacked on the tail tip.
local SEGS, W, H, LEN, TAPER, FROM = 9, 1.6, 1.2, 1.25, 0.85, 5
-- segment sizes, same formula as the template
local segs = {}
for i = 1, SEGS do
	local k = (i >= FROM) and TAPER ^ (i - FROM + 1) or 1
	local s = { w = W * k, h = H * k, len = LEN }
	if i > 1 then
		if math.abs(s.w - segs[i - 1].w) < 0.04 then s.w -= 0.1 end
		if math.abs(s.h - segs[i - 1].h) < 0.04 then s.h -= 0.1 end
	end
	segs[i] = s
end
local add = {
	Head = {
		{ "box", { 1.6, 0.66, 0.35 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "base", name = "cheek" },
		{ "box", { 0.14, 0.14, 0.08 }, on = "cheek", face = "right", uv = { 0.1, 0.1 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.34, 0.26, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.35 }, color = "yellow", mat = "smooth", name = "eye", mirror = true },
		{ "box", { 0.08, 0.24, 0.09 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.5, 0.14, 0.1 }, on = "skull", face = "right", uv = { -0.25, 0.05 }, sink = 0.05, color = "dark" , mirror = true },
		{ "box", { 0.12, 0.12, 0.08 }, on = "snout", face = "front", uv = { 0.5, 0.3 }, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.12, 0.12, 0.08 }, on = "snout", face = "front", uv = { 0.75, -0.35 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.7, 0.9, 0.12 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.06, rot = { 0, 45, 0 }, color = "dark" },
		{ "box", { 0.18, 0.08, 0.55 }, on = "snout", face = "front", uv = { 0, -0.6 }, sink = 0.1, color = "tongue", mat = "smooth", name = "tongue" },
		{ "box", { 0.09, 0.08, 0.26 }, on = "tongue", face = "front", uv = { 0.75, 0 }, sink = 0.06, rot = { 0, -25, 0 }, color = "tongue", mat = "smooth" },
		{ "box", { 0.09, 0.08, 0.26 }, on = "tongue", face = "front", uv = { -0.75, 0 }, sink = 0.06, rot = { 0, 25, 0 }, color = "tongue", mat = "smooth" },
	},
}
local function bone(i) return (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1)) end
-- diamonds on the back of every segment but the last two
for i = 1, SEGS - 2 do
	local b, host = bone(i)
	add[b] = add[b] or {}
	local d = segs[i].w * 0.58
	table.insert(add[b], { "box", { d, d, 0.12 }, on = host, face = "top", uv = { 0, 0 }, sink = 0.06, rot = { 0, 45, 0 }, color = "pale", name = "dia" })
	table.insert(add[b], { "box", { d * 0.72, 0.16, d * 0.72 }, { 0, 0.04, 0 }, "dark", rel = "dia" })
end
-- dark / pale tail bands (wrap-around, 0.08 bigger than the segment)
for i = SEGS - 1, SEGS do
	local b, host = bone(i)
	add[b] = add[b] or {}
	table.insert(add[b], { "box", { segs[i].w + 0.08, segs[i].h + 0.08, 0.3 }, { 0, 0, 0.1 }, "dark", rel = host })
end
-- the rattle: five ring segments, alternating pale / beige, each on the back of the one before
local last, lastHost = bone(SEGS)
local rings = { { 0.5, 0.38 }, { 0.42, 0.32 }, { 0.46, 0.36 }, { 0.38, 0.28 }, { 0.32, 0.24 } }
local on = lastHost
for r, sz in rings do
	table.insert(add[last], { "box", { sz[1], sz[2], 0.24 }, on = on, face = "back", uv = { 0, 0 }, sink = (r == 1) and 0.06 or 0.04,
		color = (r % 2 == 1) and "rattle" or "rattle2", mat = "smooth", name = "r" .. r })
	on = "r" .. r
end
return {
	archetype = "Crawler",
	name = "Rattlesnake",
	scale = 0.8,
	palette = { base = "B08446", dark = "5A3818", pale = "F5ECD2", rattle = "F2E6C6", rattle2 = "B89E70", yellow = "E8C640", black = "141008", tongue = "3A1A1C" },
	body = { segs = SEGS, len = LEN, w = W, h = H, taper = TAPER, taperFrom = FROM },
	head = { len = 1.5, w = 2.3, h = 0.8, up = 0.14, snout = { len = 0.85, w = 0.9, h = 0.5, v = -0.1, sink = 0.4 },
		jaw = { len = 1.4, w = 1.9, h = 0.25, fwd = 0.15, color = "pale" } },
	add = add,
}
