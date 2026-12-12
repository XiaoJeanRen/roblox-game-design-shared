-- Platybelodon (v1, 2026-11-27, Opus batch): Quadruped template, no knees. Shovel-tusker: elephant-like body on
-- thick legs, a long flat lower jaw sticking straight forward from the bottom of the face like a wide shovel with two
-- flat ivory teeth at its tip, a short flat trunk lying on top of it, small side ears, no curved tusks, dusty brown.
return {
	archetype = "Quadruped",
	name = "Platybelodon",
	scale = 1.0,
	palette = { base = "5C4836", dark = "3A2C22", tooth = "D8CCAE", black = "120E0A", white = "FFFFFF", hoof = "4A3C30", nail = "B8AA8C" },
	body = { len = 4.4, w = 2.8, h = 2.6 },
	leg = { len = 1.8, thick = 1.1, depth = 1.2, hoofH = 0.35 },
	neck = { len = 1.0, w = 2.2, d = 2.0, angle = 75, at = 0.25 },
	head = { w = 2.4, h = 2.1, len = 1.8, pitch = 0, up = 0.2, fwd = 0.3 },
	tail = { len = 1.4, thick = 0.25, angle = 15, at = 0.3, tuft = { thick = 0.4, len = 0.4, color = "dark" } },
	add = {
		Head = {
			-- the shovel: long flat lower jaw straight forward from the bottom of the face
			{ "box", { 1.7, 0.4, 2.3 }, on = "skull", face = "front", uv = { 0, -0.72 }, sink = 0.1, color = "base", name = "jaw" },
			{ "box", { 2.1, 0.65, 0.22 }, on = "jaw", face = "bottom", uv = { 0, 0.72 }, sink = 0.1, color = "base" },
			{ "box", { 0.55, 0.32, 0.14 }, on = "jaw", face = "front", uv = { 0.4, 0.1 }, sink = 0.05, color = "tooth", mat = "smooth", mirror = true },
			-- short flat trunk lying on top of the shovel
			{ "box", { 1.0, 1.7, 0.4 }, on = "jaw", face = "top", uv = { 0, -0.2 }, sink = 0.05, color = "dark", name = "trunk" },
			{ "box", { 0.16, 0.14, 0.1 }, on = "trunk", face = "front", uv = { 0.45, 0 }, color = "black", mat = "smooth", mirror = true },
			-- eyes on the skull front above the trunk, small side ears
			{ "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.8, 0.9, 0.16 }, on = "skull", face = "right", uv = { -0.4, 0.2 }, sink = 0.04, color = "dark", mirror = true },
		},
		LegF = {
			{ "box", { 0.28, 0.2, 0.14 }, on = "hoof", face = "front", uv = { -0.5, -0.2 }, sink = 0.05, color = "nail", mat = "smooth" },
			{ "box", { 0.28, 0.2, 0.14 }, on = "hoof", face = "front", uv = { 0.5, -0.2 }, sink = 0.05, color = "nail", mat = "smooth" },
		},
	},
}
