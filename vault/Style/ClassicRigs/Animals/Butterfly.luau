-- Butterfly (v1, 2026-11-27): Flyer template. Thin dark body, big orange wings with black borders and white dots
-- (fore wing = wing, hind wing = an extra plate on the same bone), club feelers. Second Flyer example.
local wing = {
	-- hind wing: a second plate behind the fore wing, a little lower so the two do not share a plane
	{ "box", { 2.0, 0.18, 1.7 }, { -0.35, -0.06, 1.75 }, "orange", rel = "wing", name = "hind" },
	-- black borders
	{ "box", { 0.45, 2.2, 0.12 }, on = "wing", face = "top", uv = { 0.8, 0 }, sink = 0.06, color = "black" },
	{ "box", { 2.6, 0.4, 0.12 }, on = "wing", face = "top", uv = { 0, 0.78 }, sink = 0.07, color = "black" },
	{ "box", { 0.4, 1.5, 0.12 }, on = "hind", face = "top", uv = { 0.76, 0 }, sink = 0.06, color = "black" },
	{ "box", { 1.8, 0.36, 0.12 }, on = "hind", face = "top", uv = { 0, -0.74 }, sink = 0.07, color = "black" },
	-- dots
	{ "box", { 0.24, 0.24, 0.14 }, on = "wing", face = "top", uv = { 0.85, 0.5 }, sink = 0.04, color = "white", mat = "smooth" },
	{ "box", { 0.24, 0.24, 0.14 }, on = "wing", face = "top", uv = { 0.85, -0.3 }, sink = 0.04, color = "white", mat = "smooth" },
	{ "box", { 0.7, 0.7, 0.12 }, on = "wing", face = "top", uv = { 0.1, 0 }, sink = 0.06, color = "yellow" },
	{ "box", { 0.5, 0.5, 0.12 }, on = "hind", face = "top", uv = { 0.1, 0 }, sink = 0.06, color = "yellow" },
}
return {
	archetype = "Flyer",
	name = "Butterfly",
	scale = 0.75,
	palette = { base = "2A2118", black = "15110D", orange = "F58A1F", yellow = "FBD13A", white = "FAF8F0" },
	body = { len = 2.6, w = 0.7, h = 0.7, float = 3.0 },
	head = { len = 0.8, w = 0.9, h = 0.85, up = 0.1 },
	wing = { span = 2.8, chord = 2.3, t = 0.2, at = 0.3, v = 0.6, color = "orange" },
	add = {
		Head = {
			{ "box", { 0.3, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.15 }, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.16, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.1, 0.1, 1.0 }, on = "skull", face = "top", uv = { 0.45, 0.6 }, sink = 0.15, rot = { -40, 0, -20 }, color = "black", name = "feeler", mirror = true },
			{ "box", { 0.22, 0.22, 0.22 }, on = "feeler", face = "top", uv = { 0, 0 }, sink = 0.06, color = "yellow", mat = "smooth", mirror = true },
		},
		Wing = wing,
	},
}
