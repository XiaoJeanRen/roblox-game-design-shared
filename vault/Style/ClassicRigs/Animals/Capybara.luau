-- Capybara (v1, 2026-11-27, Opus batch): Quadruped template. Big barrel-shaped brown body on short legs, no tail,
-- a big blunt square head with a deep square muzzle, small eyes and tiny round ears set high on the head,
-- dark nostrils and a darker back; calm look.
return {
	archetype = "Quadruped",
	name = "Capybara",
	scale = 0.9,
	palette = { base = "7A4A28", dark = "4E2E18", light = "A87850", black = "1C1410", nose = "2E1E16", hoof = "3A2618", white = "FFFFFF" },
	body = { len = 4.4, w = 2.5, h = 2.3, rump = true },
	leg = { len = 0.8, thick = 0.8, depth = 0.85, hoofH = 0.25, inset = 0.35 },
	neck = { len = 1.2, w = 1.7, d = 1.6, angle = 70, at = 0.15 },
	head = { w = 1.85, h = 1.6, len = 2.0, pitch = 8, up = 0.25, fwd = 0.3,
		muzzle = { w = 1.6, h = 1.25, len = 1.0, v = -0.12, sink = 0.3 } },
	add = {
		Body = {
			-- darker coarse coat along the back, lighter belly
			{ "box", { 1.9, 3.6, 0.14 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.07, color = "dark" },
			{ "box", { 1.6, 3.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "light" },
		},
		Head = {
			-- blunt dark nose pad with nostrils, mouth line
			{ "box", { 1.0, 0.45, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.06, color = "nose", name = "nosepad" },
			{ "box", { 0.18, 0.14, 0.1 }, on = "nosepad", face = "front", uv = { 0.55, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.12, 0.4, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, sink = 0.05, color = "nose", mat = "smooth" },
			-- small eyes high on the sides of the head
			{ "box", { 0.3, 0.26, 0.1 }, on = "skull", face = "right", uv = { 0.15, 0.55 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- tiny round ears at the back of the head top
			{ "box", { 0.34, 0.3, 0.28 }, on = "skull", face = "top", uv = { 0.7, -0.7 }, sink = 0.08, color = "dark", mirror = true },
		},
	},
}
