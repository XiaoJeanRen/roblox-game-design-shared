-- Swallow (v1, 2026-11-27): Flyer template. Small; glossy dark blue back, head and swept pointed wings (narrow tip
-- bones set well back), cream belly, red throat, tiny black beak, deeply forked tail = a short tail stub with two
-- long thin prongs splayed out from its back face.
return {
	archetype = "Flyer",
	name = "Swallow",
	scale = 0.7,
	palette = { base = "1C2558", dark = "10142E", cream = "F1E3C4", red = "C8402E", black = "15151A", white = "F7F4EE" },
	body = { len = 2.0, w = 1.3, h = 1.2, float = 3.0, belly = { color = "cream", h = 0.45 } },
	head = { len = 1.1, w = 1.2, h = 1.1, up = 0.2, beak = { len = 0.35, w = 0.3, h = 0.2, v = 0.0, color = "black" } },
	wing = { span = 2.2, chord = 1.1, t = 0.16, at = 0.35, v = 0.4, back = 0.2, tip = { span = 1.9, chord = 0.6, back = 0.45, color = "dark" } },
	tail = { len = 0.6, w = 0.7, t = 0.2, up = 0.15 },
	feet = { len = 0.3, t = 0.12, color = "black", at = 0.7 },
	add = {
		Head = {
			{ "box", { 0.24, 0.28, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.35 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.7, 0.26, 0.14 }, on = "skull", face = "front", uv = { 0, -0.62 }, sink = 0.07, color = "red", name = "throat" },
		},
		Tail = {
			{ "box", { 0.16, 0.14, 2.1 }, on = "tail", face = "back", uv = { 0.55, 0 }, sink = 0.3, rot = { 0, 17, 0 }, color = "base", name = "prong", mirror = true },
		},
	},
}
