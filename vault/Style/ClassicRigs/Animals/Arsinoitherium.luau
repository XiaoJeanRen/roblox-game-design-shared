-- Arsinoitherium (v1, 2026-11-27, Opus batch): Quadruped template, no knees. Rhino-sized embrithopod: deep body
-- on tall thick pillar legs, head carried forward on a short neck, two huge dark cone horns side by side on the snout
-- leaning up and forward (stacked tapering smooth blocks), two tiny knob horns behind them, brown-grey skin.
local horns = {}
for i, u in { -0.42, 0.42 } do
	local n = "hornA" .. i
	table.insert(horns, { "box", { 0.72, 0.72, 1.0 }, on = "skull", face = "top", uv = { u, 0.55 }, sink = 0.15, rot = { 55, 0, 0 }, color = "horn", mat = "smooth", name = n })
	table.insert(horns, { "box", { 0.44, 0.44, 0.8 }, on = n, face = "top", uv = { 0, 0 }, sink = 0.15, color = "horn", mat = "smooth", name = n .. "b" })
	table.insert(horns, { "box", { 0.26, 0.26, 0.55 }, on = n .. "b", face = "top", uv = { 0, 0 }, sink = 0.12, color = "horn", mat = "smooth" })
	-- tiny knob horn behind
	table.insert(horns, { "box", { 0.3, 0.3, 0.3 }, on = "skull", face = "top", uv = { u * 0.9, -0.45 }, sink = 0.08, color = "horn", mat = "smooth" })
end
-- nostrils, mouth line, eyes on the skull sides, small ears
for _, p in {
	{ "box", { 0.2, 0.2, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.25 }, color = "black", mat = "smooth", mirror = true },
	{ "box", { 1.0, 0.1, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.5 }, color = "dark", mat = "smooth" },
	{ "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.1, 0.1 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
	{ "box", { 0.4, 0.25, 0.5 }, on = "skull", face = "top", uv = { 0.8, -0.8 }, sink = 0.1, color = "base", mirror = true },
} do table.insert(horns, p) end

local nails = {}
for _, u in { -0.5, 0.5 } do
	table.insert(nails, { "box", { 0.3, 0.2, 0.14 }, on = "hoof", face = "front", uv = { u, -0.2 }, sink = 0.05, color = "nail", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Arsinoitherium",
	scale = 1.0,
	palette = { base = "5E5044", dark = "3A3029", horn = "2C2420", nail = "B0A288", black = "120E0A", white = "FFFFFF", hoof = "443A32" },
	body = { len = 4.8, w = 2.7, h = 2.3 },
	leg = { len = 1.7, thick = 1.15, depth = 1.2, hoofH = 0.4 },
	neck = { len = 1.2, w = 1.9, d = 1.8, angle = 72, at = 0.15 },
	head = { w = 2.2, h = 1.8, len = 2.1, pitch = 12, up = 0.15, fwd = 0.3, muzzle = { w = 1.5, h = 1.0, len = 0.7, v = -0.3, sink = 0.3 } },
	tail = { len = 0.9, thick = 0.3, angle = 20, at = 0.3 },
	add = {
		Body = {
			{ "box", { 2.3, 1.0, 1.2 }, on = "body", face = "top", uv = { 0, 0.45 }, sink = 0.1, color = "base" },
		},
		Head = horns,
		LegF = nails,
		LegB = nails,
	},
}
