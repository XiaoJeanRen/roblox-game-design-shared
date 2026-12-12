-- Beaver (v1, 2026-11-27, Opus batch): Quadruped template. Chunky dark-brown body on short legs, lighter muzzle with
-- a black nose and two big orange front teeth, small eyes and small round ears, wide webbed dark hind feet, and a
-- wide flat dark paddle tail held level with a raised cross-hatch pattern.
local tl = 2.2
local tail = {
	{ "box", { 1.5, 2.0, 0.36 }, { 0, -0.15, 0 }, "scale", rel = "tail", name = "paddle" },
}
-- cross-hatch: thin lines a little prouder than the paddle on both faces
for _, x in { -0.44, 0, 0.44 } do
	table.insert(tail, { "box", { 0.07, 1.86, 0.46 }, { x, 0, 0 }, "hatch", rel = "paddle" })
end
for _, y in { -0.72, -0.36, 0, 0.36, 0.72 } do
	table.insert(tail, { "box", { 1.4, 0.07, 0.46 }, { 0, y, 0 }, "hatch", rel = "paddle" })
end

return {
	archetype = "Quadruped",
	name = "Beaver",
	scale = 0.9,
	palette = { base = "472A16", light = "8E6440", black = "120E0C", teeth = "F07E22", scale = "2C2628", hatch = "6E6466", hoof = "2C2628", white = "FFFFFF" },
	body = { len = 3.6, w = 2.3, h = 1.9 },
	leg = { len = 0.55, thick = 0.65, depth = 0.7, hoofH = 0.3, inset = 0.3 },
	neck = { len = 1.0, w = 1.5, d = 1.3, angle = 70, at = 0.1 },
	head = { w = 1.75, h = 1.4, len = 1.3, pitch = 5, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.15, h = 0.8, len = 0.6, v = -0.3, sink = 0.25, color = "light" } },
	tail = { len = tl, thick = 0.3, angle = 100, at = 0.25 },
	add = {
		Body = {
			{ "box", { 1.5, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "light" },
		},
		Head = {
			{ "box", { 0.46, 0.26, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "black", mat = "smooth" },
			-- two big orange front teeth hanging from the front of the muzzle
			{ "box", { 0.2, 0.14, 0.42 }, on = "muzzle", face = "bottom", uv = { 0.2, 0.9 }, sink = 0.05, color = "teeth", mat = "smooth", mirror = true },
			{ "box", { 0.28, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.45 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- small round ears
			{ "box", { 0.34, 0.3, 0.26 }, on = "skull", face = "top", uv = { 0.8, -0.5 }, sink = 0.08, color = "base", mirror = true },
		},
		LegB = {
			-- wide webbed hind feet
			{ "box", { 1.1, 0.22, 1.35 }, { 0, -0.04, -0.22 }, "scale", rel = "hoof" },
		},
		Tail = tail,
	},
}
