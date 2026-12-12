-- Trilobite (v1, 2026-11-27): Insect template. Flat oval armoured sea bug with three lengthwise lobes: a wide low
-- thorax with a raised paler middle lobe and dark ribs across all three lobes, a crescent head shield (wide head plus
-- a narrower front rim) with a raised glabella, two smooth eye bumps and long backward side (genal) spines, a small
-- ribbed tail shield (abdomen). Short legs and feelers poke out from under the edge. Slate grey-brown.
local B = { len = 3.6, w = 3.0, h = 0.4, float = 0.35 }
local Hd = { len = 1.2, w = 3.2, h = 0.5, up = 0.05 }
local cy = B.float + B.h / 2
local hy = cy + Hd.up * B.h
local hz = -(B.len / 2 + Hd.len / 2 - 0.35)

local body = {
	{ "box", { 1.0, 3.5, 0.26 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.06, color = "axis", name = "axis" },
}
for i = 0, 7 do
	local v = -0.84 + i * 0.24
	table.insert(body, { "box", { 0.7, 0.14, 0.1 }, on = "body", face = "top", uv = { 0.62, v }, sink = 0.05, color = "rib", mirror = true })
	table.insert(body, { "box", { 0.8, 0.12, 0.1 }, on = "axis", face = "top", uv = { 0, v * 1.03 }, sink = 0.04, color = "rib" })
end

return {
	archetype = "Insect",
	name = "Trilobite",
	scale = 1.0,
	palette = { base = "443830", axis = "6C5A48", rib = "1E1814", leg = "7A6450", eye = "1A1614", white = "F2EEE6", spine = "3E342C" },
	body = B,
	head = { len = Hd.len, w = Hd.w, h = Hd.h, up = Hd.up },
	abdomen = { len = 1.0, w = 1.9, h = 0.3, up = 0 },
	leg = { pairs = 4, up = 0.55, rise = 15, splay = 40, thick = 0.16, hip = 0.2, fan = 35, color = "leg" },
	add = {
		Body = body,
		Head = {
			{ "box", { 2.2, 0.4, 0.4 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "base", name = "rim" },
			{ "box", { 1.12, 0.95, 0.24 }, on = "skull", face = "top", uv = { 0, 0.05 }, sink = 0.05, color = "axis", name = "glabella" },
			{ "box", { 0.8, 0.12, 0.1 }, on = "glabella", face = "top", uv = { 0, -0.4 }, sink = 0.04, color = "rib" },
			{ "box", { 0.38, 0.34, 0.3 }, on = "skull", face = "top", uv = { 0.55, -0.15 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "top", uv = { -0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.3, 0.24, 2.3 }, { Hd.w / 2 + 0.05, hy - 0.08, hz + Hd.len / 2 + 0.85 }, "spine", rot = { 0, 10, 0 }, mat = "smooth", mirror = true },
			{ "box", { 0.08, 0.08, 0.7 }, on = "rim", face = "front", uv = { 0.3, -0.3 }, sink = 0.05, rot = { 0, -20, 0 }, color = "leg", mirror = true },
		},
		Abdomen = {
			{ "box", { 0.6, 0.8, 0.2 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.05, color = "axis", name = "tailaxis" },
			{ "box", { 1.4, 0.12, 0.1 }, on = "abdomen", face = "top", uv = { 0, 0.3 }, sink = 0.04, color = "rib" },
			{ "box", { 1.1, 0.12, 0.1 }, on = "abdomen", face = "top", uv = { 0, -0.25 }, sink = 0.045, color = "rib" },
		},
	},
}
