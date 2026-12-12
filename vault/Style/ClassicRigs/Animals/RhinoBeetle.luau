-- RhinoBeetle (v1, 2026-11-27): Insect template. Big glossy dark-brown beetle: long horn curving up from the head
-- (two tilted boxes), a shorter horn from the thorax top, domed wing cases with a centre seam, 3 leg pairs.
return {
	archetype = "Insect",
	name = "RhinoBeetle",
	scale = 1.4,
	palette = { base = "2A140A", shell = "4A2410", horn = "24120A", leg = "1E120C", seam = "140A06", black = "0E0A08",
		white = "F6F3EA", eyepatch = "B89A70" },
	body = { len = 1.3, w = 2.0, h = 0.9, float = 0.4 },
	head = { len = 0.6, w = 1.1, h = 0.5, up = 0.1 },
	abdomen = { len = 2.4, w = 2.3, h = 1.0 },
	leg = { pairs = 3, up = 0.4, rise = 25, splay = 25, thick = 0.24, fan = 40, hip = 0.3, color = "leg" },
	add = {
		Body = {
			-- short thorax horn, leaning forward
			{ "box", { 0.35, 0.35, 0.9 }, on = "body", face = "top", uv = { 0, 0.2 }, sink = 0.1, rot = { -25, 0, 0 }, color = "horn", mat = "smooth" },
		},
		Abdomen = {
			{ "box", { 2.1, 2.1, 0.2 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.08, color = "shell", mat = "smooth", name = "case" },
			{ "box", { 0.1, 2.0, 0.08 }, on = "case", face = "top", uv = { 0, 0 }, sink = 0.03, color = "seam" },
		},
		Head = {
			{ "box", { 0.22, 0.22, 0.14 }, on = "skull", face = "right", uv = { 0.2, 0.1 }, sink = 0.04, color = "eyepatch", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- long curved head horn: base forward-up, tip bent back
			{ "box", { 0.35, 0.35, 1.0 }, on = "skull", face = "front", uv = { 0, 0 }, sink = 0.1, rot = { 45, 0, 0 }, color = "horn", mat = "smooth", name = "horn1" },
			{ "box", { 0.26, 0.26, 0.8 }, on = "horn1", face = "front", uv = { 0, 0 }, sink = 0.12, rot = { 30, 0, 0 }, color = "horn", mat = "smooth" },
		},
	},
}
