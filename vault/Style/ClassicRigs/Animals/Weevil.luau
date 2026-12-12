-- Weevil (v1, 2026-11-27): Insect template. Small grey-brown beetle: a very long snout curving down in two pieces
-- from a small head, elbowed feelers starting halfway along the snout (scape out, then up and forward, club tip),
-- a tall rounded wing shell with raised ridges and pale speckles, short legs.
local abd = {
	{ "box", { 1.2, 1.5, 0.3 }, on = "abdomen", face = "top", uv = { 0, -0.05 }, sink = 0.05, color = "shell", name = "dome" },
	{ "box", { 1.1, 0.7, 0.55 }, on = "abdomen", face = "back", uv = { 0, -0.1 }, sink = 0.2, color = "shell", name = "rump" },
	{ "box", { 0.1, 1.4, 0.14 }, on = "dome", face = "top", uv = { 0, 0 }, sink = 0.06, color = "ridge" },
}
for _, u in { 0.45, 0.85 } do
	table.insert(abd, { "box", { 0.1, 1.24, 0.15 }, on = "dome", face = "top", uv = { u, 0.02 }, sink = 0.05, color = "ridge", mirror = true })
end
table.insert(abd, { "box", { 1.4, 0.1, 0.14 }, on = "abdomen", face = "right", uv = { 0, 0.5 }, sink = 0.07, color = "ridge", mirror = true })
-- pale speckles
table.insert(abd, { "box", { 0.22, 0.22, 0.12 }, on = "abdomen", face = "right", uv = { 0.4, -0.2 }, sink = 0.04, color = "speck", mirror = true })
table.insert(abd, { "box", { 0.2, 0.2, 0.12 }, on = "abdomen", face = "right", uv = { -0.45, 0.1 }, sink = 0.04, color = "speck", mirror = true })
table.insert(abd, { "box", { 0.2, 0.2, 0.12 }, on = "dome", face = "top", uv = { 0.65, 0.55 }, sink = 0.04, color = "speck", mirror = true })

return {
	archetype = "Insect",
	name = "Weevil",
	scale = 0.9,
	palette = { base = "5E4E3E", shell = "7A6650", ridge = "4A3C30", speck = "C2B494", snout = "3E3228", leg = "3A2E24",
		black = "121010", white = "F6F3EA" },
	body = { len = 0.9, w = 1.2, h = 0.8, float = 0.4 },
	head = { len = 0.6, w = 0.9, h = 0.65, up = 0.05, color = "snout" },
	abdomen = { len = 1.8, w = 1.5, h = 1.1, up = 0.15, color = "base" },
	leg = { pairs = 3, up = 0.3, rise = 15, splay = 25, thick = 0.24, fan = 35, hip = 0.3, color = "leg" },
	add = {
		Head = {
			{ "box", { 0.2, 0.22, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.25 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- long snout curving down
			{ "box", { 0.3, 0.3, 1.05 }, { 0, 0.8, -1.29 }, "snout", rot = { 11.3, 180, 0 }, mat = "smooth" },
			{ "box", { 0.26, 0.26, 0.9 }, { 0, 0.45, -2.1 }, "snout", rot = { 36.9, 180, 0 }, mat = "smooth" },
			{ "box", { 0.34, 0.3, 0.22 }, { 0, 0.22, -2.42 }, "black", rot = { 36.9, 180, 0 }, mat = "smooth" },
			-- elbowed feelers from halfway along the snout
			{ "box", { 0.08, 0.08, 0.55 }, { 0.32, 0.92, -1.41 }, "leg", rot = { -23.6, 119.4, 0 }, mirror = true },
			{ "box", { 0.07, 0.07, 0.62 }, { 0.58, 1.155, -1.78 }, "leg", rot = { -26.7, 167.1, 0 }, mirror = true },
			{ "box", { 0.15, 0.15, 0.22 }, { 0.66, 1.33, -2.12 }, "snout", rot = { -26.7, 167.1, 0 }, mirror = true },
		},
		Abdomen = abd,
	},
}
