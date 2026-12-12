-- Duck (shaped pilot, 2026-11-27): Animals/Duck.luau with the shaping pass. Biped template.
-- Species notes (mallard drake): short legs set far back, the feathered thigh mostly inside the body, a short bare
-- orange shank (stick leg, no shinFit) angled forward; webbed feet that widen and flatten toward the toes; boat-
-- shaped level body, the back sloping down toward the chest; short green neck with a white ring, thinner at the
-- head; flat wide bill, thin and flat toward the tip; folded wings narrowing to the tip; short dark tail turned up.
return {
	archetype = "Biped",
	name = "Duck",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "857565", wing = "5A4E44", green = "1F6E45", ring = "F5F5F0", chest = "6B3A26", bill = "F2C230", orange = "F28A24", black = "14161C", white = "FFFFFF", tail = "2A2A30" },
	body = { w = 2.4, h = 3.4, d = 2.0, lean = 82, hipAt = 0.42, taper = { 0.88, { 1, 0.8 } } },
	leg = { len = 1.7, thick = 0.4, depth = 0.45, x = 0.6, knee = true, kneeAt = 0.6, shin = 0.75, footLen = 1.25, footH = 0.24,
		color = "base", shinColor = "orange", foot = "orange",
		shape = { lean = 12, shinLean = 8, taper = 0.6, flare = 1.7, shinTaper = 0.9, footTaper = { 1.3, { 1, 0.45 } } } },
	neck = { len = 2.0, w = 1.1, d = 1.1, angle = 14, rise = 0.2, color = "green", taper = 0.85 },
	head = { w = 1.5, h = 1.35, len = 1.6, fwd = 0.15, color = "green" },
	arm = { len = 2.2, thick = 0.3, depth = 1.4, at = 0.58, angle = -80, color = "wing", taper = 0.65 },
	tail = { len = 1.3, w = 1.2, t = 0.35, angle = 112, rise = 0.6, color = "tail", taper = 0.7 },
	add = {
		Body = {
			{ "box", { 2.0, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.55 }, sink = 0.07, color = "chest" },
			{ "box", { 1.9, 1.4, 0.14 }, on = "body", face = "top", uv = { 0, -0.1 }, sink = 0.07, color = "chest" },
		},
		Neck = {
			{ "box", { 1.16, 0.22, 1.16 }, on = "neck", face = "front", uv = { 0, -0.15 }, sink = 1.12, color = "ring" },
		},
		Head = {
			{ "box", { 0.3, 0.34, 0.08 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			-- bill: flat underside, top sloping down to a thin tip that is a little wider than the base
			{ "box", { 1.1, 0.36, 1.15 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.25, color = "bill", mat = "smooth", name = "bill",
				taper = { 1.08, { 1, 0.5 }, axis = "-z" } },
			{ "box", { 0.28, 0.12, 0.12 }, on = "bill", face = "top", uv = { 0, -0.2 }, sink = 0.1, color = "black", mat = "smooth" },
		},
		Tail = {
			{ "box", { 0.5, 0.5, 0.3 }, on = "tail", face = "back", uv = { 0, 0.7 }, sink = 0.17, color = "tail" },
		},
	},
}
