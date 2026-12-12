-- Mouse (v1, 2026-11-27): Hopper template, from a description. Small and grey-brown, big round ears with pink
-- inners, pointed muzzle with a pink nose and whiskers, black bead eyes, pink feet, long thin pink tail.
return {
	archetype = "Hopper",
	name = "Mouse",
	scale = 0.6,
	palette = { base = "6F6760", belly = "E8E0D4", pink = "F0A0B4", nose = "E8708E", white = "FFFFFF", black = "101214" },
	body = { len = 2.6, w = 1.7, h = 1.6, pitch = 14 },
	neck = { len = 0.6, w = 1.2, d = 1.2, angle = 30 },
	head = { w = 1.6, h = 1.35, len = 1.7, up = 0.25, fwd = 0.25, muzzle = { w = 0.8, h = 0.62, len = 0.8, v = -0.3 } },
	ear = { len = 1.05, w = 1.05, t = 0.2, uv = { 0.8, -0.45 }, inner = "pink" },
	arm = { thick = 0.38, lean = 8, splay = 3, foot = { len = 0.5, h = 0.22, color = "pink" } },
	leg = { angle = 25, thigh = { len = 1.4, w = 0.65, h = 1.1 }, shin = 0.4, foot = { len = 1.1, w = 0.5, h = 0.26, color = "pink" } },
	tail = { len = 3.2, w = 0.22, t = 0.22, angle = 100, color = "pink" },
	add = {
		Head = {
			{ "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.5 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.1 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.34, 0.3, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, color = "nose", mat = "smooth" },
			{ "box", { 0.5, 0.06, 0.1 }, on = "muzzle", face = "right", uv = { 0.6, 0.1 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.5, 0.06, 0.1 }, on = "muzzle", face = "right", uv = { 0.6, -0.35 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
		},
		-- caps on the ear top and outer side round the square plate off into a stepped disc
		Ear = {
			{ "box", { 0.65, 0.16, 0.22 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "base" },
			{ "box", { 0.16, 0.6, 0.2 }, on = "ear", face = "right", uv = { 0, 0.1 }, sink = 0.05, color = "base" },
		},
		Body = {
			{ "box", { 1.1, 1.2, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
		},
	},
}
