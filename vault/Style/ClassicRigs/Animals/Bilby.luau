-- Bilby (v1, 2026-11-27): Hopper template, from a description. Silky blue-grey coat with a white belly, very long
-- upright rabbit ears lined pink, a long thin pointed snout with a pink tip, and a long black tail that ends in a
-- white tuft.
return {
	archetype = "Hopper",
	name = "Bilby",
	scale = 0.62,
	palette = { base = "5E5A60", belly = "F2F0EC", pink = "E89AAE", dark = "34343C", tail = "141418", white = "FFFFFF", black = "101214" },
	body = { len = 2.8, w = 1.8, h = 1.9, pitch = 22, clear = 0.2 },
	neck = { len = 0.7, w = 1.2, d = 1.2, angle = 35 },
	head = { w = 1.5, h = 1.3, len = 1.5, up = 0.15, fwd = 0.25, pitch = 8,
		muzzle = { w = 0.55, h = 0.45, len = 1.3, v = -0.3, sink = 0.2 } },
	ear = { len = 2.3, w = 0.62, t = 0.14, uv = { 0.8, -0.55 }, inner = "pink", rot = { -8, 0, 14 } },
	arm = { thick = 0.32, lean = 10, splay = 3, foot = { len = 0.45, h = 0.18, color = "belly" } },
	leg = { angle = 30, thigh = { len = 1.7, w = 0.7, h = 1.0 }, shin = 0.4, ankleBack = 0.4,
		foot = { len = 1.6, w = 0.45, h = 0.22, out = 0.15, color = "belly" } },
	tail = { len = 2.8, w = 0.32, t = 0.32, angle = 80, color = "tail" },
	add = {
		Head = {
			{ "box", { 0.34, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			-- pink pointed tip of the snout
			{ "box", { 0.4, 0.32, 0.22 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.05, color = "pink", mat = "smooth" },
			-- pale cheeks
			{ "box", { 0.8, 0.5, 0.14 }, on = "skull", face = "right", uv = { -0.3, -0.45 }, sink = 0.07, color = "belly", mirror = true },
		},
		Body = {
			{ "box", { 1.2, 2.2, 0.16 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
			{ "box", { 1.1, 1.3, 0.14 }, on = "body", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "belly" },
		},
		-- white tuft at the end of the black tail, wrapping past the tip
		Tail = {
			{ "box", { 0.5, 0.9, 0.5 }, rel = "tail", at = { 0, -1.05, 0 }, color = "belly" },
		},
	},
}
