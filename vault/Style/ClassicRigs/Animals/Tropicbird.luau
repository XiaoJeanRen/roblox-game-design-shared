-- Tropicbird (v1, 2026-11-27): Flyer template. White seabird, stout red beak, black eye stripe, black bars on
-- the wing tips, short tail with two very long thin white streamers as long as the body.
return {
	archetype = "Flyer",
	name = "Tropicbird",
	scale = 0.75,
	palette = { base = "F2F0EA", shade = "C9C6BE", red = "D8281E", black = "121214", white = "FAFAF6" },
	body = { len = 2.6, w = 1.3, h = 1.2, float = 3.0, belly = { color = "shade", h = 0.3 } },
	head = { len = 1.1, w = 1.2, h = 1.1, up = 0.2, beak = { len = 0.7, w = 0.34, h = 0.3, v = -0.05, color = "red" } },
	wing = { span = 2.6, chord = 1.1, t = 0.16, at = 0.35, v = 0.4, back = 0.1, tip = { span = 1.2, chord = 0.8, back = 0.2, color = "black" } },
	tail = { len = 0.6, w = 0.7, t = 0.2, up = 0.1 },
	feet = { len = 0.3, t = 0.12, color = "black", at = 0.7 },
	add = {
		Head = {
			{ "box", { 1.14, 0.22, 0.12 }, on = "skull", face = "right", uv = { 0.0, 0.1 }, sink = 0.05, color = "black", name = "stripe", mirror = true },
			{ "box", { 0.24, 0.24, 0.1 }, on = "stripe", face = "right", uv = { 0.4, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.3 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Tail = {
			{ "box", { 0.12, 0.08, 2.6 }, on = "tail", face = "back", uv = { 0.2, 0 }, sink = 0.2, rot = { 0, 3, 0 }, color = "white", mat = "smooth", name = "streamer", mirror = true },
		},
	},
}
