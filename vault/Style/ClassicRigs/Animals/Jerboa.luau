-- Jerboa (v1, 2026-11-27): Hopper template, from a description. Tiny round sandy body perched on very long thin
-- hind legs and long narrow feet, huge tall ears with pink inners, big black eyes, tiny thin arms, very long thin
-- tail ending in a black-and-white tuft.
return {
	archetype = "Hopper",
	name = "Jerboa",
	scale = 0.6,
	palette = { base = "C8975A", belly = "F6EEDC", pink = "EE9CB0", nose = "D9708A", tuft = "141010", white = "FFFFFF", black = "101214" },
	body = { len = 1.7, w = 1.6, h = 1.6, pitch = 30, clear = 0.55 },
	neck = { len = 0.5, w = 1.1, d = 1.0, angle = 25 },
	head = { w = 1.5, h = 1.3, len = 1.4, up = 0.25, fwd = 0.25, muzzle = { w = 0.65, h = 0.5, len = 0.45, v = -0.3, color = "belly" } },
	ear = { len = 2.0, w = 0.95, t = 0.16, uv = { 0.6, -0.55 }, inner = "pink", rot = { -8, 0, 0 } },
	arm = { thick = 0.18, lean = 12, splay = 2, foot = { len = 0.3, w = 0.3, h = 0.14, color = "belly" } },
	leg = { angle = 50, hipAt = 0.2, thigh = { len = 2.1, w = 0.4, h = 0.55 }, shin = 0.22, ankleBack = 0.7,
		foot = { len = 2.3, w = 0.3, h = 0.18, out = 0.12, color = "belly" } },
	tail = { len = 4.6, w = 0.16, t = 0.16, angle = 98 },
	add = {
		Head = {
			{ "box", { 0.5, 0.52, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.26, 0.18, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "nose", mat = "smooth" },
			{ "box", { 0.5, 0.05, 0.1 }, on = "muzzle", face = "right", uv = { 0.4, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
		},
		-- round the tall ear plate off with caps on top and outer side
		Ear = {
			{ "box", { 0.6, 0.14, 0.18 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "base" },
			{ "box", { 0.14, 1.3, 0.18 }, on = "ear", face = "right", uv = { 0, 0.05 }, sink = 0.05, color = "base" },
		},
		Body = {
			{ "box", { 0.96, 1.3, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
			{ "box", { 1.3, 0.7, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.08, color = "belly" },
		},
		-- tuft at the far end of the tail (face "bottom" = far end): black band, then a white tip
		Tail = {
			{ "box", { 0.5, 0.5, 0.6 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.2, color = "tuft", name = "tuft" },
			{ "box", { 0.42, 0.42, 0.4 }, on = "tuft", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "white" },
		},
	},
}
