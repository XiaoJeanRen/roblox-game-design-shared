-- Chamois (v1, 2026-11-27, Opus batch): Quadruped template. Small mountain goat-antelope: brown body with a dark
-- back stripe and dark legs, a white face with a dark stripe running down through each eye, and short thin black
-- horns that rise straight up and hook sharply backward at the tip.
local head = {
	-- white face panel on the skull front, dark stripes through the eyes on it
	{ "box", { 1.0, 0.9, 0.12 }, on = "skull", face = "front", uv = { 0, 0.05 }, sink = 0.05, color = "white", name = "face" },
	{ "box", { 0.18, 0.9, 0.1 }, on = "face", face = "front", uv = { 0.55, 0 }, sink = 0.04, color = "dark", name = "stripe", mirror = true },
	{ "box", { 0.24, 0.26, 0.1 }, on = "stripe", face = "front", uv = { 0, 0.2 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "glint", mat = "smooth", mirror = true },
	-- dark stripe continues down the muzzle sides
	{ "box", { 0.5, 0.2, 0.12 }, on = "muzzle", face = "right", uv = { 0.1, 0.3 }, sink = 0.06, color = "dark", mirror = true },
	{ "box", { 0.36, 0.22, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
	-- pointed ears out to the sides
	{ "box", { 0.5, 0.22, 0.32 }, on = "skull", face = "right", uv = { -0.45, 0.4 }, sink = 0.08, rot = { 0, 0, -20 }, color = "base", mirror = true },
}

-- horns: two upright segments, then the tip hooked back (rel chain, local +Z = back)
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	table.insert(head, { "box", { 0.15, 0.42, 0.15 }, { 0.26 * side, 0.68, -0.1 }, "horn", mat = "smooth", rel = "skull", rot = { 0, 0, -4 * side }, name = "horn" .. tag .. "1" })
	table.insert(head, { "box", { 0.13, 0.36, 0.13 }, { 0, 0.36, 0 }, "horn", mat = "smooth", rel = "horn" .. tag .. "1", rot = { 25, 0, 0 }, name = "horn" .. tag .. "2" })
	table.insert(head, { "box", { 0.11, 0.34, 0.11 }, { 0, 0.26, 0.1 }, "horn", mat = "smooth", rel = "horn" .. tag .. "2", rot = { 130, 0, 0 } })
end

local legDark = {
	{ "box", { 0.5, 1.0, 0.12 }, on = "leg", face = "front", uv = { 0, -0.25 }, sink = 0.06, color = "dark" },
}

return {
	archetype = "Quadruped",
	name = "Chamois",
	scale = 0.75,
	palette = { base = "6E4A2C", dark = "241810", pale = "C8B494", white = "F2EEE6", black = "100C0A", glint = "FFFFFF", horn = "141010", hoof = "1A1410" },
	body = { len = 3.0, w = 1.5, h = 1.5, chest = true },
	leg = { len = 1.9, thick = 0.45, depth = 0.52, out = 0.05, hoofH = 0.3 },
	neck = { len = 1.3, w = 0.95, d = 1.0, angle = 25, at = 0.3 },
	head = { w = 1.15, h = 1.05, len = 1.1, pitch = 15, up = 0.2, fwd = 0.3, muzzle = { w = 0.75, h = 0.62, len = 0.6, v = -0.3, sink = 0.3 } },
	tail = { len = 0.4, thick = 0.26, angle = 140, at = 0.3, color = "dark" },
	add = {
		Body = {
			{ "box", { 0.4, 2.6, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
			{ "box", { 0.9, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
		},
		Head = head,
		LegF = legDark,
		LegB = legDark,
	},
}
