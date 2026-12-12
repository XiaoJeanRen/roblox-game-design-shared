-- Tarantula (v1, 2026-11-27): Insect template, four pairs of thick short hairy legs with orange knee bands and pale
-- foot rings, chunky front body with a brown carapace plate, big fangs, a tiny eye turret, and a big rounded
-- abdomen (wrap box + top cap) covered in sparse pale bristle sticks. Heavier and furrier than the Spider.
local abd = {
	{ "box", { 2.56, 1.4, 1.9 }, { 0, -0.05, 0 }, "abd", rel = "abdomen" },
	{ "box", { 1.8, 0.3, 1.8 }, { 0, 1.0, 0 }, "abd", rel = "abdomen", name = "cap" },
	{ "box", { 1.0, 0.7, 0.14 }, on = "cap", face = "top", uv = { 0, 0.1 }, sink = 0.07, color = "hair" },
}
-- bristles: thin sticks standing out of the faces, spread out in staggered rows
for r = 0, 2 do
	for c = 0, 2 do
		local u = -0.6 + c * 0.6 + ((r % 2 == 1) and 0.3 or 0)
		if u < 0.85 then
			table.insert(abd, { "box", { 0.14, 0.14, 0.5 }, on = "cap", face = "top", uv = { u, -0.6 + r * 0.6 }, sink = 0.12, color = "hair", rot = { 25 - r * 25, 0, 0 } })
		end
	end
end
for r = 0, 1 do
	for c = 0, 2 do
		table.insert(abd, { "box", { 0.14, 0.14, 0.5 }, on = "abdomen", face = "right", uv = { -0.55 + c * 0.55 + r * 0.25, -0.3 + r * 0.55 }, sink = 0.12, color = "hair", mirror = true })
	end
end
for c = 0, 1 do
	table.insert(abd, { "box", { 0.14, 0.14, 0.5 }, on = "abdomen", face = "back", uv = { -0.4 + c * 0.8, 0.1 }, sink = 0.12, color = "hair" })
end

local function legAdd() return {
	{ "box", { 0.35, 0.65, 0.65 }, { 0.45, 0, 0 }, "orange", rel = "upper" },
	{ "box", { 0.2, 0.54, 0.54 }, { 0.6, 0, 0 }, "pale", rel = "lower" },
	{ "box", { 0.08, 0.08, 0.35 }, on = "upper", face = "top", uv = { -0.2, 0 }, sink = 0.1, color = "hair" },
} end

return {
	archetype = "Insect",
	name = "Tarantula",
	scale = 0.9,
	palette = { base = "2A1F1B", abd = "33241C", hair = "A07E60", orange = "E0661E", pale = "C8B49A", fang = "0E0A0A", eye = "121010", white = "F6F3EA" },
	body = { len = 1.9, w = 2.0, h = 1.1, float = 0.8 },
	head = { len = 0.9, w = 1.5, h = 0.9, up = -0.05 },
	abdomen = { len = 2.4, w = 2.4, h = 1.9, up = 0.25, color = "abd" },
	leg = { pairs = 4, up = 1.0, rise = 40, splay = 30, thick = 0.55, fan = 50, hip = 0.5 },
	add = {
		Body = {
			{ "box", { 1.5, 1.4, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "hair", name = "plate" },
			{ "box", { 0.4, 0.4, 0.1 }, on = "plate", face = "top", uv = { 0, 0 }, sink = 0.04, color = "base" },
		},
		Head = {
			{ "box", { 0.45, 0.4, 0.2 }, on = "skull", face = "top", uv = { 0, 0.3 }, sink = 0.05, color = "base", name = "turret" },
			{ "box", { 0.12, 0.12, 0.08 }, on = "turret", face = "top", uv = { 0.45, 0.4 }, sink = 0.03, color = "eye", mat = "smooth", mirror = true },
			{ "box", { 0.5, 0.6, 0.5 }, on = "skull", face = "front", uv = { 0.38, -0.2 }, sink = 0.08, color = "base", name = "chel", mirror = true },
			{ "box", { 0.18, 0.4, 0.18 }, on = "chel", face = "bottom", uv = { 0, 0.4 }, sink = 0.08, color = "fang", mat = "smooth", mirror = true },
			{ "box", { 0.1, 0.1, 0.35 }, on = "chel", face = "front", uv = { 0.4, 0.5 }, sink = 0.08, color = "hair", mirror = true },
		},
		Abdomen = abd,
		LegA = legAdd(), LegB = legAdd(), LegC = legAdd(), LegD = legAdd(),
	},
}
