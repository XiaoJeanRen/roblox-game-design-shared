-- Mammoth (v1, 2026-11-27, Opus batch): Quadruped template. Woolly mammoth: shaggy red-brown coat with darker
-- stepped hair skirts hanging round the belly and woolly upper legs, a shoulder hump, high domed head with small
-- ears, long white tusks curving forward, down and up (four boxes each), stepped trunk as its own bone (as in the
-- Elephant), short tail with a dark tuft. Must not read as the grey Elephant: colour, dome, hump, skirts, tusks.
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.3, 0.28, 0.14 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.05, color = "tusk", mat = "smooth" })
end
-- woolly upper legs
local woolLeg = { { "box", { 1.5, 1.6, 0.9 }, on = "leg", face = "top", uv = { 0, 0 }, sink = 1.3, color = "dark" } }

return {
	archetype = "Quadruped",
	name = "Mammoth",
	scale = 1.1,
	palette = { base = "7E4220", dark = "3A1A0A", tusk = "F4EEDC", hoof = "2E1A0E", black = "100B08", white = "FFFFFF" },
	body = { len = 4.8, w = 3.2, h = 3.0 },
	leg = { len = 2.3, thick = 1.3, depth = 1.4, hoofH = 0.45 },
	neck = { len = 1.2, w = 2.4, d = 2.2, angle = 75, at = 0.1 },
	head = { w = 2.6, h = 2.5, len = 2.0, pitch = 0, up = 0.2, fwd = 0.15 },
	tail = { len = 1.2, thick = 0.32, angle = 25, tuft = { thick = 0.5, len = 0.5, color = "dark" } },
	add = {
		Body = {
			-- shoulder hump
			{ "box", { 2.6, 1.9, 1.0 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.1, color = "base", name = "hump" },
			{ "box", { 1.8, 1.0, 0.4 }, on = "hump", face = "top", uv = { 0, 0.1 }, sink = 0.1, color = "base" },
			-- stepped hair skirts: one on each side, a wider one hanging under the belly
			{ "box", { 4.5, 1.0, 0.2 }, on = "body", face = "right", uv = { 0, -0.62 }, sink = 0.05, color = "dark", mirror = true },
			{ "box", { 3.8, 4.25, 0.7 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "dark" },
		},
		Head = {
			-- high dome on the skull top
			{ "box", { 2.2, 1.5, 0.7 }, on = "skull", face = "top", uv = { 0, 0.05 }, sink = 0.1, color = "base", name = "dome" },
			{ "box", { 1.4, 0.9, 0.4 }, on = "dome", face = "top", uv = { 0, 0 }, sink = 0.1, color = "base" },
			-- small ears
			{ "box", { 0.7, 0.8, 0.25 }, on = "skull", face = "right", uv = { -0.45, 0.15 }, sink = 0.05, color = "dark", mirror = true },
			-- eyes
			{ "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.16, 0.16, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- tusks: forward, a step down, up, then a tip turned inward
			{ "box", { 0.38, 0.38, 1.3 }, on = "skull", face = "front", uv = { 0.6, -0.78 }, sink = 0.15, color = "tusk", mat = "smooth", name = "tusk1", mirror = true },
			{ "box", { 0.35, 0.35, 1.1 }, on = "tusk1", face = "front", uv = { 0, -0.35 }, sink = 0.1, color = "tusk", mat = "smooth", name = "tusk2", mirror = true },
			{ "box", { 0.31, 0.31, 1.1 }, on = "tusk2", face = "top", uv = { 0, 0.7 }, sink = 0.1, color = "tusk", mat = "smooth", name = "tusk3", mirror = true },
			{ "box", { 0.26, 0.26, 0.5 }, on = "tusk3", face = "left", uv = { 0, 0.6 }, sink = 0.1, color = "tusk", mat = "smooth", mirror = true },
		},
		LegF = { woolLeg[1], nails[1], nails[2], nails[3] },
		LegB = { woolLeg[1], nails[1], nails[2], nails[3] },
	},
	extraBones = {
		{ name = "Trunk", parent = "Head", pivot = { on = "skull", face = "front", uv = { 0, -0.3 } }, parts = {
			{ "box", { 1.1, 1.4, 0.9 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.1, color = "base", name = "trunk1" },
			{ "box", { 0.96, 0.8, 1.2 }, on = "trunk1", face = "bottom", uv = { 0, 0.15 }, color = "base", name = "trunk2" },
			{ "box", { 0.82, 0.66, 1.3 }, on = "trunk2", face = "bottom", uv = { 0, 0.1 }, color = "base", name = "trunk3" },
			{ "box", { 0.72, 0.5, 0.55 }, on = "trunk3", face = "front", uv = { 0, -0.55 }, color = "dark", name = "trunkTip" },
		} },
	},
}
