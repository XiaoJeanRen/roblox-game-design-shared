-- Takin (v1, 2026-11-27, Opus batch): Quadruped template. Heavy, deep-chested golden-yellow goat-antelope with a
-- thick neck, a dark face and a big arched moose-like nose that overhangs the mouth, short thick dark horns that go
-- out sideways then sweep back, dark lower legs, stubby tail. A darker gold stripe runs down the back.
return {
	archetype = "Quadruped",
	name = "Takin",
	scale = 0.9,
	palette = { base = "8E6A28", gold = "684814", dark = "2E2620", horn = "3C3630", pale = "D8C49A", black = "100C0A", white = "FFFFFF", hoof = "16120E" },
	body = { len = 3.8, w = 2.2, h = 2.0, chest = true },
	leg = { len = 1.45, thick = 0.78, depth = 0.86, hoofH = 0.32, inset = 0.15, sock = { h = 0.75, color = "dark" } },
	neck = { len = 1.15, w = 1.75, d = 1.7, angle = 62, at = 0.15 },
	head = { w = 1.6, h = 1.35, len = 1.4, pitch = 12, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.25, h = 0.95, len = 1.0, v = -0.2, sink = 0.3, color = "dark" } },
	tail = { len = 0.6, thick = 0.3, angle = 25, at = 0.32 },
	add = {
		Body = {
			{ "box", { 0.5, 3.2, 0.14 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "gold" },
		},
		Head = {
			-- dark face panel
			{ "box", { 1.3, 1.0, 0.14 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "dark", name = "face" },
			-- big arched nose: a hump on the muzzle top and an overhanging front
			{ "box", { 1.05, 0.6, 0.3 }, on = "muzzle", face = "top", uv = { 0, 0.35 }, sink = 0.08, color = "dark", name = "arch" },
			{ "box", { 1.1, 0.55, 0.3 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.1, color = "dark", name = "nosefront" },
			{ "box", { 0.2, 0.18, 0.08 }, on = "nosefront", face = "front", uv = { 0.5, -0.2 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
			-- eyes on the skull sides: dark rim, black eye, glint
			{ "box", { 0.4, 0.36, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.25 }, sink = 0.04, color = "dark", name = "ring", mirror = true },
			{ "box", { 0.26, 0.24, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- short thick horns: out sideways, then back
			{ "box", { 0.42, 0.42, 0.32 }, on = "skull", face = "top", uv = { 0.55, -0.05 }, sink = 0.08, color = "horn", mat = "smooth", name = "horn", mirror = true },
			{ "box", { 0.34, 0.32, 0.5 }, on = "horn", face = "right", uv = { 0, 0.1 }, sink = 0.06, color = "horn", mat = "smooth", name = "horn2", mirror = true },
			{ "box", { 0.26, 0.26, 0.45 }, on = "horn2", face = "back", uv = { 0.3, 0.1 }, sink = 0.06, color = "horn", mat = "smooth", mirror = true },
			-- small ears below the horns
			{ "box", { 0.4, 0.2, 0.36 }, on = "skull", face = "right", uv = { -0.3, 0.2 }, sink = 0.05, color = "base", mirror = true },
		},
	},
}
