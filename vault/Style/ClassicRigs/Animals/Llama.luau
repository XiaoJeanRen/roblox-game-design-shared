-- Llama (v1, 2026-11-27, Opus batch): Quadruped template. Tall straight upright woolly neck, thick cream wool body
-- and leg tops over tan legs and face, small head with tall inward-curving banana ears, split upper lip, short
-- raised fluffy tail, and a colourful woven blanket (red with yellow / teal stripes and tassels) over the back.
local woolLeg = { { "box", { 0.86, 0.9, 0.95 }, on = "leg", face = "top", uv = { 0, 0 }, sink = 0.85, color = "wool" } }
-- hind wool one step deeper: at 0.95 its back face sat on the body's back plane (ZFIGHT)
local woolLegB = { { "box", { 0.86, 0.9, 0.95 }, on = "leg", face = "top", uv = { 0, 0 }, sink = 0.85, color = "wool" } }
woolLegB[1][2] = { 0.86, 1.04, 0.95 }

local blanket = {
	{ "box", { 1.7, 1.7, 0.18 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.08, color = "red", name = "blanketTop" },
	{ "box", { 1.4, 0.2, 0.12 }, on = "blanketTop", face = "top", uv = { 0, 0.5 }, sink = 0.04, color = "yellow" },
	{ "box", { 1.4, 0.2, 0.12 }, on = "blanketTop", face = "top", uv = { 0, 0 }, sink = 0.04, color = "teal" },
	{ "box", { 1.4, 0.2, 0.12 }, on = "blanketTop", face = "top", uv = { 0, -0.5 }, sink = 0.04, color = "yellow" },
	{ "box", { 1.7, 1.0, 0.18 }, on = "body", face = "right", uv = { -0.05, 0.45 }, sink = 0.08, color = "red", name = "blanketSide", mirror = true },
	{ "box", { 1.5, 0.16, 0.12 }, on = "blanketSide", face = "right", uv = { 0, 0.35 }, sink = 0.04, color = "teal", mirror = true },
	{ "box", { 1.5, 0.16, 0.12 }, on = "blanketSide", face = "right", uv = { 0, -0.2 }, sink = 0.04, color = "yellow", mirror = true },
}
-- tassels under the side panel
for _, u in { -0.75, -0.25, 0.25, 0.75 } do
	table.insert(blanket, { "box", { 0.16, 0.3, 0.16 }, on = "blanketSide", face = "bottom", uv = { u, 0 }, sink = 0.05, color = "yellow", mirror = true })
end

return {
	archetype = "Quadruped",
	name = "Llama",
	scale = 0.9,
	palette = { base = "C29E6C", wool = "E8D8B8", red = "C22E2A", yellow = "F0BE2C", teal = "1E8478", dark = "2A1E16",
		black = "120D0A", white = "FFFFFF", hoof = "3A2E24", ear = "8E6E48" },
	body = { len = 3.4, w = 2.0, h = 1.9, color = "wool" },
	leg = { len = 2.0, thick = 0.62, depth = 0.7, hoofH = 0.35, color = "base" },
	neck = { len = 3.0, w = 1.0, d = 1.15, angle = 3, at = 0.3, color = "wool" },
	head = { w = 1.15, h = 1.0, len = 1.3, pitch = 0, color = "base", up = 0.25, fwd = 0.25, muzzle = { w = 0.8, h = 0.65, len = 0.6, v = -0.3, sink = 0.3 } },
	tail = { len = 0.7, thick = 0.5, angle = 125, at = 0.3, color = "wool" },
	add = {
		Body = blanket,
		Neck = {
			-- woolly ruff where the neck meets the body
			{ "box", { 1.2, 0.8, 0.25 }, on = "neck", face = "front", uv = { 0, -0.55 }, sink = 0.1, color = "wool" },
		},
		Head = {
			-- wool cap on the head top
			{ "box", { 0.8, 0.5, 0.25 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.08, color = "wool" },
			{ "box", { 0.3, 0.22, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "dark", mat = "smooth" },
			-- split upper lip
			{ "box", { 0.08, 0.36, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, sink = 0.0, color = "dark", mat = "smooth" },
			{ "box", { 0.34, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			-- tall banana ears that lean out, tips curving back in
			{ "box", { 0.28, 0.24, 0.9 }, on = "skull", face = "top", uv = { 0.62, -0.4 }, sink = 0.1, rot = { 0, 0, -12 }, color = "base", name = "ear", mirror = true },
			{ "box", { 0.16, 0.6, 0.08 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.02, color = "ear", mirror = true },
			{ "box", { 0.24, 0.2, 0.4 }, on = "ear", face = "top", uv = { -0.2, 0 }, sink = 0.15, rot = { 0, 0, 30 }, color = "base", mirror = true },
		},
		LegF = woolLeg,
		LegB = woolLegB,
	},
}
