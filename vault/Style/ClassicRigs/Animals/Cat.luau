-- Cat (v1, 2026-11-27, Opus batch): Quadruped template. Small grey tabby: dark back stripes, white muzzle / chest /
-- paws, pointed triangle ears with pink insides, green eyes with slit pupils, pink nose, whiskers, long raised tail.
local stripes = {}
for _, v in { -0.45, -0.05, 0.35 } do
	table.insert(stripes, { "box", { 1.5, 0.32, 0.14 }, on = "body", face = "top", uv = { 0, v }, sink = 0.07, color = "dark" })
end
table.insert(stripes, { "box", { 1.2, 2.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "white" })
table.insert(stripes, { "box", { 1.1, 1.0, 0.14 }, on = "body", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "white" })

return {
	archetype = "Quadruped",
	name = "Cat",
	scale = 0.75,
	palette = { base = "625D5C", dark = "2C2928", white = "EDEDED", pink = "F28CB0", green = "7BD13F", black = "111111", hoof = "EDEDED" },
	body = { len = 3.6, w = 1.9, h = 1.8 },
	leg = { len = 1.5, thick = 0.7, depth = 0.75, hoofH = 0.35 },
	neck = { len = 1.1, w = 1.3, d = 1.3, angle = 30, at = 0.3 },
	head = { w = 2.2, h = 1.8, len = 1.6, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 1.1, h = 0.7, len = 0.5, v = -0.45, sink = 0.3, color = "white" } },
	tail = { len = 2.8, thick = 0.48, angle = 150, at = 0.55, tuft = { thick = 0.56, len = 0.8, color = "dark" } },
	add = {
		Body = stripes,
		Head = {
			-- ears: square plates turned 45 deg about z, half sunk, read as triangles from the front
			{ "box", { 0.8, 0.22, 0.8 }, on = "skull", face = "top", uv = { 0.6, -0.25 }, sink = 0.4, rot = { 0, 0, 45 }, color = "base", mirror = true },
			{ "box", { 0.46, 0.06, 0.46 }, on = "skull", face = "top", uv = { 0.6, -0.08 }, sink = 0.23, rot = { 0, 0, 45 }, color = "pink", mat = "smooth", mirror = true },
			{ "box", { 1.0, 0.25, 0.14 }, on = "skull", face = "top", uv = { 0, 0.3 }, sink = 0.07, color = "dark" },
			{ "box", { 0.5, 0.55, 0.1 }, on = "skull", face = "front", uv = { 0.48, 0.3 }, color = "green", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.42, 0.06 }, on = "eye", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.08, 0.1, 0.1 }, on = "pupil", face = "front", uv = { 0, 0.55 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.34, 0.22, 0.1 }, on = "muzzle", face = "front", uv = { 0, 0.55 }, color = "pink", mat = "smooth" },
			{ "box", { 0.07, 0.07, 0.65 }, on = "muzzle", face = "right", uv = { 0, 0.35 }, sink = 0.05, color = "dark", mat = "smooth", mirror = true },
			{ "box", { 0.07, 0.07, 0.65 }, on = "muzzle", face = "right", uv = { 0, -0.25 }, sink = 0.05, rot = { 0, 0, -12 }, color = "dark", mat = "smooth", mirror = true },
		},
	},
}
