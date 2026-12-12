-- Bull (v1, 2026-11-27, Opus batch): Quadruped template, no knees. Black fighting bull: deep chest, a huge
-- muscle hump over the shoulders and a thick neck, narrower hindquarters on slimmer hind legs, short head carried
-- low with forward-pointing pale horns with dark tips, grey muzzle with a smooth brass nose ring, tufted tail.
local head = {
	-- eyes: white ring, dark pupil
	{ "box", { 0.4, 0.38, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.25 }, color = "white", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.22, 0.26, 0.09 }, on = "eye", face = "front", uv = { -0.15, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- nostrils
	{ "box", { 0.22, 0.18, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.35 }, color = "black", mat = "smooth", mirror = true },
	-- brass nose ring hanging under the muzzle front
	{ "box", { 0.44, 0.09, 0.09 }, { 0, -0.12, -0.36 }, "brass", rel = "muzzle", mat = "smooth" },
	{ "box", { 0.09, 0.42, 0.09 }, { 0.18, -0.35, -0.36 }, "brass", rel = "muzzle", mat = "smooth", mirror = true },
	{ "box", { 0.44, 0.09, 0.09 }, { 0, -0.6, -0.36 }, "brass", rel = "muzzle", mat = "smooth" },
	-- horns: out of the skull sides, then forward, then a dark tip turned up
	{ "box", { 0.7, 0.42, 0.42 }, { 1.05, 0.55, 0.1 }, "horn", rel = "skull", mat = "smooth", mirror = true },
	{ "box", { 0.38, 0.38, 1.05 }, { 1.25, 0.87, -0.36 }, "horn", rel = "skull", rot = { 40, 0, 0 }, mat = "smooth", mirror = true },
	{ "box", { 0.28, 0.28, 0.5 }, { 1.25, 1.32, -0.86 }, "tip", rel = "skull", rot = { 62, 0, 0 }, mat = "smooth", mirror = true },
	-- small ears under the horns
	{ "box", { 0.55, 0.3, 0.45 }, on = "skull", face = "right", uv = { -0.6, 0.25 }, sink = 0.08, color = "base", mirror = true },
}

return {
	archetype = "Quadruped",
	name = "Bull",
	scale = 1.0,
	palette = { base = "1C1918", muzzle = "45403B", horn = "EADFC4", tip = "2A2420", brass = "D4A632", black = "0C0A09", white = "F2ECE0", hoof = "120F0E" },
	body = { len = 4.6, w = 2.5, h = 2.4, chest = true },
	leg = { len = 1.75, thick = 0.95, depth = 1.0, hoofH = 0.4, out = 0.08, hind = { thick = 0.82, depth = 0.9, lean = 0 } },
	neck = { len = 1.3, w = 2.1, d = 2.2, angle = 72, at = 0.1 },
	head = { w = 1.7, h = 1.6, len = 1.5, pitch = 25, up = 0.15, fwd = 0.35, muzzle = { w = 1.35, h = 0.9, len = 0.6, v = -0.35, sink = 0.3, color = "muzzle" } },
	tail = { len = 2.2, thick = 0.26, angle = 10, at = 0.3, tuft = { thick = 0.45, len = 0.6, color = "black" } },
	add = {
		Body = {
			-- huge muscle hump over the shoulders (v positive = forward on a top face)
			{ "box", { 2.3, 1.9, 1.1 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.1, color = "base", name = "hump" },
			{ "box", { 1.7, 1.2, 0.5 }, on = "hump", face = "top", uv = { 0, 0.1 }, sink = 0.1, color = "base" },
		},
		Head = head,
	},
}
