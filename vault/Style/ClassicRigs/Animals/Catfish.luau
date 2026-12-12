-- Catfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Wide flat head wider than the body, a big wide dark
-- mouth, long dark whisker barbels sticking straight out sideways as rods (plus short chin barbels), small eyes
-- high on the head, smooth olive-brown body with a pale belly, low long dorsal and anal fins, rounded tail fin.
return {
	archetype = "Swimmer",
	name = "Catfish",
	scale = 0.85,
	palette = { base = "5E5030", belly = "C9BC98", fin = "40361F", whisker = "1A1610", mouth = "2A1E16", lip = "8A7650",
		eye = "D8C25A", black = "0C0B08", shine = "FFFFFF" },
	body = { len = 4.0, w = 1.8, h = 1.4, float = 1.4, belly = { color = "belly", h = 0.35 } },
	head = { len = 1.6, w = 2.3, h = 1.1, up = -0.08,
		snout = { len = 0.3, w = 1.9, h = 0.55, v = -0.35, sink = 0.4, color = "lip" } },
	tail = { len = 1.4, w = 1.1, h = 1.0 },
	fluke = { span = 1.9, len = 1.1, t = 0.14, fork = 0, color = "fin" },
	fin = { len = 1.0, w = 0.6, t = 0.12, at = 0.12, v = -0.7, droop = 15, sweep = 30, color = "fin" },
	dorsal = { h = 0.4, len = 1.6, t = 0.14, at = 0.45, shape = "box", color = "fin" },
	add = {
		Body = {
			-- long low anal fin under the rear half
			{ "box", { 0.12, 1.8, 0.4 }, on = "belly", face = "bottom", uv = { 0, -0.4 }, sink = 0.05, color = "fin" },
		},
		Tail = {
			{ "box", { 0.12, 0.9, 0.3 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "fin" },
		},
		Head = {
			-- big wide mouth across the snout front
			{ "box", { 1.6, 0.22, 0.09 }, on = "snout", face = "front", uv = { 0, -0.1 }, color = "mouth", mat = "smooth" },
			-- small eyes high on the head sides
			{ "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.45 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.2, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			-- long whisker barbels sticking straight out sideways from the front corners of the head
			{ "box", { 0.1, 0.1, 1.8 }, on = "skull", face = "right", uv = { 0.8, -0.1 }, sink = 0.05, color = "whisker", mat = "smooth", mirror = true },
			-- shorter upper barbels near the nostrils, angled up and out
			{ "box", { 0.08, 0.08, 0.6 }, on = "skull", face = "top", uv = { 0.55, 0.85 }, sink = 0.05, rot = { 0, 0, -30 }, color = "whisker", mat = "smooth", mirror = true },
			-- short dark chin barbels angled forward
			{ "box", { 0.07, 0.07, 0.45 }, on = "skull", face = "bottom", uv = { 0.35, 0.7 }, sink = 0.05, rot = { 40, 0, 0 }, color = "whisker", mat = "smooth", mirror = true },
		},
	},
}
