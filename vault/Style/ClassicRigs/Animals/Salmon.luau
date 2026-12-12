-- Salmon (v1, 2026-11-27): Swimmer template, side-to-side swim. Streamlined silver fish with a dark blue-green
-- back, a pink stripe along each side, and a hooked lower jaw (kype) curling up at the front of the snout.
return {
	archetype = "Swimmer",
	name = "Salmon",
	scale = 0.9,
	palette = { base = "9AA2A8", back = "1E4546", pink = "D9637A", fin = "2A4E4C", belly = "E4E6E2", black = "0C0D0E", shine = "FFFFFF", eye = "C9B27A", jaw = "7E868C" },
	body = { len = 4.0, w = 1.3, h = 1.5, float = 1.6, belly = { color = "belly", h = 0.35 } },
	head = { len = 1.3, w = 1.15, h = 1.25, up = 0.02,
		snout = { len = 0.7, w = 0.8, h = 0.55, v = -0.15, sink = 0.3 } },
	tail = { len = 1.2, w = 0.9, h = 1.0, seg2 = { len = 0.6, w = 0.5, h = 0.6 } },
	fluke = { span = 2.0, len = 0.9, t = 0.14, fork = 14, color = "fin" },
	fin = { len = 0.6, w = 0.4, t = 0.1, at = 0.2, v = -0.5, droop = 30, sweep = 35, color = "fin" },
	dorsal = { h = 0.75, len = 0.8, t = 0.14, at = 0.45, color = "fin" },
	add = {
		Body = {
			-- dark back panel on top, pink stripe along each side
			{ "box", { 1.1, 3.7, 0.12 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.05, color = "back" },
			{ "box", { 3.6, 0.24, 0.1 }, on = "body", face = "right", uv = { 0, 0.1 }, sink = 0.05, color = "pink", mirror = true },
			{ "box", { 3.7, 0.4, 0.12 }, on = "body", face = "right", uv = { 0, 0.7 }, sink = 0.06, color = "back", mirror = true },
			-- small adipose fin near the tail
			{ "box", { 0.12, 0.35, 0.3 }, on = "body", face = "top", uv = { 0, -0.85 }, sink = 0.04, color = "fin" },
		},
		Tail = {
			{ "box", { 0.7, 0.75, 0.12 }, on = "tail", face = "top", uv = { 0, 0 }, sink = 0.05, color = "back" },
		},
		Head = {
			{ "box", { 0.95, 1.1, 0.12 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "back" },
			{ "box", { 0.34, 0.32, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.2, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "shine", mat = "smooth", mirror = true },
			-- hooked lower jaw: a hanging block at the snout tip with a hook rising in front
			{ "box", { 0.55, 0.4, 0.45 }, on = "snout", face = "bottom", uv = { 0, 0.6 }, sink = 0.05, color = "jaw", name = "kype" },
			{ "box", { 0.3, 0.32, 0.25 }, on = "kype", face = "front", uv = { 0, 0.3 }, sink = 0.04, color = "jaw" },
		},
	},
}
