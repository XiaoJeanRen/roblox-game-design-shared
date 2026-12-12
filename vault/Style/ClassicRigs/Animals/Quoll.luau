-- Quoll (v1, 2026-11-27, Opus batch): Quadruped template. Small slim long-bodied brown marsupial on short legs with
-- bold round white spots on the back, sides and long tail, a cream belly and throat, a long pointed muzzle with a
-- pink nose, rounded ears with pink insides and shiny black eyes.
local body = {}
for i, u in { -0.75, -0.4, -0.05, 0.3, 0.65 } do
	local v = (i % 2 == 0) and 0.4 or -0.05
	table.insert(body, { "box", { 0.32, 0.32, 0.14 }, on = "body", face = "right", uv = { u, v }, sink = 0.07, color = "white", mirror = true })
end
for i, v in { -0.7, -0.25, 0.2, 0.65 } do
	local u = (i % 2 == 0) and 0.35 or -0.35
	table.insert(body, { "box", { 0.32, 0.32, 0.14 }, on = "body", face = "top", uv = { u, v }, sink = 0.07, color = "white" })
end
-- cream belly, 0.1 shorter than the gap between the legs
table.insert(body, { "box", { 0.8, 1.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "cream" })

local tail = {}
for i, v in { -0.5, 0.0, 0.5 } do
	table.insert(tail, { "box", { 0.18, 0.2, 0.12 }, on = "tail", face = "back", uv = { (i % 2 == 0) and 0.25 or -0.25, v }, sink = 0.06, color = "white" })
end

return {
	archetype = "Quadruped",
	name = "Quoll",
	scale = 0.75,
	palette = { base = "5C3820", cream = "EADCC0", white = "FAF6EE", nose = "E89AA0", black = "100C0A", hoof = "4A2C18", eye = "100C0A" },
	body = { len = 3.2, w = 1.2, h = 1.1 },
	leg = { len = 0.85, thick = 0.42, depth = 0.48, hoofH = 0.25, inset = 0.15, out = 0.08 },
	neck = { len = 0.8, w = 0.9, d = 0.85, angle = 55, at = 0.2 },
	head = { w = 1.1, h = 0.9, len = 0.95, pitch = 5, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.55, h = 0.42, len = 0.8, v = -0.3, sink = 0.2 } },
	tail = { len = 2.6, thick = 0.32, angle = 70, at = 0.3 },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.6, 0.5, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "cream" },
		},
		Head = {
			-- pink pointed nose
			{ "box", { 0.3, 0.22, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.05, color = "nose", mat = "smooth" },
			-- black eyes with a glint
			{ "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
			-- white spot on the forehead
			{ "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "top", uv = { 0.25, 0.3 }, sink = 0.06, color = "white" },
			-- rounded ears, pink inside
			{ "box", { 0.36, 0.2, 0.36 }, on = "skull", face = "top", uv = { 0.62, -0.4 }, sink = 0.06, color = "base", name = "ear", mirror = true },
			{ "box", { 0.24, 0.22, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.03, color = "nose", mirror = true },
		},
		Tail = tail,
	},
}
