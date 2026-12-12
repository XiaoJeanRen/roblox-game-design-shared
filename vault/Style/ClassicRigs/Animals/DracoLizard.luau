-- DracoLizard (v1, 2026-11-27): Flyer template, gliding lizard. Slim brown body with darker back blotches, wings are
-- wide rounded rib fans (a long-chord plate plus a shorter centred tip = a stepped half-round) in orange with dark
-- bands across, a yellow throat flap hanging under the chin, four small splayed legs and a long thin tail.
local wing = {}
for _, v in { -0.55, 0, 0.55 } do
	table.insert(wing, { "box", { 1.5, 0.28, 0.1 }, on = "wing", face = "top", uv = { 0.1, v }, sink = 0.05, color = "band" })
end
local tip = {}
for _, v in { -0.45, 0.45 } do
	table.insert(tip, { "box", { 1.0, 0.28, 0.08 }, on = "wingtip", face = "top", uv = { -0.05, v }, sink = 0.04, color = "band" })
end

local body = {
	-- darker blotches along the back
	{ "box", { 0.5, 0.4, 0.14 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.07, color = "dark" },
	{ "box", { 0.5, 0.4, 0.14 }, on = "body", face = "top", uv = { 0, -0.1 }, sink = 0.07, color = "dark" },
	{ "box", { 0.5, 0.4, 0.14 }, on = "body", face = "top", uv = { 0, -0.7 }, sink = 0.07, color = "dark" },
}
-- four small splayed legs, just in front of and behind the wing
for _, u in { 0.88, -0.88 } do
	table.insert(body, { "box", { 0.24, 0.2, 0.75 }, on = "body", face = "right", uv = { u, -0.5 }, sink = 0.05, color = "base", name = "leg", mirror = true })
end

return {
	archetype = "Flyer",
	name = "DracoLizard",
	scale = 0.9,
	palette = { base = "6A4A30", dark = "3C2818", orange = "D8601A", band = "4A2214", yellow = "F2D43A", cream = "EADBB8", black = "100C0A", white = "FAF6EE" },
	body = { len = 2.6, w = 0.9, h = 0.6, float = 2.6 },
	head = { len = 1.0, w = 0.8, h = 0.62, up = 0.15 },
	wing = { span = 1.8, chord = 2.0, t = 0.12, at = 0.5, v = 0.2, color = "orange", tip = { span = 1.4, chord = 1.2, back = 0.0, color = "orange" } },
	tail = { len = 3.2, w = 0.26, t = 0.22, up = 0.0 },
	add = {
		Body = body,
		Head = {
			-- eyes: pale ring, black pupil, glint
			{ "box", { 0.24, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.35 }, sink = 0.05, color = "cream", mat = "smooth", name = "ring", mirror = true },
			{ "box", { 0.14, 0.14, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.05, 0.05, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- long yellow throat flap under the chin
			{ "box", { 0.3, 0.6, 0.55 }, on = "skull", face = "bottom", uv = { 0, 0.2 }, sink = 0.05, color = "yellow", mat = "smooth" },
		},
		Wing = wing,
		WingTip = tip,
	},
}
