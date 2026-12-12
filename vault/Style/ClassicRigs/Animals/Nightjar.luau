-- Nightjar (v1, 2026-11-27): Flyer template. Mottled brown with grey and dark blotches, flat wide head (wider than
-- the body, low) with big dark eyes on its front corners and a tiny beak, pale throat bar, long pointed wings with a
-- white band near each tip, long tail with white corners.
local body = {
	{ "box", { 0.5, 0.4, 0.12 }, on = "body", face = "top", uv = { 0.25, 0.3 }, sink = 0.06, color = "grey" },
	{ "box", { 0.4, 0.5, 0.16 }, on = "body", face = "top", uv = { -0.3, -0.2 }, sink = 0.08, color = "dark" },
	{ "box", { 0.35, 0.35, 0.12 }, on = "body", face = "top", uv = { 0.3, -0.6 }, sink = 0.06, color = "grey" },
	{ "box", { 0.5, 0.3, 0.12 }, on = "body", face = "right", uv = { 0.2, 0.15 }, sink = 0.06, color = "dark", mirror = true },
}
return {
	archetype = "Flyer",
	name = "Nightjar",
	scale = 0.8,
	palette = { base = "5A4230", grey = "6A645C", dark = "2C221A", belly = "8A7258", cream = "DCCFB2", white = "F4F1EA", black = "0E0C0C", beak = "3A3028" },
	body = { len = 2.4, w = 1.3, h = 1.1, float = 3.0, belly = { color = "belly", h = 0.4 } },
	head = { len = 1.0, w = 1.7, h = 0.75, up = 0.15, beak = { len = 0.2, w = 0.3, h = 0.14, v = 0.0, color = "beak" } },
	wing = { span = 2.3, chord = 1.1, t = 0.16, at = 0.35, v = 0.35, back = 0.15, tip = { span = 2.2, chord = 0.7, back = 0.35, color = "grey" } },
	tail = { len = 1.9, w = 0.8, t = 0.18, up = 0.1 },
	feet = { len = 0.25, t = 0.12, color = "beak", at = 0.7 },
	add = {
		Body = body,
		Head = {
			-- big dark eyes on the front corners with a glint
			{ "box", { 0.46, 0.42, 0.12 }, on = "skull", face = "front", uv = { 0.62, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { 0.35, 0.35 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- pale throat bar and a grey crown blotch
			{ "box", { 0.9, 0.16, 0.14 }, on = "skull", face = "front", uv = { 0, -0.6 }, sink = 0.07, color = "cream", name = "throat" },
			{ "box", { 0.7, 0.4, 0.12 }, on = "skull", face = "top", uv = { 0, 0 }, sink = 0.06, color = "grey" },
		},
		Wing = {
			{ "box", { 0.6, 0.12, 0.4 }, on = "wing", face = "top", uv = { 0.3, 0.1 }, sink = 0.06, color = "dark" },
		},
		WingTip = {
			-- white band near the tip, then a dark pointed end
			{ "box", { 0.35, 0.24, 0.78 }, { 0.35, 0, 0 }, "white", rel = "wingtip" },
			{ "box", { 0.7, 0.1, 0.4 }, { 1.3, 0, 0.12 }, "dark", rel = "wingtip" },
		},
		Tail = {
			{ "box", { 0.88, 0.26, 0.5 }, { 0, 0, 0.9 }, "dark", rel = "tail" },
			{ "box", { 0.3, 0.34, 0.5 }, { 0.37, 0, 1.0 }, "white", rel = "tail", mirror = true },
		},
	},
}
