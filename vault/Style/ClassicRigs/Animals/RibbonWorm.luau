-- RibbonWorm (v1, 2026-11-27): Crawler template, slithering. Extremely long thin smooth worm of 13 long segments,
-- bright orange with a pale stripe running along the back (one short stripe per segment, widths alternating
-- 0.08 / 0.1 so neighbours never share a plane), a slightly wider flat head that carries the stripe too.
local SEGS, LEN = 13, 0.9
local add = {
	Head = {
		{ "box", { 0.1, 0.36, 0.08 }, on = "skull", face = "top", uv = { 0, 0 }, sink = 0.03, color = "stripe" },
	},
}
for i = 1, SEGS do
	local b, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[b] = add[b] or {}
	table.insert(add[b], { "box", { (i % 2 == 0) and 0.08 or 0.1, LEN * 0.7, 0.08 }, on = host, face = "top", uv = { 0, 0 }, sink = 0.03, color = "stripe" })
end
return {
	archetype = "Crawler",
	name = "RibbonWorm",
	crawl = "slither",
	scale = 1,
	palette = { base = "C85414", stripe = "F2DDB0" },
	body = { segs = SEGS, len = LEN, w = 0.34, h = 0.26, overlap = 0.14, taper = 0.96, taperFrom = 9 },
	head = { len = 0.55, w = 0.5, h = 0.2, up = 0.03 },
	add = add,
}
