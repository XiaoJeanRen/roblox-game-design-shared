-- Wallaby (v1, 2026-11-27): Hopper template, from a description. Upright grey-brown body that is pear-shaped (narrow
-- chest, heavy wide hips), a small head with a white cheek stripe and medium upright ears, a rusty neck and
-- shoulders, a pale belly with a pouch line, short thin arms, long feet, and a thick tail tapering in three steps.
return {
	archetype = "Hopper",
	name = "Wallaby",
	scale = 0.72,
	palette = { base = "6B5F50", rust = "6E3A22", belly = "DCCFBC", cheek = "F4F0EA", line = "3A2E24", dark = "2E2620", nose = "1E1816", white = "FFFFFF", black = "101214" },
	body = { len = 3.0, w = 1.9, h = 2.1, pitch = 50, clear = 0.3 },
	neck = { len = 0.9, w = 1.2, d = 1.1, angle = 15, color = "rust" },
	head = { w = 1.4, h = 1.25, len = 1.6, up = 0.25, fwd = 0.3, pitch = 8, muzzle = { w = 0.8, h = 0.62, len = 0.5, v = -0.3 } },
	ear = { len = 1.15, w = 0.55, t = 0.2, uv = { 0.55, -0.6 }, inner = "belly", rot = { -8, 0, 8 } },
	arm = { thick = 0.3, lean = 16, splay = 3, foot = { len = 0.35, w = 0.38, h = 0.16, color = "dark" } },
	leg = { angle = 34, hipAt = 0.18, thigh = { len = 2.3, w = 1.0, h = 1.75 }, shin = 0.5, ankleBack = 0.5,
		foot = { len = 2.3, w = 0.55, h = 0.3, out = 0.16 } },
	tail = { len = 2.6, w = 0.95, t = 0.95, angle = 80 },
	add = {
		Head = {
			{ "box", { 0.36, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.4, 0.24, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, color = "nose", mat = "smooth" },
			-- white cheek stripe along each side of the face
			{ "box", { 1.1, 0.2, 0.1 }, on = "skull", face = "right", uv = { -0.25, -0.3 }, color = "cheek", mirror = true },
		},
		Ear = {
			{ "box", { 0.4, 0.14, 0.24 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "dark" },
		},
		Body = {
			-- heavy hips: a wider block over the rear half of the body
			{ "box", { 2.4, 2.3, 1.5 }, rel = "body", at = { 0, -0.25, 0.85 }, color = "base", name = "hips" },
			-- rusty shoulder band over the front of the body
			{ "box", { 1.98, 2.18, 1.1 }, rel = "body", at = { 0, 0, -1.05 }, color = "rust" },
			-- pale belly with the pouch line
			{ "box", { 1.1, 1.3, 0.3 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "belly", name = "chest" },
			{ "box", { 1.3, 1.7, 0.16 }, on = "body", face = "bottom", uv = { 0, 0.0 }, sink = 0.07, color = "belly", name = "belly" },
			{ "box", { 0.95, 0.1, 0.1 }, on = "belly", face = "bottom", uv = { 0, 0.3 }, sink = 0.04, color = "line" },
			{ "box", { 0.1, 0.5, 0.09 }, on = "belly", face = "bottom", uv = { 0.7, 0.05 }, sink = 0.03, color = "line", mirror = true },
		},
		-- thick tail tapering in steps toward the tip
		Tail = {
			{ "box", { 0.66, 1.4, 0.66 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "base", name = "tail2" },
			{ "box", { 0.4, 0.9, 0.4 }, on = "tail2", face = "bottom", uv = { 0, 0 }, sink = 0.12, color = "dark" },
		},
	},
}
