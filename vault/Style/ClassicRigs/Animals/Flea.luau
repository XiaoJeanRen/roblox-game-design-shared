-- Flea (v1, 2026-11-27): Insect template. Tall, narrow (side-flattened) dark brown body taller than it is wide,
-- a small low head with a down-pointing beak, glossy smooth plate bands across the back, and very large folded
-- hind legs (a thick femur rising up and back to a high knee, a long shin back down to the ground) added on LegC.
local abd = {}
for i, z in { -0.5, 0, 0.5 } do
	table.insert(abd, { "box", { 1.28, 2.18, 0.26 }, { 0, 0.02, z }, "plate", rel = "abdomen", mat = "smooth" })
end

return {
	archetype = "Insect",
	name = "Flea",
	scale = 1.0,
	palette = { base = "3E2416", plate = "1E100A", head = "4A2C1A", leg = "6A3C20", foot = "2E1A10", black = "0E0C0C", white = "F6F3EA" },
	body = { len = 1.2, w = 1.0, h = 1.8, float = 0.8 },
	head = { len = 0.6, w = 0.7, h = 0.75, up = -0.2, color = "head" },
	abdomen = { len = 1.6, w = 1.2, h = 2.1, up = 0.05 },
	leg = { pairs = 3, up = 0.55, rise = 35, splay = 25, thick = 0.22, yaws = { 45, 0, -80 }, at = { 0.1, 0.55, 1.0 }, hip = 0.2, color = "leg" },
	add = {
		Body = {
			{ "box", { 1.08, 1.88, 0.26 }, { 0, 0.02, 0.25 }, "plate", rel = "body", mat = "smooth" },
		},
		Head = {
			{ "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "right", uv = { 0.4, 0.35 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- beak pointing down and forward
			{ "box", { 0.16, 0.16, 0.7 }, on = "skull", face = "bottom", uv = { 0, 0.6 }, sink = 0.2, rot = { 30, 0, 0 }, color = "plate", mat = "smooth" },
			-- short feelers
			{ "box", { 0.1, 0.1, 0.5 }, on = "skull", face = "top", uv = { 0.5, 0.3 }, sink = 0.15, rot = { -40, 0, -25 }, color = "leg", mirror = true },
		},
		Abdomen = abd,
		LegC = {
			-- big folded jumping leg: femur up and back, shin back down to the ground
			{ "box", { 0.5, 0.6, 2.0 }, { 0.75, 1.97, 1.25 }, "leg", rot = { -44, 0, 0 }, name = "femur" },
			{ "box", { 0.28, 0.3, 2.75 }, { 0.98, 1.35, 1.45 }, "leg", rot = { -70, 0, 0 }, name = "shin" },
			{ "box", { 0.34, 0.2, 0.7 }, { 0.98, 0.1, 0.85 }, "foot" },
		},
	},
}
