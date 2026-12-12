-- SeaSnake (v1, 2026-11-27): Crawler template, slither. Even, untapered body of bold alternating yellow and black
-- bands (every second segment black and a little slimmer), a small black head with a yellow snout and yellow eye
-- patches, and a tail flattened into a tall paddle (a tall thin fin on the last two segments, black tip, yellow root).
local SEGS, W, H, LEN, PULSE = 10, 0.75, 0.7, 0.9, 0.14
local add = {
	Head = {
		{ "box", { 0.26, 0.24, 0.1 }, on = "skull", face = "right", uv = { 0.25, 0.3 }, color = "yellow", name = "patch", mirror = true },
		{ "box", { 0.13, 0.13, 0.1 }, on = "patch", face = "right", uv = { 0.2, 0 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.07, 0.07, 0.08 }, on = "snout", face = "front", uv = { 0.5, 0.4 }, color = "black", mat = "smooth", mirror = true },
	},
	-- tall paddle: yellow root fin on Seg8, black paddle on the last segment
	Seg8 = {
		{ "box", { 0.3, 1.05, LEN * 0.85 }, { 0, 0.16, 0.05 }, "yellow", rel = "seg8" },
	},
	Seg9 = {
		{ "box", { 0.18, 1.45, LEN * 1.25 }, { 0, 0.36, 0.25 }, "black", rel = "seg9", name = "paddle" },	},
}
return {
	archetype = "Crawler",
	name = "SeaSnake",
	scale = 1,
	palette = { yellow = "F2C81A", black = "18181C" },
	body = { segs = SEGS, len = LEN, w = W, h = H, overlap = 0.12, taperFrom = 99, pulse = PULSE, color = "yellow", alt = "black", lift = 0.05 },
	head = { len = 0.75, w = 0.6, h = 0.5, up = 0.12, color = "black", snout = { len = 0.3, w = 0.45, h = 0.3, v = -0.15, color = "yellow" } },
	add = add,
}
