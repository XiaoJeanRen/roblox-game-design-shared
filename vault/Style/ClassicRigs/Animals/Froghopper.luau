-- Froghopper (v1, 2026-11-27): Insect template. Small wedge-shaped brown bug: a wide blunt frog-like head with
-- smooth pale eyes on its corners, brown tent wings with two cream bands folded over the back past the tail, and
-- short sturdy legs.
local wing = {}
table.insert(wing, { "box", { 1.1, 0.12, 2.9 }, { 0.48, 1.3, 1.0 }, "wing", rot = { 10, 0, -42 }, mat = "smooth", name = "wing", mirror = true })
table.insert(wing, { "box", { 0.7, 0.35, 0.16 }, on = "wing", face = "top", uv = { 0, -0.25 }, sink = 0.06, color = "band", mirror = true })
table.insert(wing, { "box", { 0.6, 0.3, 0.16 }, on = "wing", face = "top", uv = { 0, 0.3 }, sink = 0.07, color = "band", mirror = true })

return {
	archetype = "Insect",
	name = "Froghopper",
	scale = 1.0,
	palette = { base = "4A3018", head = "3E2812", wing = "5E3C1C", band = "C8B48A", eye = "D8CFA0",
		leg = "2E2010", face = "6A4A28", black = "0E0C0C" },
	body = { len = 1.2, w = 1.6, h = 0.8, float = 0.4 },
	head = { len = 0.6, w = 1.9, h = 0.65, up = -0.05, color = "head" },
	abdomen = { len = 1.5, w = 1.3, h = 0.7, up = -0.05, color = "base" },
	leg = { pairs = 3, up = 0.4, rise = 10, splay = 45, thick = 0.26, fan = 35, hip = 0.3, color = "leg" },
	add = {
		Body = wing,
		Head = {
			{ "box", { 0.45, 0.45, 0.3 }, on = "skull", face = "right", uv = { 0.25, 0.2 }, sink = 0.08, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.18, 0.18, 0.11 }, on = "eye", face = "right", uv = { 0.2, 0.1 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.9, 0.35, 0.16 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.06, color = "face" },
		},
	},
}
