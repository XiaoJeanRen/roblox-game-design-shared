-- Koi (v1, 2026-11-27): Swimmer template, side-to-side swim. Chubby white fish with big orange and black patches
-- (different on each side, as on a real koi), two barbels at the mouth, long drooping orange side fins, a long low
-- dorsal and a wide flowing forked tail fin.
return {
	archetype = "Swimmer",
	name = "Koi",
	scale = 0.9,
	palette = { base = "F4F1EA", orange = "E8611A", black = "1A1714", lips = "F2B48C", shine = "FFFFFF" },
	body = { len = 3.0, w = 1.7, h = 1.9, float = 1.5 },
	head = { len = 1.2, w = 1.5, h = 1.6, up = 0.02,
		snout = { len = 0.45, w = 0.9, h = 0.7, v = -0.25, sink = 0.3, color = "lips" } },
	tail = { len = 1.0, w = 1.1, h = 1.3, seg2 = { len = 0.6, w = 0.6, h = 0.8 } },
	fluke = { span = 3.4, len = 1.7, t = 0.18, fork = 28, color = "orange" },
	fin = { len = 1.5, w = 0.9, t = 0.15, at = 0.2, v = -0.6, droop = 35, sweep = 30, color = "orange" },
	dorsal = { h = 0.6, len = 1.9, t = 0.18, at = 0.5, shape = "box", color = "orange" },
	add = {
		Body = {
			-- right side: big orange saddle and a black blotch behind it
			{ "box", { 1.5, 1.1, 0.14 }, on = "body", face = "right", uv = { 0.3, 0.3 }, sink = 0.07, color = "orange" },
			{ "box", { 0.7, 0.6, 0.14 }, on = "body", face = "right", uv = { -0.55, 0.15 }, sink = 0.07, color = "black" },
			-- left side: orange further back, black near the head
			{ "box", { 1.4, 1.0, 0.14 }, on = "body", face = "left", uv = { -0.25, 0.25 }, sink = 0.07, color = "orange" },
			{ "box", { 0.6, 0.55, 0.14 }, on = "body", face = "left", uv = { 0.6, 0.45 }, sink = 0.07, color = "black" },
			-- back: orange patch across the top, beside the dorsal
			{ "box", { 1.3, 1.2, 0.14 }, on = "body", face = "top", uv = { 0, 0.55 }, sink = 0.07, color = "orange" },
			{ "box", { 0.9, 0.6, 0.14 }, on = "body", face = "top", uv = { 0.15, -0.7 }, sink = 0.07, color = "black" },
		},
		Tail = {
			{ "box", { 0.7, 0.5, 0.14 }, on = "tail", face = "right", uv = { 0, 0.3 }, sink = 0.07, color = "black" },
			{ "box", { 0.6, 0.6, 0.14 }, on = "tail", face = "left", uv = { 0.1, 0.2 }, sink = 0.07, color = "orange" },
		},
		Head = {
			-- orange cap on the head
			{ "box", { 1.1, 0.8, 0.14 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.07, color = "orange" },
			{ "box", { 0.34, 0.34, 0.09 }, on = "skull", face = "right", uv = { 0.35, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
			-- mouth and barbels hanging from the corners of the snout
			{ "box", { 0.5, 0.12, 0.09 }, on = "snout", face = "front", uv = { 0, -0.2 }, color = "black", mat = "smooth" },
			{ "box", { 0.08, 0.08, 0.38 }, on = "snout", face = "bottom", uv = { 0.85, 0.7 }, sink = 0.05, rot = { 40, 0, 0 }, color = "orange", mat = "smooth", mirror = true },
		},
	},
}
