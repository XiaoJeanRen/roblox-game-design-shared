-- Skimmer (v1, 2026-11-27): Flyer template. Black back, cap and very long narrow wings, white face and underside,
-- red-and-black beak whose lower half (red base, black tip) juts far past the short upper half.
return {
	archetype = "Flyer",
	name = "Skimmer",
	scale = 0.7,
	palette = { base = "17171B", white = "F4F2EC", red = "D2301E", black = "0C0C0E" },
	body = { len = 2.4, w = 1.2, h = 1.1, float = 3.0, belly = { color = "white", h = 0.5 } },
	head = { len = 1.1, w = 1.1, h = 1.0, up = 0.15 },
	wing = { span = 3.2, chord = 1.0, t = 0.14, at = 0.35, v = 0.4, back = 0.2, tip = { span = 2.0, chord = 0.6, back = 0.4 } },
	tail = { len = 0.7, w = 0.7, t = 0.18, up = 0.1 },
	feet = { len = 0.3, t = 0.12, color = "red", at = 0.7 },
	add = {
		Head = {
			-- white face and throat under the black cap
			{ "box", { 0.9, 0.5, 0.14 }, on = "skull", face = "front", uv = { 0, -0.45 }, sink = 0.07, color = "white", name = "face" },
			{ "box", { 0.9, 0.45, 0.12 }, on = "skull", face = "right", uv = { 0.1, -0.5 }, sink = 0.05, color = "white", mirror = true },
			{ "box", { 0.24, 0.24, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.2 }, sink = 0.03, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.3 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- short upper beak (red base, black tip)
			{ "box", { 0.3, 0.16, 0.45 }, on = "skull", face = "front", uv = { 0, 0.05 }, sink = 0.05, color = "red", mat = "smooth", name = "upper" },
			{ "box", { 0.2, 0.12, 0.3 }, on = "upper", face = "front", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth" },
			-- long lower beak (red base, long black blade)
			{ "box", { 0.32, 0.18, 0.6 }, on = "face", face = "front", uv = { 0, 0.15 }, sink = 0.05, color = "red", mat = "smooth", name = "lower" },
			{ "box", { 0.22, 0.14, 0.9 }, on = "lower", face = "front", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth" },
		},
	},
}
