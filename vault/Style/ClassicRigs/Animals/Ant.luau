-- Ant (v1, 2026-11-27): Insect template. Three clear body parts (big head, small thorax, large raised abdomen),
-- six thin angled legs, bent feelers, mandibles. Dark red-brown with a black abdomen. First Insect example.
return {
	archetype = "Insect",
	name = "Ant",
	scale = 0.9,
	palette = { base = "8C2F1B", dark = "2A1512", black = "121010", white = "F6F3EA" },
	body = { len = 1.5, w = 1.0, h = 0.95, float = 0.8 },
	head = { len = 1.3, w = 1.4, h = 1.2, up = 0.15, feelers = { len = 1.3, t = 0.18, lean = 50, splay = 25, color = "black" } },
	abdomen = { len = 2.2, w = 1.6, h = 1.5, up = 0.25, color = "dark" },
	leg = { pairs = 3, up = 0.85, rise = 28, splay = 30, thick = 0.24, fan = 42, color = "dark" },
	add = {
		Head = {
			{ "box", { 0.4, 0.5, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.14, 0.09 }, on = "eye", face = "front", uv = { -0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.18, 0.18, 0.5 }, on = "skull", face = "front", uv = { 0.35, -0.7 }, sink = 0.1, rot = { 0, 25, 0 }, color = "black", mat = "smooth", mirror = true },
		},
		Abdomen = {
			{ "box", { 1.68, 1.58, 0.16 }, { 0, 0, -0.2 }, "base", rel = "abdomen" },
			{ "box", { 1.68, 1.58, 0.16 }, { 0, 0, 0.45 }, "base", rel = "abdomen" },
		},
	},
}
