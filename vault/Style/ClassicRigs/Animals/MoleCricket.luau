-- MoleCricket (v1, 2026-11-27): Insect template. Velvety brown cylinder body: a big smooth dark armoured thorax
-- dome, a small head with short feelers (raw boxes), a long abdomen with short wings on its front half and two tail
-- prongs. The front pair (LegA) carries huge flat spade hands with dark teeth (raw boxes in add.LegA, model space,
-- written for +X: the bone is mirrored), so they swing with the walk.
local legA = {
	{ "box", { 0.9, 0.7, 0.2 }, { 0.95, 0.38, -1.16 }, "spade", name = "spade" },
	{ "box", { 0.5, 0.36, 0.3 }, { 0.82, 0.62, -0.98 }, "spade" },
}
for i, x in { 0.62, 0.95, 1.28 } do
	table.insert(legA, { "box", { 0.13, 0.14, 0.34 }, { x, 0.12 + (i % 2) * 0.04, -1.36 }, "tooth", mat = "smooth" })
end

local abd = {
	{ "box", { 0.5, 1.1, 0.12 }, on = "abdomen", face = "top", uv = { 0.45, 0.35 }, sink = 0.04, color = "wing", mirror = true },
	{ "box", { 0.1, 0.1, 0.9 }, on = "abdomen", face = "back", uv = { 0.5, 0.3 }, sink = 0.05, color = "prong", mirror = true },
	{ "box", { 1.28, 0.95, 0.12 }, { 0, 0, 0.25 }, "band", rel = "abdomen" },
}

return {
	archetype = "Insect",
	name = "MoleCricket",
	scale = 1.1,
	palette = { base = "6B4A2E", dome = "3A2616", spade = "8A6440", tooth = "1A120C", wing = "A88E68", prong = "8A6440",
		band = "573A22", leg = "5A3E26", black = "0E0C0C", white = "F2EEE6" },
	body = { len = 1.4, w = 1.3, h = 1.0, float = 0.4 },
	head = { len = 0.6, w = 0.9, h = 0.7, up = -0.1 },
	abdomen = { len = 2.2, w = 1.2, h = 0.86 },
	leg = { pairs = 3, up = 0.35, rise = 30, splay = 25, thick = 0.22, yaws = { 60, -20, -50 }, at = { 0.15, 0.6, 0.95 }, hip = 0.3, color = "leg" },
	add = {
		Body = {
			{ "box", { 1.45, 1.5, 0.3 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.15, color = "dome", mat = "smooth", name = "dome" },
			{ "box", { 1.1, 1.1, 0.2 }, on = "dome", face = "top", uv = { 0, 0 }, sink = 0.05, color = "dome", mat = "smooth" },
			{ "box", { 0.12, 1.2, 0.8 }, on = "body", face = "right", uv = { 0, 0.15 }, sink = 0.06, color = "dome", mat = "smooth", mirror = true },
		},
		Head = {
			{ "box", { 0.18, 0.18, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.35 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.08, 0.08, 0.8 }, { 0.36, 1.0, -1.47 }, "leg", rot = { 15, -25, 0 }, mirror = true },
		},
		Abdomen = abd,
		LegA = legA,
	},
}
