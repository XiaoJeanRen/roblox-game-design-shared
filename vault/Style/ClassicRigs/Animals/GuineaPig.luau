-- GuineaPig (v1, 2026-11-27): Hopper template, from a description. Low loaf-shaped tailless body, tri-colour coat
-- (white base, ginger and black patches placed unevenly), blunt big head with a white muzzle, small folded-down
-- ears, black eyes on the sides, a ginger swirl crest (rosette) of stacked turned blocks on the head, short legs.
return {
	archetype = "Hopper",
	name = "GuineaPig",
	scale = 0.75,
	palette = { base = "F4EFE6", ginger = "D9782C", black = "1A1614", pink = "EEA0B2", nose = "C86A7E", shine = "FFFFFF" },
	body = { len = 3.4, w = 2.2, h = 1.7, pitch = 6, clear = 0.2 },
	neck = { len = 0.5, w = 1.6, d = 1.4, angle = 50 },
	head = { w = 1.8, h = 1.45, len = 1.5, up = 0.05, fwd = 0.3, pitch = 4, muzzle = { w = 1.1, h = 0.65, len = 0.4, v = -0.35 } },
	-- small ears folded outward and down
	ear = { len = 0.4, w = 0.6, t = 0.16, uv = { 0.9, -0.45 }, inner = "pink", rot = { 0, 0, 75 } },
	arm = { thick = 0.45, lean = 4, splay = 2, foot = { len = 0.45, h = 0.2, color = "pink" } },
	leg = { angle = 15, thigh = { len = 1.2, w = 0.7, h = 0.9 }, shin = 0.42, foot = { len = 0.8, w = 0.5, h = 0.22, color = "pink" } },
	add = {
		Head = {
			-- black patch over the left side of the face, ginger over the right
			{ "box", { 1.3, 1.15, 0.14 }, on = "skull", face = "left", uv = { -0.1, 0 }, sink = 0.07, color = "black" },
			{ "box", { 1.3, 1.15, 0.14 }, on = "skull", face = "right", uv = { -0.1, 0 }, sink = 0.07, color = "ginger" },
			{ "box", { 0.42, 0.42, 0.22 }, on = "skull", face = "right", uv = { 0.45, 0.25 }, sink = 0.05, color = "black", mat = "smooth", name = "eyeR" },
			{ "box", { 0.13, 0.13, 0.09 }, on = "eyeR", face = "right", uv = { 0.4, 0.4 }, color = "shine", mat = "smooth" },
			{ "box", { 0.42, 0.42, 0.22 }, on = "skull", face = "left", uv = { 0.45, 0.25 }, sink = 0.05, color = "black", mat = "smooth", name = "eyeL" },
			{ "box", { 0.13, 0.13, 0.09 }, on = "eyeL", face = "left", uv = { 0.4, 0.4 }, color = "shine", mat = "smooth" },
			{ "box", { 0.36, 0.24, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, color = "nose", mat = "smooth" },
			-- swirl crest: a ginger rosette of stacked blocks turned against each other
			{ "box", { 0.95, 0.95, 0.24 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.05, rot = { 0, 45, 0 }, color = "ginger", name = "crest" },
			{ "box", { 0.62, 0.62, 0.22 }, on = "crest", face = "top", uv = { 0, 0 }, sink = 0.05, rot = { 0, 20, 0 }, color = "base", name = "crest2" },
			{ "box", { 0.24, 0.24, 0.2 }, on = "crest2", face = "top", uv = { 0, 0 }, sink = 0.05, rot = { 0, 30, 0 }, color = "ginger" },
		},
		Body = {
			-- uneven tri-colour patches: ginger saddle on the rump, black band behind the head, black and ginger flank spots
			{ "box", { 1.8, 1.2, 0.16 }, on = "body", face = "top", uv = { 0, -0.5 }, sink = 0.07, color = "ginger" },
			{ "box", { 1.6, 0.8, 0.16 }, on = "body", face = "top", uv = { 0.05, 0.55 }, sink = 0.08, color = "black" },
			{ "box", { 1.2, 1.1, 0.14 }, on = "body", face = "right", uv = { -0.5, 0.25 }, sink = 0.07, color = "ginger" },
			{ "box", { 0.9, 0.8, 0.14 }, on = "body", face = "right", uv = { 0.45, 0.3 }, sink = 0.08, color = "black" },
			{ "box", { 1.4, 1.1, 0.14 }, on = "body", face = "left", uv = { -0.4, 0.25 }, sink = 0.07, color = "black" },
			{ "box", { 0.9, 0.8, 0.14 }, on = "body", face = "left", uv = { 0.45, 0.3 }, sink = 0.08, color = "ginger" },
			{ "box", { 1.4, 0.75, 0.14 }, on = "body", face = "back", uv = { 0, 0.3 }, sink = 0.07, color = "ginger" },
		},
	},
}
