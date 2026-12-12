-- Aphid (v1, 2026-11-27): Insect template. Tiny soft pear-shaped bright green bug: a small thorax, a big round
-- abdomen that narrows to a rear knob, two short dark-tipped tubes (cornicles) sticking up from the rear end, a
-- small head with dark red smooth eyes and long thin pale feelers, three pairs of thin pale legs.
return {
	archetype = "Insect",
	name = "Aphid",
	scale = 1.0,
	palette = { base = "5CC83A", dark = "3E9A26", leg = "DCE8B4", tube = "4AA82E", tip = "2A3A1A", eye = "7A1018", white = "F6F3EA" },
	body = { len = 0.8, w = 1.0, h = 0.8, float = 0.55 },
	head = { len = 0.55, w = 0.76, h = 0.6, up = 0.05, feelers = { len = 1.3, t = 0.08, lean = 35, color = "leg" } },
	abdomen = { len = 1.7, w = 1.6, h = 1.3, up = 0.2 },
	leg = { pairs = 3, up = 0.65, rise = 40, splay = 25, thick = 0.14, yaws = { 40, 0, -40 }, at = { 0.15, 0.5, 0.85 }, hip = 0.3, color = "leg" },
	add = {
		Head = {
			{ "box", { 0.28, 0.28, 0.14 }, on = "skull", face = "right", uv = { 0.3, 0.25 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { -0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.14, 0.3, 0.14 }, on = "skull", face = "bottom", uv = { 0, 0.5 }, sink = 0.05, color = "dark" },
		},
		Abdomen = {
			{ "box", { 1.1, 0.9, 0.45 }, on = "abdomen", face = "back", uv = { 0, -0.05 }, sink = 0.05, color = "base", name = "rear" },
			{ "box", { 0.5, 0.4, 0.25 }, on = "rear", face = "back", uv = { 0, -0.1 }, sink = 0.05, color = "base" },
			{ "box", { 1.2, 1.3, 0.2 }, on = "abdomen", face = "top", uv = { 0, 0.1 }, sink = 0.05, color = "base", name = "hump" },
			{ "box", { 0.2, 0.2, 0.7 }, on = "abdomen", face = "top", uv = { 0.35, -0.75 }, sink = 0.1, rot = { -20, 0, 0 }, color = "tube", name = "tube", mirror = true },
			{ "box", { 0.24, 0.24, 0.16 }, on = "tube", face = "top", uv = { 0, 0 }, sink = 0.05, color = "tip", mat = "smooth", mirror = true },
		},
	},
}
