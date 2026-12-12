-- Waxwing (v1, 2026-11-27): Flyer template. Soft brown-pink body and head, swept-back pointed crest (tilted plates on
-- the skull top), black mask across the eyes, grey-brown wings with small red tips, yellow band at the tail tip.
return {
	archetype = "Flyer",
	name = "Waxwing",
	scale = 0.75,
	palette = { base = "A87A68", wing = "6E5A50", black = "16151A", yellow = "E8C020", red = "C42A26", white = "F4F0EA", beak = "2A2A2E" },
	body = { len = 2.2, w = 1.4, h = 1.3, float = 3.0 },
	head = { len = 1.1, w = 1.2, h = 1.1, up = 0.25, beak = { len = 0.35, w = 0.32, h = 0.24, v = -0.1, color = "beak" } },
	wing = { span = 2.2, chord = 1.2, t = 0.18, at = 0.35, v = 0.35, color = "wing", tip = { span = 1.6, chord = 0.9, back = 0.25, color = "wing" } },
	tail = { len = 0.9, w = 0.8, t = 0.22, up = 0.15 },
	feet = { len = 0.3, t = 0.12, color = "black", at = 0.7 },
	add = {
		Head = {
			{ "box", { 0.5, 0.9, 0.5 }, on = "skull", face = "top", uv = { 0, -0.25 }, sink = 0.2, rot = { 35, 0, 0 }, color = "base", name = "crest" },
			{ "box", { 1.06, 0.32, 0.12 }, on = "skull", face = "front", uv = { 0, 0.2 }, sink = 0.06, color = "black", name = "mask" },
			{ "box", { 0.12, 0.12, 0.08 }, on = "mask", face = "front", uv = { 0.3, 0.05 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
		},
		Tail = {
			{ "box", { 0.7, 0.28, 0.1 }, on = "tail", face = "top", uv = { 0, -0.3 }, sink = 0.05, color = "yellow", name = "band" },
			{ "box", { 0.7, 0.28, 0.1 }, on = "tail", face = "bottom", uv = { 0, -0.3 }, sink = 0.04, color = "yellow", name = "bandlow" },
		},
		WingTip = {
			{ "box", { 0.22, 0.22, 0.1 }, on = "wingtip", face = "top", uv = { 0.1, -0.3 }, sink = 0.05, color = "red", mat = "smooth" },
			{ "box", { 0.22, 0.22, 0.1 }, on = "wingtip", face = "top", uv = { 0.45, -0.3 }, sink = 0.04, color = "red", mat = "smooth" },
		},
	},
}
