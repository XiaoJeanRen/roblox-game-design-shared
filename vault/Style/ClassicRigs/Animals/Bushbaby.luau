-- Bushbaby (v1, 2026-11-27): Hopper template, from a description. Small upright warm-grey galago with a big round
-- head, huge round orange eyes with black pupils, very large thin upright ears, a pale stripe down the nose, long
-- thin arms, long hind legs with long feet, and a long bushy tail that thickens toward a darker tip.
return {
	archetype = "Hopper",
	name = "Bushbaby",
	scale = 0.65,
	palette = { base = "5E5248", belly = "CDBFA8", dark = "2F2924", inner = "D8A49A", orange = "F2861A", nose = "2E2622", white = "FFFFFF", black = "101214" },
	body = { len = 2.0, w = 1.7, h = 2.1, pitch = 40, clear = 0.4 },
	neck = { len = 0.6, w = 1.2, d = 1.1, angle = 15 },
	head = { w = 2.2, h = 1.9, len = 1.6, up = 0.25, fwd = 0.2, muzzle = { w = 0.75, h = 0.55, len = 0.35, v = -0.45, color = "belly" } },
	ear = { len = 1.6, w = 1.3, t = 0.12, uv = { 0.85, -0.5 }, inner = "inner", rot = { -6, 0, 16 } },
	arm = { thick = 0.3, lean = 14, splay = 3, foot = { len = 0.45, w = 0.42, h = 0.18, color = "belly" } },
	leg = { angle = 45, hipAt = 0.2, thigh = { len = 2.0, w = 0.6, h = 0.95 }, shin = 0.36, ankleBack = 0.6,
		foot = { len = 1.7, w = 0.45, h = 0.22, out = 0.14, color = "belly" } },
	tail = { len = 3.6, w = 0.45, t = 0.45, angle = 125 },
	add = {
		Head = {
			-- huge orange eyes, black pupils, white glints
			{ "box", { 0.9, 0.9, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.22 }, color = "orange", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.48, 0.52, 0.08 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.13, 0.13, 0.09 }, on = "pupil", face = "front", uv = { 0.45, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- pale nose stripe between the eyes
			{ "box", { 0.2, 0.9, 0.14 }, on = "skull", face = "front", uv = { 0, 0.15 }, sink = 0.07, color = "belly" },
			{ "box", { 0.24, 0.16, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "nose", mat = "smooth" },
		},
		Ear = {
			{ "box", { 1.1, 0.14, 0.16 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "base" },
		},
		Body = {
			{ "box", { 1.1, 1.6, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
		},
		-- bushy tail: a fat fur sleeve over the outer part, then a dark tip
		Tail = {
			{ "box", { 0.85, 2.4, 0.85 }, rel = "tail", at = { 0, -0.55, 0 }, color = "base", name = "fluff" },
			{ "box", { 0.7, 0.5, 0.7 }, on = "fluff", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "dark" },
		},
	},
}
