-- WaterBoatman (v1, 2026-11-27): Insect template. Oval flat water bug: low wide body, striped brown back, big dark
-- eyes on a broad short head, two walking leg pairs plus long flattened oar legs held out to the sides (static
-- boxes on the abdomen).
return {
	archetype = "Insect",
	name = "WaterBoatman",
	scale = 1.1,
	palette = { base = "5A3C22", stripe = "2A1A10", pale = "B89460", leg = "6E5030", oar = "8A6A40", black = "121010",
		eyepatch = "3A2A20", white = "F6F3EA" },
	body = { len = 1.1, w = 1.9, h = 0.5, float = 0.3 },
	head = { len = 0.6, w = 1.6, h = 0.4, up = 0.15 },
	abdomen = { len = 2.2, w = 2.1, h = 0.45 },
	leg = { pairs = 2, up = 0.3, rise = 20, splay = 25, thick = 0.14, fan = 40, hip = 0.3, color = "leg" },
	add = {
		Abdomen = {
			-- stripes across the back
			{ "box", { 1.7, 0.18, 0.1 }, on = "abdomen", face = "top", uv = { 0, 0.5 }, sink = 0.04, color = "stripe" },
			{ "box", { 1.7, 0.18, 0.12 }, on = "abdomen", face = "top", uv = { 0, 0.05 }, sink = 0.05, color = "stripe" },
			{ "box", { 1.5, 0.18, 0.1 }, on = "abdomen", face = "top", uv = { 0, -0.4 }, sink = 0.04, color = "stripe" },
			{ "box", { 1.0, 0.3, 0.3 }, on = "abdomen", face = "back", uv = { 0, 0 }, sink = 0.1, color = "base" },
			-- oar legs held out to the sides
			{ "box", { 0.15, 0.15, 1.5 }, on = "abdomen", face = "right", uv = { -0.2, -0.1 }, sink = 0.05, rot = { 0, -25, 0 }, color = "leg", name = "oarArm", mirror = true },
			{ "box", { 1.4, 0.1, 0.5 }, on = "oarArm", face = "right", uv = { 0, 0 }, sink = 0.05, color = "oar", mirror = true },
		},
		Head = {
			{ "box", { 0.45, 0.35, 0.16 }, on = "skull", face = "right", uv = { 0.05, 0.05 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.25, 0.25 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.6, 0.25, 0.12 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.04, color = "pale" },
		},
	},
}
