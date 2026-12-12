-- Chinchilla (v1, 2026-11-27): Hopper template, from a description. Very round soft warm-grey body (as wide and
-- tall as long), pale belly, huge round ears with pink inners, big black eyes, long whiskers sticking out sideways,
-- thick bushy dark tail curled up over the rump.
return {
	archetype = "Hopper",
	name = "Chinchilla",
	scale = 0.7,
	palette = { base = "6E6760", belly = "EAE4DA", dark = "3E3934", pink = "EBA2B4", nose = "C87888", black = "101214", white = "FFFFFF" },
	body = { len = 2.6, w = 2.6, h = 2.5, pitch = 18 },
	neck = { len = 0.6, w = 2.0, d = 1.8, angle = 25 },
	head = { w = 2.1, h = 1.8, len = 1.7, up = 0.2, fwd = 0.22, muzzle = { w = 0.9, h = 0.6, len = 0.45, v = -0.4 } },
	ear = { len = 1.35, w = 1.35, t = 0.2, uv = { 0.72, -0.55 }, inner = "pink", rot = { -6, 0, 0 } },
	arm = { thick = 0.4, lean = 8, splay = 4, foot = { len = 0.45, h = 0.2, color = "pink" } },
	leg = { angle = 20, thigh = { len = 1.4, w = 0.8, h = 1.1 }, shin = 0.42, foot = { len = 1.1, w = 0.55, h = 0.26, color = "pink" } },
	tail = { len = 2.0, w = 0.85, t = 0.8, angle = 140, color = "dark" },
	add = {
		Head = {
			{ "box", { 0.5, 0.52, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.15, 0.15, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.3, 0.22, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, color = "nose", mat = "smooth" },
			-- long whiskers: thin rods standing out of the muzzle sides
			{ "box", { 0.08, 0.08, 1.4 }, on = "muzzle", face = "right", uv = { 0.5, 0.3 }, sink = 0.05, rot = { 0, -12, 0 }, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.08, 0.08, 1.3 }, on = "muzzle", face = "right", uv = { 0.3, -0.3 }, sink = 0.06, rot = { 0, -6, 8 }, color = "black", mat = "smooth", mirror = true },
			-- pale chin and cheeks
			{ "box", { 1.5, 0.5, 0.14 }, on = "skull", face = "front", uv = { 0, -0.65 }, sink = 0.07, color = "belly" },
		},
		-- round the big ear plates into stepped discs
		Ear = {
			{ "box", { 1.0, 0.18, 0.22 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "base" },
			{ "box", { 0.18, 1.0, 0.22 }, on = "ear", face = "right", uv = { 0, 0.05 }, sink = 0.05, color = "base" },		},
		Body = {
			{ "box", { 1.8, 2.0, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
		},
		-- bushy dark tail: lighter back stripe, a fat end block and a light hook curling forward over the back
		Tail = {
			{ "box", { 0.6, 1.6, 0.14 }, on = "tail", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "base" },
			{ "box", { 1.0, 0.95, 0.8 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "dark", name = "tuft" },
			{ "box", { 0.9, 0.7, 0.6 }, on = "tuft", face = "back", uv = { 0, -0.1 }, sink = 0.1, color = "base" },
		},
	},
}
