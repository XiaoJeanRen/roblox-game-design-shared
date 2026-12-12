-- Termite (v1, 2026-11-27): Insect template. Soldier termite: soft cream-white thorax and ringed abdomen, short
-- pale legs, a huge shiny amber-brown head (smooth plates over the skull) almost as big as the body, no eyes, and
-- two long dark jaws curving in at the tips (raw boxes in add.Head, tips crossing). Short beaded feelers.
local head = {
	{ "box", { 1.0, 1.4, 0.12 }, on = "skull", face = "top", uv = { 0, 0 }, sink = 0.04, color = "shine", mat = "smooth" },
	{ "box", { 1.3, 0.6, 0.12 }, on = "skull", face = "right", uv = { 0, 0.1 }, sink = 0.04, color = "shine", mat = "smooth", mirror = true },
	{ "box", { 0.7, 0.3, 0.12 }, on = "skull", face = "front", uv = { 0, 0.6 }, sink = 0.04, color = "shine", mat = "smooth" },
	-- jaws: base, long blade, inward hook
	{ "box", { 0.3, 0.3, 0.3 }, { 0.3, 0.55, -1.72 }, "jaw", mat = "smooth", mirror = true },
	{ "box", { 0.18, 0.2, 1.05 }, { 0.21, 0.55, -2.14 }, "jaw", rot = { 0, 10, 0 }, mat = "smooth", mirror = true },
	{ "box", { 0.16, 0.18, 0.5 }, { 0.01, 0.56, -2.8 }, "jaw", rot = { 0, 35, 0 }, mat = "smooth", mirror = true },
	-- short beaded feelers
	{ "box", { 0.08, 0.08, 0.5 }, { 0.58, 0.99, -1.79 }, "leg", rot = { 20, -35, 0 }, mirror = true },
	{ "box", { 0.1, 0.1, 0.4 }, { 0.81, 1.13, -2.12 }, "pale", rot = { 20, -35, 0 }, mirror = true },
}
local abd = {
	{ "box", { 1.0, 0.6, 0.2 }, on = "abdomen", face = "back", uv = { 0, 0 }, sink = 0.05, color = "cream" },
}
for _, z in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(abd, { "box", { 1.28, 0.88, 0.12 }, { 0, 0, z }, "ring", rel = "abdomen" })
end

return {
	archetype = "Insect",
	name = "Termite",
	scale = 1.0,
	palette = { cream = "F0E4C4", ring = "C4A878", amber = "8A4610", shine = "9A5216", jaw = "2A160A", leg = "D4BE90", pale = "E8DCC0" },
	body = { len = 0.8, w = 0.9, h = 0.6, float = 0.35, color = "cream" },
	head = { len = 1.6, w = 1.1, h = 0.85, up = 0.1, color = "amber" },
	abdomen = { len = 1.8, w = 1.2, h = 0.8, color = "cream" },
	leg = { pairs = 3, up = 0.3, rise = 25, splay = 25, thick = 0.16, fan = 40, hip = 0.35, color = "leg" },
	add = {
		Head = head,
		Abdomen = abd,
	},
}
