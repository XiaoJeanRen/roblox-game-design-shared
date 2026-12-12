-- Cicada (v1, 2026-11-27): Insect template. Stout dark green-black body, a wide blunt head with big smooth red
-- eyes far apart on its corners, a green marking on the thorax, and long pale smooth wings with dark veins folded
-- like a tent over the back, reaching well past the tail. Short legs.
local wing = {}
table.insert(wing, { "box", { 1.3, 0.12, 3.5 }, { 0.56, 1.52, 1.3 }, "wing", rot = { 0, 0, -30 }, mat = "smooth", name = "wing", mirror = true })
-- veins on the wing top: two long ones and a cross vein near the end
table.insert(wing, { "box", { 0.1, 3.3, 0.14 }, on = "wing", face = "top", uv = { 0.84, 0 }, sink = 0.05, color = "vein", mat = "smooth", mirror = true })
table.insert(wing, { "box", { 0.07, 2.6, 0.12 }, on = "wing", face = "top", uv = { 0.1, 0.15 }, sink = 0.06, color = "vein", mat = "smooth", mirror = true })
table.insert(wing, { "box", { 0.07, 1.6, 0.12 }, on = "wing", face = "top", uv = { -0.5, 0.3 }, sink = 0.06, color = "vein", mat = "smooth", mirror = true })
table.insert(wing, { "box", { 0.55, 0.07, 0.12 }, on = "wing", face = "top", uv = { 0.45, 0.62 }, sink = 0.07, color = "vein", mat = "smooth", mirror = true })
table.insert(wing, { "box", { 0.55, 0.07, 0.12 }, on = "wing", face = "top", uv = { -0.2, -0.45 }, sink = 0.07, color = "vein", mat = "smooth", mirror = true })
-- green marking on the thorax top
table.insert(wing, { "box", { 1.0, 0.5, 0.14 }, on = "body", face = "top", uv = { 0, -0.45 }, sink = 0.07, color = "green" })

return {
	archetype = "Insect",
	name = "Cicada",
	scale = 1.0,
	palette = { base = "1E2618", head = "161C12", green = "4E7A2E", eye = "C8201A", wing = "A6C4BC", vein = "2A2A20",
		leg = "3A3220", face = "5A5A2A", white = "F6F3EA" },
	body = { len = 1.4, w = 1.8, h = 0.9, float = 0.45 },
	head = { len = 0.7, w = 2.2, h = 0.75, up = -0.05, color = "head" },
	abdomen = { len = 2.0, w = 1.7, h = 0.85, up = 0, color = "base" },
	leg = { pairs = 3, up = 0.45, rise = 10, splay = 45, thick = 0.22, fan = 35, hip = 0.3, color = "leg" },
	add = {
		Body = wing,
		Head = {
			{ "box", { 0.55, 0.55, 0.4 }, on = "skull", face = "right", uv = { 0.25, 0.25 }, sink = 0.08, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.6, 0.45, 0.16 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.06, color = "face" },
			{ "box", { 0.07, 0.07, 0.4 }, { 0.5, 1.15, -1.25 }, "leg", rot = { -30, 150, 0 }, mirror = true },
		},
	},
}
