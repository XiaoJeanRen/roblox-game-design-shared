-- TreeKangaroo (v1, 2026-11-27): Hopper template, from a description. Stocky and bear-like, chestnut red back and
-- limbs, golden belly, face, hands and feet, short round chestnut ears, strong forearms, and a very long thick golden
-- tail hanging back with chestnut rings.
return {
	archetype = "Hopper",
	name = "TreeKangaroo",
	scale = 0.72,
	palette = { base = "6A2814", gold = "C08A30", dark = "3A140A", nose = "2A1A14", white = "FFFFFF", black = "101214" },
	body = { len = 3.0, w = 2.5, h = 2.6, pitch = 28 },
	neck = { len = 0.8, w = 1.7, d = 1.6, angle = 20 },
	head = { w = 2.0, h = 1.7, len = 1.6, up = 0.2, fwd = 0.25, color = "gold", muzzle = { w = 1.0, h = 0.7, len = 0.45, v = -0.35 } },
	ear = { len = 0.55, w = 0.72, t = 0.3, uv = { 0.7, -0.65 }, rot = { -20, 0, 0 } },
	arm = { thick = 0.62, depth = 0.66, lean = 8, splay = 4, foot = { len = 0.7, w = 0.85, h = 0.26, color = "gold" } },
	leg = { angle = 28, thigh = { len = 1.9, w = 0.95, h = 1.45 }, shin = 0.55, ankleBack = 0.4,
		foot = { len = 1.7, w = 0.65, h = 0.32, color = "gold" } },
	tail = { len = 5.2, w = 0.82, t = 0.82, angle = 76, color = "gold" },
	add = {
		Head = {
			-- chestnut cap over the crown and back of the head
			{ "box", { 1.6, 1.2, 0.16 }, on = "skull", face = "top", uv = { 0, -0.15 }, sink = 0.08, color = "base" },
			{ "box", { 0.42, 0.44, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.42, 0.26, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, color = "nose", mat = "smooth" },
		},
		Ear = {
			{ "box", { 0.4, 0.4, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.03, color = "dark" },
		},
		Body = {
			{ "box", { 1.55, 2.1, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "gold" },
		},
		-- chestnut rings along the golden tail (local -Y runs toward the tip)
		Tail = {
			{ "box", { 0.9, 0.35, 0.9 }, rel = "tail", at = { 0, 1.0, 0 }, color = "base" },
			{ "box", { 0.9, 0.35, 0.9 }, rel = "tail", at = { 0, 0.0, 0 }, color = "base" },
			{ "box", { 0.9, 0.35, 0.9 }, rel = "tail", at = { 0, -1.0, 0 }, color = "base" },
			{ "box", { 0.9, 0.5, 0.9 }, rel = "tail", at = { 0, -2.1, 0 }, color = "base" },
		},
	},
}
