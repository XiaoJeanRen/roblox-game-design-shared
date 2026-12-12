-- Tapeworm (v1, 2026-11-27): Crawler template, slithering. Long flat ribbon of many square segments (the template
-- cannot grow toward the tail without the height falling apart, so each segment carries a flat plate that gets
-- 0.07 wider per segment), a tiny knob head with a ring of small dark hooks. Pale yellow-white in two clear tones.
local SEGS, LEN = 13, 0.5
local add = {
	Head = {
		{ "box", { 0.06, 0.08, 0.1 }, on = "skull", face = "top", uv = { 0.55, 0.3 }, sink = 0.04, color = "hook", mat = "smooth", mirror = true },
		{ "box", { 0.06, 0.08, 0.1 }, on = "skull", face = "top", uv = { 0.55, -0.4 }, sink = 0.05, color = "hook", mat = "smooth", mirror = true },
	},
}
for i = 1, SEGS do
	local b, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[b] = add[b] or {}
	table.insert(add[b], { "box", { 0.45 + i * 0.07, 0.1, LEN * 0.8 }, { 0, 0, 0 }, (i % 2 == 0) and "alt" or "base", rel = host, name = "plate" })
end
return {
	archetype = "Crawler",
	name = "Tapeworm",
	crawl = "slither",
	scale = 1,
	palette = { base = "EEE6BC", alt = "CDBF80", hook = "3A2E1E" },
	body = { segs = SEGS, len = LEN, w = 0.4, h = 0.22, overlap = 0.06, taper = 1, taperFrom = 1, alt = "alt" },
	head = { len = 0.26, w = 0.26, h = 0.22, up = 0.02 },
	add = add,
}
