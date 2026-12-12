-- Axolotl (v1, 2026-11-27, Opus batch): Quadruped template. Pale pink axolotl: a wide flat head wider than the
-- body with a broad smile and small dot eyes, three feathery dark-pink gill stalks fanning out on each side of
-- the head, short sprawled legs set wide, and a tall thin fin running along the tail above and below.
local head, tail = {}, {}

-- small black dot eyes near the front top corners, tiny glint
table.insert(head, { "box", { 0.22, 0.22, 0.12 }, on = "skull", face = "front", uv = { 0.62, 0.45 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "front", uv = { -0.3, 0.35 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- wide smile across the front, turned up at the ends
table.insert(head, { "box", { 1.1, 0.07, 0.1 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.04, color = "mouth", mat = "smooth" })
table.insert(head, { "box", { 0.07, 0.16, 0.11 }, on = "skull", face = "front", uv = { 0.62, -0.18 }, sink = 0.04, color = "mouth", mat = "smooth", mirror = true })
-- pink cheeks
table.insert(head, { "box", { 0.3, 0.16, 0.08 }, on = "skull", face = "front", uv = { 0.72, 0.05 }, sink = 0.035, color = "cheek", mirror = true })

-- gill stalks: three flat feathery blades fanning out from the back of each head side, with a fringe tip
local gills = { { 0.55, 38 }, { 0.0, 8 }, { -0.55, -24 } }
for i, g in gills do
	local nm = "gill" .. i
	table.insert(head, { "box", { 0.3, 0.14, 0.95 }, on = "skull", face = "right", uv = { -0.62, g[1] }, sink = 0.1, rot = { 0, 0, -g[2] }, color = "gill", name = nm, mirror = true })
	table.insert(head, { "box", { 0.42, 0.24, 0.3 }, { 0, 0, 0.38 }, "gill", rel = nm, mirror = true })
end

-- tall thin fin along the tail (local Z of a level tail = up), plus a low ridge on the back
table.insert(tail, { "box", { 0.12, 1.55, 1.05 }, { 0, -0.15, 0 }, "fin", rel = "tail" })

return {
	archetype = "Quadruped",
	name = "Axolotl",
	scale = 0.85,
	palette = { base = "EDA0B4", fin = "F6CCD7", gill = "C23A68", cheek = "E8899F", mouth = "8A2C48", black = "120A0D", white = "FFFFFF", hoof = "E39BAE" },
	body = { len = 3.2, w = 1.4, h = 0.85 },
	leg = { len = 0.4, thick = 0.38, depth = 0.42, hoofH = 0.2, out = 0.5, inset = 0.35 },
	neck = { len = 0.7, w = 1.1, d = 0.65, angle = 92, at = 0.0 },
	head = { w = 1.95, h = 0.75, len = 1.2, pitch = 0, up = 0.15, fwd = 0.3 },
	tail = { len = 1.9, thick = 0.4, angle = 95, at = 0.1 },
	add = {
		Body = {
			{ "box", { 0.12, 1.8, 0.32 }, on = "body", face = "top", uv = { 0, -0.35 }, sink = 0.05, color = "fin" },
		},
		Head = head,
		Tail = tail,
	},
}
