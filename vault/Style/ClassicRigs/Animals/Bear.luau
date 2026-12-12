-- Bear (v1, 2026-11-27, Opus batch): Quadruped template. Heavy brown bear: wide deep body with a shoulder hump,
-- thick short legs with dark paws and cream claws, big head on a short neck, tan muzzle with a black nose,
-- round ears with tan insides, short stubby tail.
local claws = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.18, 0.2, 0.18 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Bear",
	scale = 1.05,
	palette = { base = "5A3217", tan = "C8955A", dark = "2E190C", black = "120D0A", white = "FFFFFF", claw = "F1E6CC", hoof = "3A2010" },
	body = { len = 4.6, w = 3.0, h = 2.8 },
	leg = { len = 1.6, thick = 1.25, depth = 1.35, hoofH = 0.45 },
	neck = { len = 1.5, w = 2.1, d = 2.0, angle = 55, at = 0.2 },
	head = { w = 2.6, h = 2.2, len = 2.0, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 1.4, h = 1.0, len = 1.0, v = -0.4, sink = 0.3, color = "tan" } },
	tail = { len = 0.7, thick = 0.6, angle = 110, at = 0.25 },
	add = {
		Body = {
			-- shoulder hump
			{ "box", { 2.4, 1.8, 0.6 }, on = "body", face = "top", uv = { 0, 0.45 }, sink = 0.1, color = "base" },
			-- lighter belly panel
			{ "box", { 1.6, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "dark" },
		},
		Head = {
			{ "box", { 0.62, 0.42, 0.2 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.5, 0.08, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, color = "dark", mat = "smooth" },
			{ "box", { 0.4, 0.46, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- round ears: a block with a tan inside
			{ "box", { 0.8, 0.6, 0.55 }, on = "skull", face = "top", uv = { 0.66, -0.1 }, sink = 0.1, color = "base", name = "ear", mirror = true },
			{ "box", { 0.45, 0.4, 0.14 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "tan", mirror = true },
		},
		LegF = claws,
		LegB = claws,
	},
}
