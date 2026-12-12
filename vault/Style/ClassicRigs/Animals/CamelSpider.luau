-- CamelSpider (v1, 2026-11-27): Insect template, 4 leg pairs. Sandy tan solifuge: a big head carrying enormous
-- double jaws (each side an upper and a lower blade stacked, dark hooked tips: raw boxes in add.Head), two long
-- feeler arms (pedipalps) held forward from the head sides, long hairy legs (bristle boxes on each upper piece) and
-- a banded oval abdomen. No tail.
local head = {
	{ "box", { 0.14, 0.14, 0.1 }, on = "skull", face = "top", uv = { 0.15, 0.75 }, sink = 0.04, color = "dark", mat = "smooth", mirror = true },
}
local function J(size, at, color, rot, mat)
	table.insert(head, { "box", size, at, color, rot = rot, mat = mat, mirror = true })
end
-- jaws: upper and lower blades, dark hooked tips, teeth
J({ 0.34, 0.32, 1.3 }, { 0.28, 1.33, -1.73 }, "jaw")
J({ 0.36, 0.26, 0.42 }, { 0.28, 1.27, -2.46 }, "dark", { 25, 0, 0 }, "smooth")
J({ 0.28, 0.24, 1.1 }, { 0.28, 0.84, -1.63 }, "jaw2")
J({ 0.3, 0.2, 0.36 }, { 0.28, 0.93, -2.25 }, "dark", { -25, 0, 0 }, "smooth")
for _, z in { -1.6, -1.95 } do
	J({ 0.1, 0.18, 0.1 }, { 0.28, 1.13, z }, "dark", nil, "smooth")
end
-- pedipalps held forward
J({ 0.2, 0.2, 1.25 }, { 0.85, 1.08, -1.44 }, "palp", { 8, -25, 0 })
J({ 0.18, 0.18, 1.15 }, { 1.24, 1.03, -2.49 }, "palp", { -15, -15, 0 })
J({ 0.24, 0.24, 0.3 }, { 1.38, 0.88, -3.0 }, "band", { -15, -15, 0 })

local abd = {
	{ "box", { 1.0, 0.6, 0.25 }, on = "abdomen", face = "back", uv = { 0, 0 }, sink = 0.05, color = "abd" },
	{ "box", { 1.0, 1.4, 0.2 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.05, color = "abd" },
}
for _, z in { -0.4, 0.2, 0.7 } do
	table.insert(abd, { "box", { 1.48, 0.98, 0.2 }, { 0, 0, z }, "band", rel = "abdomen" })
end

local function hairs()
	return {
		{ "box", { 0.06, 0.06, 0.25 }, on = "upper", face = "top", uv = { 0.1, 0 }, sink = 0.05, color = "hair" },
		{ "box", { 0.06, 0.06, 0.22 }, on = "upper", face = "top", uv = { 0.6, 0 }, sink = 0.05, color = "hair" },
		{ "box", { 0.06, 0.06, 0.2 }, on = "lower", face = "top", uv = { 0.3, 0 }, sink = 0.05, color = "hair" },
	}
end

return {
	archetype = "Insect",
	name = "CamelSpider",
	scale = 1.0,
	palette = { base = "A87A44", jaw = "C89858", jaw2 = "8A5E30", palp = "9A6C3A", abd = "8E6236", band = "4E3018", dark = "24160C",
		leg = "B89464", hair = "5A3E22" },
	body = { len = 1.0, w = 1.1, h = 0.7, float = 0.7 },
	head = { len = 0.9, w = 1.2, h = 0.8, up = 0.1, color = "base" },
	abdomen = { len = 2.0, w = 1.4, h = 0.9, up = 0.1, color = "abd" },
	leg = { pairs = 4, up = 1.1, rise = 35, splay = 30, thick = 0.18, fan = 50, hip = 0.4, color = "leg" },
	add = {
		Head = head,
		Abdomen = abd,
		LegA = hairs(), LegB = hairs(), LegC = hairs(), LegD = hairs(),
	},
}
