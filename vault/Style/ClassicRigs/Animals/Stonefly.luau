-- Stonefly (v1, 2026-11-27): Flyer template. Flat brown insect, low wide body, small head with two long forward
-- antennae, two pairs of long smoky wings (fore wing plate + a hind wing behind it on the same bone), two long
-- tail threads splayed out from the abdomen end.
local wing = {
	-- long fore wing extension and a hind wing behind it, both thin flat plates
	{ "box", { 2.2, 0.06, 0.7 }, { 1.05, 0.04, -0.05 }, "wing", rel = "wing", mat = "smooth" },
	{ "box", { 2.5, 0.08, 0.6 }, { 0.85, -0.02, 0.62 }, "hind", rel = "wing", mat = "smooth" },
}

local head = {}
for _, s in { 1, -1 } do
	table.insert(head, { "box", { 0.07, 0.07, 2.0 }, { 0.18 * s, 0.12, -1.25 }, "dark", rel = "skull", rot = { -8, 12 * s, 0 }, mat = "smooth" })
end
table.insert(head, { "box", { 0.26, 0.26, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.2 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })

local tail = {}
for _, s in { 1, -1 } do
	table.insert(tail, { "box", { 0.08, 0.08, 2.2 }, { 0.18 * s, 0.02, 1.25 }, "dark", rel = "tail", rot = { 0, -14 * s, 0 }, mat = "smooth" })
end

return {
	archetype = "Flyer",
	name = "Stonefly",
	scale = 0.75,
	palette = { base = "6A4A2A", dark = "3A2816", wing = "8C7A62", hind = "5E4E3C", band = "4E3620", black = "121010", white = "FAF8F0" },
	body = { len = 2.6, w = 1.0, h = 0.45, float = 3.0 },
	head = { len = 0.6, w = 0.9, h = 0.4, up = 0.0, color = "dark" },
	wing = { span = 0.4, chord = 1.0, t = 0.1, at = 0.35, v = 0.1, color = "wing" },
	tail = { len = 0.5, w = 0.6, t = 0.3, up = 0.0, color = "band" },
	feet = { len = 0.4, t = 0.08, color = "dark", at = 0.4 },
	add = {
		Head = head,
		Wing = wing,
		Tail = tail,
	},
}
