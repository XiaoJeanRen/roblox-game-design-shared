-- Seagull (v1, 2026-11-27): Flyer template. White body and head, grey back and wings, wing tip bones with a black
-- end (a box wrapped round the tip's outer end) and a white dot, yellow beak with a red spot, orange feet, short
-- white tail.
local tip = {
	-- black end: slightly bigger than the tip plate all round, and 0.04 past its outer end
	{ "box", { 1.0, 0.23, 1.18 }, { 0.54, 0, 0 }, "black", rel = "wingtip", name = "blackend" },
	{ "box", { 0.24, 0.24, 0.1 }, on = "blackend", face = "top", uv = { 0.3, -0.35 }, sink = 0.04, color = "base", mat = "smooth" },
}
return {
	archetype = "Flyer",
	name = "Seagull",
	scale = 0.9,
	palette = { base = "F4F2EC", grey = "6B665E", black = "1A1A1C", yellow = "F2C230", orange = "F08A2C", red = "D8342C" },
	body = { len = 2.6, w = 1.6, h = 1.5, float = 3.0 },
	head = { len = 1.2, w = 1.3, h = 1.2, up = 0.3, beak = { len = 1.0, w = 0.5, h = 0.4, v = -0.25, color = "yellow" } },
	wing = { span = 2.6, chord = 1.5, t = 0.2, at = 0.35, v = 0.3, color = "grey", tip = { span = 2.0, chord = 1.1, back = 0.25, color = "grey" } },
	tail = { len = 0.8, w = 1.0, t = 0.25, up = 0.2 },
	feet = { len = 0.5, t = 0.2, color = "orange", at = 0.75 },
	add = {
		Body = {
			{ "box", { 1.0, 1.6, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "grey" },
		},
		Head = {
			{ "box", { 0.22, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "base", mat = "smooth", mirror = true },
			{ "box", { 0.14, 0.14, 0.1 }, on = "beak", face = "right", uv = { 0.7, -0.4 }, sink = 0.05, color = "red", mat = "smooth", mirror = true },
		},
		WingTip = tip,
	},
}
