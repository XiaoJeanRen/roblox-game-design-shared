-- GiraffeWeevil (v1, 2026-11-27): Insect template. Bright red domed wing-case abdomen with a black seam, a small
-- black thorax, black legs, and a black extremely long thin neck (raw boxes in add.Head: the template skull is only
-- the neck base) rising up and forward to a tiny head with pale eye spots and elbowed feelers with club tips.
local head = {
	-- neck: long riser, then a short forward bend
	{ "box", { 0.22, 0.22, 2.4 }, { 0, 2.15, -1.1 }, "black", rot = { 64.5, 0, 0 }, name = "neck" },
	{ "box", { 0.2, 0.2, 0.85 }, { 0, 3.35, -1.95 }, "black", rot = { 23, 0, 0 } },
	-- tiny head
	{ "box", { 0.36, 0.3, 0.42 }, { 0, 3.45, -2.42 }, "black", rot = { 10, 0, 0 }, name = "tip" },
	{ "box", { 0.2, 0.16, 0.24 }, { 0, 3.36, -2.66 }, "black", rot = { -20, 0, 0 }, mat = "smooth" },
	{ "box", { 0.08, 0.12, 0.12 }, { 0.17, 3.5, -2.42 }, "eye", mat = "smooth", mirror = true },
	-- elbowed feelers
	{ "box", { 0.06, 0.06, 0.44 }, { 0.23, 3.56, -2.72 }, "black", rot = { 17, -25, 0 }, mirror = true },
	{ "box", { 0.06, 0.06, 0.44 }, { 0.39, 3.77, -3.0 }, "black", rot = { 50, -40, 0 }, mirror = true },
	{ "box", { 0.11, 0.11, 0.17 }, { 0.48, 3.93, -3.1 }, "black", rot = { 50, -40, 0 }, mirror = true },
}

return {
	archetype = "Insect",
	name = "GiraffeWeevil",
	scale = 1.0,
	palette = { red = "C81E1E", black = "141010", seam = "2A0E0E", eye = "C8B890" },
	body = { len = 0.8, w = 1.0, h = 0.7, float = 0.6, color = "black" },
	head = { len = 0.4, w = 0.5, h = 0.4, up = 0.1, color = "black" },
	abdomen = { len = 2.0, w = 1.6, h = 1.2, up = 0.2, color = "red" },
	leg = { pairs = 3, up = 0.7, rise = 35, splay = 22, thick = 0.18, yaws = { 45, -5, -40 }, at = { 0.15, 0.75, 1.4 }, hip = 0.35, color = "black" },
	add = {
		Head = head,
		Abdomen = {
			{ "box", { 1.3, 1.7, 0.25 }, on = "abdomen", face = "top", uv = { 0, -0.02 }, sink = 0.05, color = "red", name = "dome" },
			{ "box", { 0.1, 1.5, 0.14 }, on = "dome", face = "top", uv = { 0, 0 }, sink = 0.06, color = "seam" },
			{ "box", { 1.2, 0.8, 0.2 }, on = "abdomen", face = "back", uv = { 0, 0 }, sink = 0.05, color = "red" },
		},
	},
}
