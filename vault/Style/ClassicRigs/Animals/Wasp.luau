-- Wasp (v1, 2026-11-27): Flyer template. Slim black thorax with yellow marks, yellow face with tall black eyes and
-- long bent feelers, a thin waist (the tail bone's main box is the link) and a long pointed yellow abdomen with
-- black bands, black tip and sting. Slim dark smoky wings swept back (blade boxes turned about Y), long dangling legs.
local abd = { -- abdomen hangs off the thin waist link
	{ "box", { 1.25, 1.15, 2.2 }, { 0, -0.3, 1.55 }, "yellow", rel = "tail", rot = { 12, 0, 0 }, name = "abd" },
	{ "box", { 0.8, 0.72, 0.7 }, { 0, -0.05, 1.3 }, "black", rel = "abd", name = "tip" },
	{ "box", { 0.14, 0.14, 0.55 }, on = "tip", face = "back", uv = { 0, -0.1 }, sink = 0.1, color = "black", mat = "smooth" },
}
for _, z in { -0.45, 0.15, 0.72 } do
	table.insert(abd, { "box", { 1.33, 1.23, 0.26 }, { 0, 0, z }, "black", rel = "abd" })
end

local body = {
	{ "box", { 0.25, 0.45, 0.14 }, on = "body", face = "top", uv = { 0.5, -0.1 }, sink = 0.07, color = "yellow", mirror = true },
	{ "box", { 0.7, 0.22, 0.14 }, on = "body", face = "top", uv = { 0, 0.72 }, sink = 0.07, color = "yellow" },
}
-- two more pairs of long legs (the template's feet are the middle pair)
for _, l in { { v = 0.55, len = 1.25 }, { v = -0.75, len = 1.6 } } do
	table.insert(body, { "box", { 0.12, 0.12, l.len }, on = "body", face = "bottom", uv = { 0.5, l.v }, sink = 0.1, color = "black", mat = "smooth", mirror = true })
end

return {
	archetype = "Flyer",
	name = "Wasp",
	scale = 0.8,
	palette = { yellow = "F2C21E", black = "1A1612", smoke = "4A3F36", vein = "241E1A", white = "FAF8F0" },
	body = { len = 1.4, w = 1.1, h = 1.1, float = 3.2, color = "black" },
	head = { len = 0.8, w = 1.0, h = 1.0, up = 0.1, color = "yellow" },
	wing = { span = 0.6, chord = 0.5, t = 0.1, at = 0.3, v = 0.9, back = 0, color = "smoke" },
	tail = { len = 0.9, w = 0.36, t = 0.36, up = -0.05, color = "black" },
	feet = { len = 1.45, t = 0.12, color = "black", at = 0.55 },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.3, 0.62, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.15 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { 0.2, 0.5 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.6, 0.45, 0.14 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.07, color = "black" },
			{ "box", { 0.16, 0.2, 0.22 }, on = "skull", face = "front", uv = { 0.2, -0.68 }, sink = 0.08, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.08, 0.08, 1.1 }, on = "skull", face = "top", uv = { 0.35, 0.7 }, sink = 0.12, rot = { -45, 0, -15 }, color = "black", name = "feeler", mirror = true },
		},
		Wing = {
			-- swept-back fore blade and a shorter hind blade
			{ "box", { 1.9, 0.1, 0.5 }, { 0.9, 0.25, 0.38 }, "smoke", rel = "wing", rot = { 0, -25, 16 }, name = "blade" },
			{ "box", { 1.2, 0.12, 0.1 }, on = "blade", face = "top", uv = { 0, 0.5 }, sink = 0.06, color = "vein" },
			{ "box", { 1.45, 0.08, 0.38 }, { 0.6, 0.12, 0.8 }, "smoke", rel = "wing", rot = { 0, -32, 16 } },
		},
		Tail = abd,
	},
}
