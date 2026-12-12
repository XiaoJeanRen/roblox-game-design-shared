-- Hare (v1, 2026-11-27): Hopper template, from a description. Lean and tall, sandy-brown coat, very long ears with
-- black tips, long hind legs and feet, amber side eyes, pale belly, tail black on top and white below.
return {
	archetype = "Hopper",
	name = "Hare",
	scale = 0.75,
	palette = { base = "7E5A36", belly = "EADCC2", tip = "16120E", amber = "D98A1E", nose = "6B4030", white = "FFFFFF", black = "101214" },
	body = { len = 3.6, w = 1.7, h = 2.0, pitch = 28 },
	neck = { len = 1.1, w = 1.2, d = 1.3, angle = 25 },
	head = { w = 1.9, h = 1.75, len = 2.3, up = 0.35, fwd = 0.3, pitch = 8, muzzle = { w = 0.9, h = 0.7, len = 0.6, v = -0.35, color = "belly" } },
	ear = { len = 3.4, w = 0.55, t = 0.26, uv = { 0.55, -0.55 }, rot = { -12, 0, 0 } },
	arm = { thick = 0.45, lean = 6, splay = 2, foot = { len = 0.7, h = 0.28 } },
	leg = { angle = 35, thigh = { len = 2.3, w = 0.75, h = 1.6 }, shin = 0.45, ankleBack = 0.5, foot = { len = 2.6, w = 0.6, h = 0.35 } },
	tail = { len = 0.7, w = 0.7, t = 0.6, angle = 110, color = "white" },
	add = {
		Head = {
			{ "box", { 0.62, 0.6, 0.08 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, color = "amber", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.32, 0.36, 0.06 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.1, 0.1, 0.1 }, on = "pupil", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.3, 0.2, 0.08 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "nose", mat = "smooth" },
		},
		Ear = {
			{ "box", { 0.61, 0.32, 0.7 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.55, color = "tip" },
		},
		Body = {
			{ "box", { 1.1, 1.6, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
		},
		Tail = {
			{ "box", { 0.76, 0.5, 0.14 }, on = "tail", face = "front", uv = { 0, 0 }, sink = 0.07, color = "tip" },
		},
	},
}
