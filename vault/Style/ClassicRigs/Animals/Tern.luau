-- Tern (v1, 2026-11-27): Flyer template. Slim white seabird, pale grey back and long narrow pointed wings (own tip
-- bones, dark outer edge), black cap over the eyes, thin red beak, red feet, deeply forked white tail (two long
-- streamers on the tail plate's far corners).
local tip = {
	{ "box", { 0.6, 0.24, 0.78 }, { 0.94, 0, 0 }, "dark", rel = "wingtip" },
}
return {
	archetype = "Flyer",
	name = "Tern",
	scale = 0.85,
	palette = { base = "F6F4EF", grey = "8A8580", dark = "3A3A3E", black = "121214", red = "C8282A", white = "FFFFFF" },
	body = { len = 2.4, w = 1.1, h = 1.1, float = 3.0 },
	head = { len = 1.0, w = 1.0, h = 1.0, up = 0.3, beak = { len = 1.1, w = 0.26, h = 0.26, v = -0.2, color = "red" } },
	wing = { span = 2.8, chord = 1.0, t = 0.16, at = 0.35, v = 0.3, color = "grey", tip = { span = 2.4, chord = 0.7, back = 0.35, color = "grey" } },
	tail = { len = 0.9, w = 0.8, t = 0.18, up = 0.2 },
	feet = { len = 0.35, t = 0.16, color = "red", at = 0.7 },
	add = {
		Body = {
			{ "box", { 0.8, 1.5, 0.14 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.07, color = "grey" },
		},
		Head = {
			-- black cap covering the crown and back of the head down to the eyes
			{ "box", { 1.08, 0.5, 0.9 }, { 0, 0.3, -0.12 }, "black", rel = "skull", name = "cap" },
			{ "box", { 0.09, 0.09, 0.09 }, on = "cap", face = "right", uv = { 0.3, -0.12 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Tail = {
			-- forked streamers: two long thin plates angled outward from the far corners
			{ "box", { 0.22, 0.12, 1.6 }, { 0.38, 0, 1.0 }, "base", rel = "tail", rot = { 0, 18, 0 } },
			{ "box", { 0.22, 0.14, 1.6 }, { -0.38, 0, 1.0 }, "base", rel = "tail", rot = { 0, -18, 0 } },
		},
		WingTip = tip,
	},
}
