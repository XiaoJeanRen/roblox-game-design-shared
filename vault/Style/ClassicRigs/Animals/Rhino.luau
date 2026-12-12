-- Rhino (v1, 2026-11-27, Opus batch): Quadruped template. Heavy grey tank: long deep body with skin-fold lines and
-- a raised shoulder block, short thick legs with pale toe nails, big low nose-down head on a very short neck, wide
-- square muzzle with two smooth ivory nose horns (big front, small rear), small ears, thin tail with a dark tuft.
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.26, 0.22, 0.14 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.05, color = "horn", mat = "smooth" })
end

local folds = {}
for _, u in { 0.38, -0.42 } do
	table.insert(folds, { "box", { 0.16, 2.0, 0.12 }, on = "body", face = "right", uv = { u, 0.05 }, sink = 0.06, color = "dark", mirror = true })
end
table.insert(folds, { "box", { 2.6, 1.4, 0.5 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.1, color = "base" })

return {
	archetype = "Quadruped",
	name = "Rhino",
	scale = 1.05,
	palette = { base = "514B46", dark = "302C29", horn = "B8A887", black = "120F0D", white = "FFFFFF", hoof = "4A4540" },
	body = { len = 5.2, w = 3.0, h = 2.6 },
	leg = { len = 1.3, thick = 1.2, depth = 1.3, hoofH = 0.4 },
	neck = { len = 1.2, w = 2.5, d = 2.2, angle = 75, at = 0.0 },
	head = { w = 2.3, h = 1.9, len = 2.4, pitch = 18, up = 0.1, fwd = 0.35, muzzle = { w = 2.0, h = 1.4, len = 1.0, v = -0.2, sink = 0.3 } },
	tail = { len = 1.2, thick = 0.3, angle = 20, at = 0.3, tuft = { thick = 0.45, len = 0.45, color = "dark" } },
	add = {
		Body = folds,
		Head = {
			-- big front horn (two stacked smooth blocks) on the muzzle top, small rear horn on the skull top
			{ "box", { 0.75, 0.95, 1.3 }, on = "muzzle", face = "top", uv = { 0, 0.1 }, sink = 0.1, color = "horn", mat = "smooth", name = "horn1" },
			{ "box", { 0.45, 0.5, 0.9 }, on = "horn1", face = "top", uv = { 0, -0.3 }, sink = 0.1, color = "horn", mat = "smooth" },
			{ "box", { 0.55, 0.55, 0.65 }, on = "skull", face = "top", uv = { 0, 0.25 }, sink = 0.1, color = "horn", mat = "smooth" },
			-- nostrils and mouth line
			{ "box", { 0.2, 0.22, 0.1 }, on = "muzzle", face = "front", uv = { 0.55, 0.2 }, color = "black", mat = "smooth", mirror = true },
			{ "box", { 1.4, 0.1, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.55 }, color = "dark", mat = "smooth" },
			-- small eyes on the sides of the head
			{ "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { -0.35, 0.15 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- small upright ears at the back of the skull
			{ "box", { 0.45, 0.3, 0.7 }, on = "skull", face = "top", uv = { 0.7, -0.75 }, sink = 0.1, color = "base", mirror = true },
		},
		LegF = nails,
		LegB = nails,
	},
}
