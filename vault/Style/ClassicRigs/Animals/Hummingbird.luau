-- Hummingbird (v1, 2026-11-27): Flyer template. Tiny; shimmering green back with a brighter green sheen panel,
-- ruby throat (patch under the head and on the lower skull front), white belly, very long thin straight black bill,
-- short narrow wings held high on the body, small dark fan tail with a wider end.
return {
	archetype = "Flyer",
	name = "Hummingbird",
	scale = 0.7,
	palette = { base = "23804A", sheen = "4DB860", white = "F4F2EC", ruby = "C0163A", black = "1A1A1C", dark = "1C4A2E" },
	body = { len = 1.8, w = 1.2, h = 1.2, float = 3.0, belly = { color = "white", h = 0.45 } },
	head = { len = 1.0, w = 1.1, h = 1.0, up = 0.35, beak = { len = 1.9, w = 0.16, h = 0.16, v = 0.05, color = "black" } },
	wing = { span = 0.9, chord = 0.7, t = 0.16, at = 0.35, v = 0.9, back = 0.1, color = "dark" },
	tail = { len = 0.7, w = 0.7, t = 0.14, up = 0.05, color = "dark" },
	feet = { len = 0.25, t = 0.1, color = "black", at = 0.55 },
	add = {
		Body = {
			{ "box", { 0.7, 1.0, 0.14 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.07, color = "sheen" },
		},
		Head = {
			{ "box", { 0.85, 0.7, 0.14 }, on = "skull", face = "bottom", uv = { 0, 0.25 }, sink = 0.07, color = "ruby", mat = "smooth" },
			{ "box", { 0.85, 0.3, 0.14 }, on = "skull", face = "front", uv = { 0, -0.72 }, sink = 0.08, color = "ruby", mat = "smooth" },
			{ "box", { 0.24, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { 0.35, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Wing = {
			-- raised blade: the wing tilts up 35 degrees from the short root plate, so the wings read "held high"
			{ "box", { 1.6, 0.14, 0.62 }, { 1.0, 0.46, 0.05 }, "dark", rel = "wing", rot = { 0, 0, 35 }, name = "blade" },
			{ "box", { 0.9, 0.1, 0.2 }, on = "blade", face = "top", uv = { 0.1, -0.55 }, sink = 0.05, color = "base" },
		},
		Tail = {
			-- fan end: wider and a touch thicker than the tail, sticking out past its end
			{ "box", { 1.1, 0.2, 0.32 }, { 0, 0, 0.25 }, "dark", rel = "tail" },
		},
	},
}
