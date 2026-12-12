-- Earwig (v1, 2026-11-27): Insect template. Long flat red-brown body: dark head with long two-piece feelers, a
-- small thorax shield, short tan wing covers on the front of a long segmented abdomen, pale legs, and a big pair
-- of curved pincer forceps at the tail end (three-box chains on the Abdomen bone, tips bending inward).
local abd = {
	-- short wing covers over the front of the abdomen
	{ "box", { 1.05, 0.95, 0.16 }, on = "abdomen", face = "top", uv = { 0, 0.68 }, sink = 0.06, color = "wing", name = "covers" },
	{ "box", { 0.08, 0.9, 0.12 }, on = "covers", face = "top", uv = { 0, 0 }, sink = 0.05, color = "dark" },
}
-- segment bands across the rest of the abdomen
for i = 0, 3 do
	table.insert(abd, { "box", { 1.25, 0.6, 0.14 }, { 0, 0, 0.1 + i * 0.42 }, "dark", rel = "abdomen" })
end
-- forceps: out-back, then curving in
table.insert(abd, { "box", { 0.32, 0.3, 0.95 }, { 0.41, 0.56, 3.64 }, "forceps", rot = { 0, 14, 0 }, mat = "smooth", mirror = true })
table.insert(abd, { "box", { 0.27, 0.26, 0.85 }, { 0.44, 0.56, 4.42 }, "forceps", rot = { 0, -11.3, 0 }, mat = "smooth", mirror = true })
table.insert(abd, { "box", { 0.22, 0.2, 0.5 }, { 0.27, 0.56, 4.97 }, "forceps", rot = { 0, -30, 0 }, mat = "smooth", mirror = true })

return {
	archetype = "Insect",
	name = "Earwig",
	scale = 0.8,
	palette = { base = "5A2414", head = "3E1A0E", abd = "7A2E18", dark = "3A160C", wing = "B0784A", leg = "C09050",
		forceps = "2E140A", black = "100C0A", white = "F6F3EA" },
	body = { len = 0.9, w = 1.0, h = 0.45, float = 0.35 },
	head = { len = 0.7, w = 0.9, h = 0.4, up = 0, color = "head" },
	abdomen = { len = 3.2, w = 1.15, h = 0.5, up = 0, color = "abd" },
	leg = { pairs = 3, up = 0.45, rise = 20, splay = 40, thick = 0.18, fan = 40, hip = 0.3, color = "leg" },
	add = {
		Body = {
			{ "box", { 0.85, 0.7, 0.12 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.05, color = "wing" },
		},
		Head = {
			{ "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "right", uv = { 0.45, 0.2 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- long feelers: out-forward-up, then further forward
			{ "box", { 0.08, 0.08, 1.25 }, { 0.46, 0.87, -1.44 }, "leg", rot = { -14.5, 158.7, 0 }, mirror = true },
			{ "box", { 0.06, 0.06, 1.35 }, { 0.94, 1.01, -2.52 }, "leg", rot = { 0, 153.2, 0 }, mirror = true },
		},
		Abdomen = abd,
	},
}
