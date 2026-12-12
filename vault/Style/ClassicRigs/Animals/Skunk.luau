-- Skunk (v1, 2026-11-27, Opus batch): Quadruped template. Small low black body on short legs, a white blaze down
-- the face and a white cap that splits at the nape into two bold white stripes running along the back to the tail,
-- a huge raised bushy black tail with a white end and plume, small pointed black face, tiny round ears.
local tl = 2.8
return {
	archetype = "Quadruped",
	name = "Skunk",
	scale = 0.85,
	palette = { base = "1A1618", white = "F4F2EE", nose = "4A3236", eye = "050505", hoof = "1A1618" },
	body = { len = 3.2, w = 1.9, h = 1.5 },
	leg = { len = 0.6, thick = 0.55, depth = 0.6, hoofH = 0.2, inset = 0.25 },
	neck = { len = 1.0, w = 1.1, d = 1.0, angle = 72, at = 0.15 },
	head = { w = 1.35, h = 1.1, len = 1.15, pitch = 8, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.6, h = 0.5, len = 0.75, v = -0.35, sink = 0.25 } },
	tail = { len = tl, thick = 1.45, angle = 145, at = 0.33 },
	add = {
		Body = {
			-- two bold white stripes along the back, 0.08 shorter than the body
			{ "box", { 0.42, 3.12, 0.14 }, on = "body", face = "top", uv = { 0.55, 0 }, sink = 0.07, color = "white", mirror = true },
		},
		Neck = {
			{ "box", { 0.3, 0.92, 0.14 }, on = "neck", face = "back", uv = { 0.45, 0 }, sink = 0.07, color = "white", mirror = true },
		},
		Head = {
			-- white cap on the head top and a thin blaze down the face
			{ "box", { 0.7, 1.07, 0.14 }, on = "skull", face = "top", uv = { 0, 0 }, sink = 0.07, color = "white" },
			{ "box", { 0.2, 0.75, 0.12 }, on = "skull", face = "front", uv = { 0, 0.3 }, sink = 0.06, color = "white" },
			-- nose on the small pointed muzzle
			{ "box", { 0.32, 0.22, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "nose", mat = "smooth" },
			-- shiny eyes with big glints so they read on black
			{ "box", { 0.26, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.2 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { -0.35, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- tiny round ears
			{ "box", { 0.3, 0.26, 0.24 }, on = "skull", face = "top", uv = { 0.72, -0.55 }, sink = 0.08, color = "base", mirror = true },
		},
		Tail = {
			-- white wrap over the outer half (reaches 0.04 past the tip) and a wider white plume at the end
			{ "box", { 1.53, 1.3, 1.53 }, { 0, -tl / 2 + 0.61, 0 }, "white", rel = "tail" },
			{ "box", { 1.85, 0.75, 1.85 }, { 0, -tl / 2 + 0.2, 0 }, "white", rel = "tail" },
			-- black middle band on the plume so it reads black-and-white
			{ "box", { 1.62, 0.35, 1.62 }, { 0, -tl / 2 + 0.95, 0 }, "base", rel = "tail" },
		},
	},
}
