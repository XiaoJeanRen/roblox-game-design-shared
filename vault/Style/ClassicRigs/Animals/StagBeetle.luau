-- StagBeetle (v1, 2026-11-27): Insect template. Black flat wide head and thorax, glossy chestnut wing shell split
-- down the middle with shine strips, and huge smooth reddish antler-like mandibles: each is two raw-coordinate
-- boxes (out-forward-up, then curving in) with an inner tooth and an upward tine. Short elbowed feelers.
return {
	archetype = "Insect",
	name = "StagBeetle",
	scale = 0.9,
	palette = { base = "18120F", shell = "3A160A", shine = "6E3418", jaw = "7A3A1A", line = "0B0807", white = "F6F3EA" },
	body = { len = 1.3, w = 2.0, h = 0.8, float = 0.5 },
	head = { len = 1.2, w = 2.3, h = 0.6, up = 0.05, feelers = { len = 0.55, t = 0.1, lean = 30, splay = 55 } },
	abdomen = { len = 2.6, w = 2.2, h = 1.0, up = 0.18, color = "shell" },
	leg = { pairs = 3, up = 0.6, rise = 25, splay = 35, thick = 0.24, fan = 40, hip = 0.3 },
	add = {
		Head = {
			{ "box", { 0.38, 0.34, 1.45 }, { 0.8, 1.175, -2.0 }, "jaw", rot = { 15.5, -18.4, 0 }, mat = "smooth", mirror = true },
			{ "box", { 0.3, 0.3, 1.25 }, { 0.775, 1.425, -3.1 }, "jaw", rot = { 7.8, 24.2, 0 }, mat = "smooth", mirror = true },
			{ "box", { 0.5, 0.2, 0.2 }, { 0.635, 1.225, -2.225 }, "jaw", rot = { 0, -34, 0 }, mat = "smooth", mirror = true },
			{ "box", { 0.18, 0.45, 0.18 }, { 0.74, 1.66, -3.0 }, "jaw", mat = "smooth", mirror = true },
			{ "box", { 0.26, 0.26, 0.12 }, on = "skull", face = "right", uv = { -0.2, 0.15 }, color = "line", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 1.6, 0.25, 0.14 }, on = "skull", face = "top", uv = { 0, 0.65 }, sink = 0.07, color = "base" },
		},
		Body = {
			{ "box", { 1.4, 0.3, 0.12 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.05, color = "shine" },
		},
		Abdomen = {
			{ "box", { 0.1, 2.3, 0.14 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.07, color = "line" },
			{ "box", { 0.28, 1.6, 0.12 }, on = "abdomen", face = "top", uv = { 0.5, 0.1 }, sink = 0.05, color = "shine", mirror = true },
			{ "box", { 1.6, 0.14, 0.14 }, on = "abdomen", face = "right", uv = { 0, 0.4 }, sink = 0.07, color = "shine", mirror = true },
		},
	},
}
