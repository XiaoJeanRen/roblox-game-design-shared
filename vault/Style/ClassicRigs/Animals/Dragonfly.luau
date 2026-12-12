-- Dragonfly (v1, 2026-11-27): Flyer template. Short thick teal thorax, very long thin tail with dark rings, head
-- with two huge blue eyes bulging out of the sides, two pairs of long narrow pale wings (hind pair = an extra plate on
-- the wing bone) with a dark spot near each tip.
local tail = {}
for i = 0, 5 do
	table.insert(tail, { "box", { 0.3, 0.16, 0.1 }, on = "tail", face = "top", uv = { 0, 0.75 - i * 0.3 }, sink = 0.05, color = "dark" })
end
return {
	archetype = "Flyer",
	name = "Dragonfly",
	scale = 0.8,
	palette = { base = "1E8C86", dark = "14454A", eye = "2F5BD0", wing = "E6F2F8", vein = "9CC0D6", white = "FAF8F0" },
	body = { len = 2.0, w = 0.95, h = 0.95, float = 3.2 },
	head = { len = 0.95, w = 1.15, h = 1.05, up = 0.15 },
	wing = { span = 3.6, chord = 0.7, t = 0.1, at = 0.25, v = 0.7, color = "wing" },
	tail = { len = 4.6, w = 0.42, t = 0.42, up = 0.1 },
	feet = { len = 0.4, t = 0.12, color = "dark", at = 0.4 },
	add = {
		Head = {
			{ "box", { 0.85, 0.95, 0.5 }, on = "skull", face = "right", uv = { 0.35, 0.15 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.2, 0.2, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.18, 0.18, 0.09 }, on = "eye", face = "front", uv = { 0.2, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.4, 0.14, 0.12 }, on = "skull", face = "front", uv = { 0, -0.65 }, sink = 0.05, color = "dark", mat = "smooth" },
		},
		Wing = {
			{ "box", { 3.4, 0.08, 0.62 }, { -0.1, -0.05, 0.95 }, "wing", rel = "wing", name = "hind" },
			{ "box", { 0.28, 0.24, 0.12 }, on = "wing", face = "top", uv = { 0.82, 0 }, sink = 0.06, color = "dark" },
			{ "box", { 0.28, 0.22, 0.12 }, on = "hind", face = "top", uv = { 0.8, 0 }, sink = 0.07, color = "dark" },
			{ "box", { 2.6, 0.1, 0.12 }, on = "wing", face = "top", uv = { -0.05, 0.5 }, sink = 0.05, color = "vein" },
		},
		Tail = tail,
	},
}
