-- LeafInsect (v1, 2026-11-27): Insect template. Low flat body whose abdomen is a wide leaf (a wide flat box tapering
-- to a tip with two narrower boxes) with a pale raised midrib and slanted side veins, a brown "nibbled" patch over
-- one edge, a narrow thorax and small head with short feelers, and thin legs carrying flat leaf lobes.
local veins = {}
for i, v in { 0.55, 0.05, -0.45 } do
	table.insert(veins, { "box", { 0.1, 1.2, 0.1 }, on = "abdomen", face = "top", uv = { 0.38, v }, sink = 0.04, rot = { 0, 40, 0 }, color = "vein", mirror = true })
end
local function lobes()
	return {
		{ "box", { 0.5, 0.45, 0.1 }, on = "upper", face = "top", uv = { 0.1, 0 }, sink = 0.05, color = "base" },
		{ "box", { 0.4, 0.34, 0.1 }, on = "lower", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "base" },
	}
end
local ab = {
	{ "box", { 1.8, 0.24, 0.8 }, on = "abdomen", face = "back", uv = { 0, 0 }, sink = 0.05, color = "base", name = "taper" },
	{ "box", { 0.7, 0.18, 0.55 }, on = "taper", face = "back", uv = { 0, 0 }, sink = 0.05, color = "base" },
	{ "box", { 0.14, 3.2, 0.12 }, on = "abdomen", face = "top", uv = { 0, 0.05 }, sink = 0.05, color = "rib" },
	{ "box", { 0.62, 0.7, 0.13 }, on = "abdomen", face = "top", uv = { -0.86, -0.1 }, sink = 0.06, color = "brown" },
	{ "box", { 0.3, 0.3, 0.15 }, on = "abdomen", face = "top", uv = { -0.66, -0.45 }, sink = 0.07, color = "brown" },
}
for _, p in veins do table.insert(ab, p) end

return {
	archetype = "Insect",
	name = "LeafInsect",
	scale = 1.0,
	palette = { base = "5E9A2E", rib = "C8D870", vein = "94C450", brown = "8A5A2A", leg = "4E8226", eye = "5A3A1E", white = "F6F3EA" },
	body = { len = 1.1, w = 0.7, h = 0.4, float = 0.65 },
	head = { len = 0.55, w = 0.56, h = 0.36, up = 0.15, feelers = { len = 0.7, t = 0.07, lean = 50, color = "leg" } },
	abdomen = { len = 3.0, w = 2.9, h = 0.3, up = 0 },
	leg = { pairs = 3, up = 0.8, rise = 30, splay = 32, thick = 0.16, yaws = { 50, 5, -40 }, at = { 0.15, 0.55, 0.92 }, hip = 0.4, color = "leg" },
	add = {
		Head = {
			{ "box", { 0.16, 0.16, 0.12 }, on = "skull", face = "right", uv = { 0.4, 0.2 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.06, 0.06, 0.09 }, on = "eye", face = "right", uv = { -0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Abdomen = ab,
		LegA = lobes(), LegB = lobes(), LegC = lobes(),
	},
}
