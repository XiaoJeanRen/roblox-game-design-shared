-- Springhare (v1, 2026-11-27): Hopper template, from a description. Upright sandy body on big powerful hind legs
-- with long feet, tall upright ears, large dark eyes, short thin arms, pale belly, and a long tail ending in a big
-- black bushy tip.
return {
	archetype = "Hopper",
	name = "Springhare",
	scale = 0.68,
	palette = { base = "9E7A4A", belly = "E8D6B2", inner = "6E4A2A", tip = "121010", nose = "4A2E1E", white = "FFFFFF", black = "101214" },
	body = { len = 2.7, w = 2.0, h = 2.2, pitch = 42, clear = 0.35 },
	neck = { len = 0.7, w = 1.4, d = 1.3, angle = 18 },
	head = { w = 1.8, h = 1.6, len = 1.8, up = 0.25, fwd = 0.25, pitch = 6, muzzle = { w = 0.95, h = 0.7, len = 0.5, v = -0.35, color = "belly" } },
	ear = { len = 1.7, w = 0.6, t = 0.2, uv = { 0.55, -0.55 }, inner = "inner", rot = { -4, 0, 4 } },
	arm = { thick = 0.28, lean = 14, splay = 3, foot = { len = 0.35, w = 0.36, h = 0.16, color = "belly" } },
	leg = { angle = 40, hipAt = 0.22, thigh = { len = 2.5, w = 1.0, h = 1.85 }, shin = 0.5, ankleBack = 0.55,
		foot = { len = 2.3, w = 0.55, h = 0.3, out = 0.16, color = "belly" } },
	tail = { len = 4.0, w = 0.36, t = 0.36, angle = 104 },
	add = {
		Head = {
			{ "box", { 0.55, 0.6, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.15, 0.15, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.3, 0.2, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "nose", mat = "smooth" },
		},
		Ear = {
			{ "box", { 0.45, 0.16, 0.24 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "base" },
		},
		Body = {
			{ "box", { 1.2, 1.8, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
		},
		-- big black bushy tip: a fat block over the last third of the tail, with a smaller block past the end
		Tail = {
			{ "box", { 1.0, 1.3, 1.0 }, rel = "tail", at = { 0, -1.5, 0 }, color = "tip", name = "brush" },
			{ "box", { 0.75, 0.5, 0.75 }, on = "brush", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "tip" },
		},
	},
}
