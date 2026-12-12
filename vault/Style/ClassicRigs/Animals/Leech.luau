-- Leech (v1, 2026-11-27): Crawler template, inching (crawl = "inch"). Flat dark olive-black body, widest in the middle
-- and narrow at both ends (the template only tapers toward the tail, so the middle segments carry a wider, thinner
-- flank box), two orange stripes along the back and an orange line on each wide flank, a round sucker disc on the
-- front of the small head and a bigger one under the tail end. No eyes, no legs.
local SEGS, W, H, LEN, TAPER, FROM = 9, 0.95, 0.42, 0.85, 0.85, 7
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
local extra = { 0, 0.35, 0.55, 0.85, 0.85, 0.75, 0.55, 0.3, 0 }
local add = {
	Head = {
		{ "cyl", { 0.5, 0.12 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.04, color = "sucker", mat = "smooth" },
	},
}
for i = 1, SEGS do
	local s = segs[i]
	local b, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[b] = add[b] or {}
	local list = add[b]
	if extra[i] > 0 then
		table.insert(list, { "box", { s.w + extra[i], s.h * ((i == 8) and 0.5 or 0.6), s.len * 0.9 }, { 0, 0, 0 }, "base", rel = host, name = "flank" })
		if extra[i] >= 0.5 then
			table.insert(list, { "box", { 0.1, s.len * 0.7, 0.08 }, on = "flank", face = "top", uv = { 0.88, 0 }, sink = 0.03, color = "stripe", mirror = true })
		end
	end
	-- stripes at a fixed distance from the middle (odd 0.12-0.28, even 0.14-0.24) so neighbours never share a side plane
	local sw, x = (i % 2 == 0) and 0.1 or 0.16, (i % 2 == 0) and 0.19 or 0.2
	x = x * math.min(1, s.w / 0.85)
	table.insert(list, { "box", { sw, s.len * 0.9, 0.1 }, on = host, face = "top", uv = { x / (s.w / 2), 0 }, sink = 0.05, color = "stripe", mirror = true })
end
-- rear sucker: a flat disc under the tail end, wider than the last segment
table.insert(add["Seg" .. (SEGS - 1)], { "cyl", { 0.95, 0.1 }, on = "seg" .. (SEGS - 1), face = "bottom", uv = { 0, -0.4 }, sink = 0.02, color = "sucker", mat = "smooth" })
return {
	archetype = "Crawler",
	name = "Leech",
	crawl = "inch",
	scale = 0.85,
	palette = { base = "2A2C1A", stripe = "E8822A", sucker = "5C5830" },
	body = { segs = SEGS, len = LEN, w = W, h = H, overlap = 0.25, taper = TAPER, taperFrom = FROM, lift = 0.1 },
	head = { len = 0.55, w = 0.6, h = 0.3, up = 0.04 },
	add = add,
}
