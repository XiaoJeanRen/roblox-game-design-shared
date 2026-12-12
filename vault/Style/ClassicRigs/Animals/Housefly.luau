-- Housefly (v1, 2026-11-27): Flyer template. Fat grey-black fly: dark grey body with black stripes on the back and
-- bristle stubs, huge red-brown compound eyes covering most of the head, two short pale clear-looking wings, short
-- black legs.
return {
	archetype = "Flyer",
	name = "Housefly",
	scale = 0.8,
	palette = { base = "4A4846", black = "161616", eye = "5E2216", pale = "C9D6DC", white = "F0F0F0", grey = "6E6A66" },
	body = { len = 2.6, w = 1.9, h = 1.6, float = 2.4 },
	head = { len = 1.0, w = 1.7, h = 1.4, up = 0.05 },
	wing = { span = 2.3, chord = 1.5, t = 0.12, at = 0.3, v = 0.9, back = 0.6, color = "pale" },
	feet = { len = 0.55, t = 0.2, color = "black", at = 0.45 },
	add = {
		Body = {
			-- black stripes along the back
			{ "box", { 0.3, 2.0, 0.14 }, on = "body", face = "top", uv = { 0.5, 0 }, sink = 0.07, color = "black", mirror = true },
			{ "box", { 0.26, 1.8, 0.16 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.05, color = "black" },
			-- bristle stubs on the sides
			{ "box", { 0.14, 0.14, 0.2 }, on = "body", face = "right", uv = { 0.5, 0.5 }, sink = 0.05, color = "black", mirror = true },
			{ "box", { 0.14, 0.14, 0.2 }, on = "body", face = "right", uv = { -0.1, 0.55 }, sink = 0.06, color = "black", mirror = true },
			{ "box", { 0.14, 0.14, 0.2 }, on = "body", face = "right", uv = { -0.6, 0.45 }, sink = 0.07, color = "black", mirror = true },
		},
		Head = {
			-- huge compound eyes on the front corners
			{ "box", { 0.72, 1.0, 0.3 }, on = "skull", face = "front", uv = { 0.55, 0.1 }, sink = 0.1, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- short mouthpart
			{ "box", { 0.3, 0.4, 0.3 }, on = "skull", face = "bottom", uv = { 0, 0.5 }, sink = 0.05, color = "black", mat = "smooth" },
		},
		Wing = {
			-- dark vein along the front edge
			{ "box", { 1.6, 0.14, 0.12 }, on = "wing", face = "top", uv = { 0.05, 0.75 }, sink = 0.05, color = "grey" },
		},
	},
}
