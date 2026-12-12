-- Snail (v1, 2026-11-27): Crawler template, inching (crawl = "inch"). Short pale body with two eye stalks and two short
-- feelers, a big stepped shell riding on the second segment (Seg1): stacked boxes, with a stepped spiral of
-- swirl-coloured squares on both sides.
local add = {
	Head = {
		{ "box", { 0.14, 0.14, 1.0 }, on = "skull", face = "top", uv = { 0.4, 0 }, sink = 0.1, rot = { 0, 0, -12 }, color = "base", name = "stalk", mirror = true },
		{ "box", { 0.28, 0.28, 0.28 }, on = "stalk", face = "top", uv = { 0, 0 }, sink = 0.08, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.12, 0.12, 0.4 }, on = "skull", face = "front", uv = { 0.5, -0.4 }, sink = 0.08, rot = { -15, -15, 0 }, color = "base", mirror = true },
		{ "box", { 0.3, 0.07, 0.08 }, on = "skull", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth" },
	},
	Seg1 = {
		-- the shell: three stacked boxes, each smaller and further back
		{ "box", { 1.4, 1.8, 1.3 }, on = "seg1", face = "top", uv = { 0, -0.2 }, sink = 0.1, color = "shell", name = "shell1" },
		{ "box", { 1.16, 1.3, 0.5 }, on = "shell1", face = "top", uv = { 0, -0.15 }, sink = 0.05, color = "shell", name = "shell2" },
		{ "box", { 0.84, 0.8, 0.36 }, on = "shell2", face = "top", uv = { 0, -0.1 }, sink = 0.05, color = "swirl", name = "shell3" },
		-- the stepped spiral on both sides
		{ "box", { 1.5, 1.1, 0.14 }, on = "shell1", face = "right", uv = { -0.05, 0.05 }, sink = 0.05, color = "swirl", name = "sp1", mirror = true },
		{ "box", { 1.05, 0.78, 0.14 }, on = "sp1", face = "right", uv = { 0.15, 0.12 }, sink = 0.05, color = "shell", name = "sp2", mirror = true },
		{ "box", { 0.64, 0.48, 0.14 }, on = "sp2", face = "right", uv = { -0.15, 0.12 }, sink = 0.05, color = "swirl", name = "sp3", mirror = true },
		{ "box", { 0.28, 0.24, 0.14 }, on = "sp3", face = "right", uv = { 0.1, -0.1 }, sink = 0.05, color = "dark", mirror = true },
		{ "box", { 1.0, 0.14, 0.1 }, on = "shell1", face = "back", uv = { 0, 0.45 }, sink = 0.05, color = "swirl" },
	},
}
return {
	archetype = "Crawler",
	name = "Snail",
	crawl = "inch",
	scale = 0.8,
	palette = { base = "D2B98E", shell = "86401A", swirl = "F2BC5E", dark = "40190A", black = "15110D" },
	body = { segs = 5, len = 1.0, w = 1.1, h = 0.8, overlap = 0.25, taper = 0.82, taperFrom = 3, taperLen = true, lift = 0.05 },
	head = { len = 0.9, w = 0.95, h = 0.85, up = 0.08 },
	add = add,
}
