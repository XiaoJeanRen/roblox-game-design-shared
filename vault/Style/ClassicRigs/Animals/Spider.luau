-- Spider (v1, 2026-11-27): Insect template with four pairs of long legs. Small front body with a row of eyes and
-- two fangs, big round abdomen with yellow bands, legs banded dark and orange. Second Insect example.
local head = {
	{ "box", { 0.2, 0.2, 0.4 }, on = "skull", face = "bottom", uv = { 0.4, 0.75 }, sink = 0.1, color = "fang", mat = "smooth", mirror = true },
}
for i = 0, 1 do -- two big and two small eyes a side
	local s = (i == 0) and 0.34 or 0.2
	table.insert(head, { "box", { s, s, 0.1 }, on = "skull", face = "front", uv = { 0.28 + i * 0.5, 0.3 + i * 0.25 }, color = "red", mat = "neon", mirror = true })
end
return {
	archetype = "Insect",
	name = "Spider",
	scale = 0.85,
	palette = { base = "2B2430", dark = "17131B", yellow = "F2C72B", orange = "D9641E", red = "FF3B30", fang = "EDE6D6" },
	body = { len = 1.7, w = 1.7, h = 1.1, float = 1.5 },
	head = { len = 0.9, w = 1.3, h = 0.9, up = -0.05 },
	abdomen = { len = 2.6, w = 2.4, h = 2.0, up = 0.3, color = "dark" },
	leg = { pairs = 4, up = 1.9, rise = 50, splay = 18, thick = 0.3, fan = 55, hip = 0.5, lowerColor = "orange" },
	add = {
		Head = head,
		Abdomen = {
			{ "box", { 1.2, 0.5, 0.14 }, on = "abdomen", face = "top", uv = { 0, 0.45 }, sink = 0.07, color = "yellow" },
			{ "box", { 0.5, 1.0, 0.14 }, on = "abdomen", face = "top", uv = { 0, -0.1 }, sink = 0.07, color = "yellow" },
			{ "box", { 1.2, 0.4, 0.14 }, on = "abdomen", face = "top", uv = { 0, -0.6 }, sink = 0.07, color = "yellow" },
			{ "box", { 0.5, 0.5, 0.3 }, on = "abdomen", face = "back", uv = { 0, -0.5 }, sink = 0.1, color = "base" },
		},
	},
}
