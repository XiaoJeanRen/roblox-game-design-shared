-- Pterosaur (v1, 2026-11-27): Flyer template. Pteranodon: small brown body, head carried high with a long smooth
-- toothless beak in front and a long red crest sweeping back, very wide tan leathery wings with tip bones (dark
-- leading-edge bone, small claws at the wrist), stubby tail. Biggest of the Flyer set.
return {
	archetype = "Flyer",
	name = "Pterosaur",
	scale = 1.0,
	palette = { base = "7A5A3A", wing = "C99A60", dark = "4A3422", beak = "E8D49A", crest = "C2462E", black = "141110", white = "F7F4EE" },
	body = { len = 2.2, w = 1.3, h = 1.2, float = 3.5 },
	head = { len = 1.4, w = 1.0, h = 1.0, up = 0.5, beak = { len = 2.4, w = 0.5, h = 0.45, v = -0.25, color = "beak" } },
	wing = { span = 3.4, chord = 2.0, t = 0.2, at = 0.3, v = 0.4, color = "wing", tip = { span = 2.4, chord = 1.1, back = 0.55, color = "wing" } },
	tail = { len = 0.6, w = 0.3, t = 0.25, up = 0.1 },
	feet = { len = 0.6, t = 0.18, color = "dark", at = 0.8 },
	add = {
		Head = {
			{ "box", { 0.22, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.65, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.26, 0.8, 2.0 }, on = "skull", face = "back", uv = { 0, 0.6 }, sink = 0.1, color = "crest", mat = "smooth", name = "crest" },
		},
		Wing = {
			{ "box", { 3.2, 0.14, 0.24 }, on = "wing", face = "top", uv = { 0, 0.85 }, sink = 0.06, color = "dark" },
			{ "box", { 0.3, 0.3, 0.35 }, on = "wing", face = "front", uv = { 0.85, 0 }, sink = 0.1, color = "dark", mat = "smooth" },
		},
		WingTip = {
			{ "box", { 2.2, 0.12, 0.22 }, on = "wingtip", face = "top", uv = { 0, 0.8 }, sink = 0.06, color = "dark" },
		},
	},
}
