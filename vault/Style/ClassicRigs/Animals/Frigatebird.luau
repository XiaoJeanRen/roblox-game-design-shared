-- Frigatebird (v1, 2026-11-27): Flyer template. Black seabird with long narrow wings bent back at the wrist (tip
-- bone set well back) and a brown bar on the upper wing, a deeply forked tail (two long prongs splayed apart), a
-- big red inflated throat pouch hanging under the head, and a long grey bill with a down-hooked tip.
return {
	archetype = "Flyer",
	name = "Frigatebird",
	scale = 0.8,
	palette = { base = "1A1A1E", wing = "222026", brown = "7A5A3E", red = "D8282A", grey = "8A8780", ring = "6A6670", black = "0C0C0E", white = "FAFAF6" },
	body = { len = 2.4, w = 1.3, h = 1.2, float = 3.6 },
	head = { len = 0.9, w = 0.9, h = 0.8, up = 0.35, beak = { len = 1.4, w = 0.2, h = 0.22, v = 0.0, color = "grey" } },
	wing = { span = 3.0, chord = 1.0, t = 0.14, at = 0.35, v = 0.4, color = "wing", tip = { span = 3.0, chord = 0.8, back = 0.75, color = "wing" } },
	tail = { len = 0.5, w = 0.7, t = 0.16, up = 0.2 },
	feet = { len = 0.4, t = 0.14, color = "black", at = 0.55 },
	add = {
		Body = {
			-- big red throat pouch hanging under the head
			{ "box", { 1.06, 0.88, 0.82 }, on = "body", face = "front", uv = { 0, -0.42 }, sink = 0.12, color = "red", mat = "smooth", name = "pouch" },
		},
		Head = {
			-- eye: grey ring, black pupil, glint
			{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.4 }, sink = 0.05, color = "ring", mat = "smooth", name = "ring", mirror = true },
			{ "box", { 0.16, 0.16, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.06, 0.06, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- hooked tip of the bill
			{ "box", { 0.2, 0.22, 0.28 }, on = "beak", face = "bottom", uv = { 0, 0.86 }, sink = 0.05, color = "grey", mat = "smooth" },
		},
		Wing = {
			-- brown bar along the upper wing
			{ "box", { 2.4, 0.3, 0.1 }, on = "wing", face = "top", uv = { 0.05, 0.1 }, sink = 0.05, color = "brown" },
		},
		Tail = {
			-- deeply forked tail: two long prongs splayed apart
			{ "box", { 0.2, 0.12, 1.9 }, { 0.35, 0, 1.05 }, "base", rel = "tail", rot = { 0, 14, 0 } },
			{ "box", { 0.2, 0.12, 1.9 }, { -0.35, 0, 1.05 }, "base", rel = "tail", rot = { 0, -14, 0 } },
		},
	},
}
