-- Alpaca (v1, 2026-11-27, Opus batch): Quadruped template. Small, short and round (unlike the tall cream Llama):
-- a fat warm brown wool body on short legs wrapped in thick wool, a short thick woolly neck, a small tan face with a
-- short blunt muzzle, a big wool puff on top of the head with a fringe over the brow, short banana ears and a puff tail.
local woolLeg = { { "box", { 0.98, 1.0, 1.1 }, on = "leg", face = "top", uv = { 0, 0 }, sink = 1.0, color = "wool" } }

return {
	archetype = "Quadruped",
	name = "Alpaca",
	scale = 0.8,
	palette = { base = "C49A6C", wool = "7C4A2A", dark = "4E2E1A", black = "120D0A", white = "FFFFFF", hoof = "3A2618", nose = "2A1A12" },
	body = { len = 2.7, w = 2.1, h = 2.0, color = "wool" },
	leg = { len = 1.1, thick = 0.66, depth = 0.8, hoofH = 0.32, color = "dark", inset = 0.18 },
	neck = { len = 1.6, w = 1.25, d = 1.3, angle = 12, at = 0.3, color = "wool" },
	head = { w = 1.1, h = 0.95, len = 1.05, pitch = 0, color = "base", up = 0.25, fwd = 0.28,
		muzzle = { w = 0.78, h = 0.55, len = 0.32, v = -0.4, sink = 0.15 } },
	tail = { len = 0.6, thick = 0.6, angle = 125, at = 0.32, color = "wool" },
	add = {
		Body = {
			-- shaggy wool tufts along the back and sides
			{ "box", { 1.7, 2.1, 0.22 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.08, color = "wool" },
		},
		Neck = {
			{ "box", { 1.45, 1.0, 0.28 }, on = "neck", face = "front", uv = { 0, -0.4 }, sink = 0.1, color = "wool" },
		},
		Head = {
			-- big wool puff on the head top, with a fringe hanging over the brow
			{ "box", { 1.36, 1.15, 0.6 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.15, color = "wool", name = "puff" },
			{ "box", { 0.9, 0.8, 0.3 }, on = "puff", face = "top", uv = { 0, 0 }, sink = 0.08, color = "wool" },
			{ "box", { 1.0, 0.3, 0.3 }, on = "puff", face = "front", uv = { 0, -0.45 }, sink = 0.08, color = "wool" },
			-- wool cheeks
			{ "box", { 0.7, 0.6, 0.18 }, on = "skull", face = "right", uv = { 0.35, -0.1 }, sink = 0.08, color = "wool", mirror = true },
			-- blunt muzzle: dark nose and mouth line
			{ "box", { 0.4, 0.18, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "nose", mat = "smooth" },
			{ "box", { 0.08, 0.24, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.3 }, sink = 0.03, color = "nose", mat = "smooth" },
			-- big round black eyes with a glint
			{ "box", { 0.3, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.56, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			-- short banana ears poking out of the puff
			{ "box", { 0.24, 0.22, 0.6 }, on = "puff", face = "top", uv = { 0.8, -0.3 }, sink = 0.12, rot = { 0, 0, -18 }, color = "base", name = "ear", mirror = true },
			{ "box", { 0.13, 0.36, 0.08 }, on = "ear", face = "front", uv = { 0, 0.1 }, sink = 0.02, color = "dark", mirror = true },
		},
		LegF = woolLeg,
		LegB = woolLeg,
	},
}
