-- Worm (v1, 2026-11-27): Crawler template, inching (crawl = "inch"). Small pink earthworm of many short segments in
-- two clear pink tones, a pale raised saddle band near the front, a rounded small head with a tiny simple face.
local colors = {}
for i = 1, 12 do colors[i] = (i % 2 == 0) and "dark" or "base" end
colors[3], colors[4] = "saddle", "saddle"
local add = {
	Head = {
		{ "box", { 0.13, 0.16, 0.09 }, on = "skull", face = "front", uv = { 0.42, 0.3 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.24, 0.06, 0.08 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.03, color = "mouth", mat = "smooth" },
	},
	-- the saddle stands a little proud of the body all round
	Seg2 = {
		{ "box", { 0.86, 0.42, 0.08 }, on = "seg2", face = "top", uv = { 0, 0 }, sink = 0.02, color = "saddle" },
	},
	Seg3 = {
		{ "box", { 0.78, 0.42, 0.08 }, on = "seg3", face = "top", uv = { 0, 0 }, sink = 0.02, color = "saddle" },
	},
}
return {
	archetype = "Crawler",
	name = "Worm",
	crawl = "inch",
	scale = 0.7,
	palette = { base = "EE8FA2", dark = "C9607A", saddle = "F7BFCB", black = "1A1214", mouth = "7A2E3E" },
	body = { segs = 12, len = 0.62, w = 0.8, h = 0.66, overlap = 0.14, taper = 0.95, taperFrom = 7, colors = colors },
	head = { len = 0.7, w = 0.68, h = 0.58, up = 0.06 },
	add = add,
}
