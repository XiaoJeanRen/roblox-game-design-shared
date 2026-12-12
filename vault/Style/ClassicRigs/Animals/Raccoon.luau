-- Raccoon (v1, 2026-11-27, Opus batch): Quadruped template. Warm grey body with a lighter belly, black socks,
-- grey head with a white face panel crossed by a black eye mask, white muzzle with a black nose, small rounded
-- ears with white rims, and a thick bushy tail ringed in black.
local tail = {}
for _, y in { -0.75, -0.15, 0.45 } do
	table.insert(tail, { "box", { 0.92, 0.3, 0.92 }, { 0, y, 0 }, "black", rel = "tail" })
end
-- black tip
table.insert(tail, { "box", { 0.7, 0.4, 0.7 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "black" })

return {
	archetype = "Quadruped",
	name = "Raccoon",
	scale = 0.9,
	palette = { base = "564C44", light = "948A80", white = "F2EEE6", black = "1A1817", mask = "262322", pink = "D88A8A", hoof = "1A1817" },
	body = { len = 3.3, w = 1.9, h = 1.7 },
	leg = { len = 0.95, thick = 0.62, depth = 0.68, hoofH = 0.3, sock = { h = 0.55, color = "black" } },
	neck = { len = 1.1, w = 1.3, d = 1.3, angle = 80, at = 0.15 },
	head = { w = 1.95, h = 1.5, len = 1.3, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 0.8, h = 0.55, len = 0.7, v = -0.45, sink = 0.25, color = "white" } },
	tail = { len = 2.3, thick = 0.82, angle = 118, at = 0.3 },
	add = {
		Body = {
			{ "box", { 1.2, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "light" },
		},
		Head = {
			-- white face panel, black mask band across it, eyes on the mask
			{ "box", { 1.7, 1.2, 0.12 }, on = "skull", face = "front", uv = { 0, 0.1 }, sink = 0.06, color = "white", name = "face" },
			{ "box", { 1.5, 0.42, 0.12 }, on = "face", face = "front", uv = { 0, -0.05 }, sink = 0.04, color = "mask", name = "maskband" },
			{ "box", { 0.28, 0.3, 0.1 }, on = "maskband", face = "front", uv = { 0.5, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- grey stripe down the middle of the forehead
			{ "box", { 0.3, 0.38, 0.1 }, on = "face", face = "front", uv = { 0, 0.68 }, sink = 0.04, color = "base" },
			{ "box", { 0.36, 0.26, 0.2 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
			-- small rounded ears with white rims
			{ "box", { 0.52, 0.38, 0.42 }, on = "skull", face = "top", uv = { 0.62, -0.25 }, sink = 0.08, color = "base", name = "ear", mirror = true },
			{ "box", { 0.34, 0.24, 0.12 }, on = "ear", face = "front", uv = { 0, -0.15 }, sink = 0.06, color = "white", mirror = true },
		},
		Tail = tail,
	},
}
