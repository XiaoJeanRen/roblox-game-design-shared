-- Lugworm (v1, 2026-11-27): Crawler template, inching. Fat ringed front part (six full-size segments in two dark
-- brown-red tones), red gill tufts standing up in pairs along the middle segments, then a thin plain tail (strong
-- taper from segment 7). Small head with a dark mouth.
local add = {
	Head = {
		{ "box", { 0.26, 0.1, 0.08 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.03, color = "mouth", mat = "smooth" },
	},
}
for i = 3, 6 do
	local b, host = "Seg" .. (i - 1), "seg" .. (i - 1)
	add[b] = {
		{ "box", { 0.1, 0.1, 0.45 }, on = host, face = "top", uv = { 0.72, 0.3 }, sink = 0.05, color = "gill", mirror = true },
		{ "box", { 0.13, 0.13, 0.3 }, on = host, face = "top", uv = { 0.5, -0.3 }, sink = 0.06, color = "gill", mirror = true },
	}
end
return {
	archetype = "Crawler",
	name = "Lugworm",
	crawl = "inch",
	scale = 0.9,
	palette = { base = "4A221C", alt = "6E3328", gill = "D0302A", mouth = "1C0E0C" },
	body = { segs = 11, len = 0.55, w = 0.9, h = 0.75, overlap = 0.12, taper = 0.75, taperFrom = 7, alt = "alt" },
	head = { len = 0.45, w = 0.62, h = 0.52, up = 0.06 },
	add = add,
}
