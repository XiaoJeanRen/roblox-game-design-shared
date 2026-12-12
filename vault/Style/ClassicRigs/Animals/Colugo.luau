-- Colugo (v1, 2026-11-27): Flyer template, gliding pose. Slim grey-brown body, the "wings" are a very wide,
-- long skin membrane (kite shape) from neck to tail with darker mottled blotches and paws at the front and back
-- corners; the tail is a wide membrane plate that continues the kite. Small head with big dark eyes on pale rings,
-- tiny round ears.
local wing = {}
-- mottled blotches on the membrane top (staggered, different sinks)
for i, p in { { -0.6, 0.6, 0.06 }, { 0.3, -0.2, 0.07 }, { 0.9, 0.7, 0.05 }, { -0.2, -0.9, 0.06 } } do
	table.insert(wing, { "box", { 0.45, 0.5, p[3] + 0.06 }, on = "wing", face = "top", uv = { p[1], p[2] }, sink = p[3], color = "mottle" })
end
-- paws at the front and back outer corners
for _, u in { 0.85, -0.85 } do
	table.insert(wing, { "box", { 0.36, 0.28, 0.28 }, on = "wing", face = "right", uv = { u, 0 }, sink = 0.1, color = "dark", mat = "smooth" })
end

return {
	archetype = "Flyer",
	name = "Colugo",
	scale = 0.85,
	palette = { base = "4E4840", mottle = "2A2622", pale = "948C80", dark = "1E1A18", black = "121010", white = "F4F0E8" },
	body = { len = 2.8, w = 1.2, h = 0.8, float = 3.2, belly = { color = "pale", h = 0.3 } },
	head = { len = 0.9, w = 1.0, h = 0.9, up = 0.2 },
	wing = { span = 2.6, chord = 3.4, t = 0.12, at = 0.55, v = 0.0, color = "base" },
	tail = { len = 2.2, w = 1.9, t = 0.14, up = 0.0 },
	add = {
		Head = {
			{ "box", { 0.44, 0.46, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.2 }, sink = 0.05, color = "pale", mat = "smooth", name = "ring", mirror = true },
			{ "box", { 0.34, 0.36, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { 0.35, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.22, 0.14, 0.1 }, on = "skull", face = "front", uv = { 0, -0.6 }, sink = 0.05, color = "dark", mat = "smooth" },
			{ "box", { 0.24, 0.22, 0.2 }, on = "skull", face = "top", uv = { 0.6, -0.4 }, sink = 0.05, color = "dark", mirror = true },
		},
		Wing = wing,
		Tail = {
			{ "box", { 0.5, 0.5, 0.14 }, on = "tail", face = "top", uv = { 0.4, 0.2 }, sink = 0.06, color = "mottle", mirror = true },
		},
	},
}
