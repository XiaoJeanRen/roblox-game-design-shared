-- Snake (v1, 2026-11-27): Crawler template, slither. Green with darker bands and a pale belly stripe, flat wide
-- head, yellow slit eyes, hinged jaw, red forked tongue. First example of the Crawler archetype.
local add = {
	Head = {
		{ "box", { 0.5, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.3, 0.35 }, color = "yellow", mat = "smooth", name = "eye", mirror = true },
		{ "box", { 0.12, 0.3, 0.09 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.12, 0.12, 0.08 }, on = "snout", face = "front", uv = { 0.45, 0.3 }, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.22, 0.08, 0.7 }, on = "snout", face = "front", uv = { 0, -0.6 }, sink = 0.1, color = "red", mat = "smooth", name = "tongue" },
		{ "box", { 0.1, 0.08, 0.3 }, on = "tongue", face = "front", uv = { 0.75, 0 }, sink = 0.06, rot = { 0, -25, 0 }, color = "red", mat = "smooth" },
		{ "box", { 0.1, 0.08, 0.3 }, on = "tongue", face = "front", uv = { -0.75, 0 }, sink = 0.06, rot = { 0, 25, 0 }, color = "red", mat = "smooth" },
	},
}
return {
	archetype = "Crawler",
	name = "Snake",
	scale = 0.9,
	palette = { base = "3FA34D", dark = "14532B", belly = "E9E2A6", yellow = "F5D21F", black = "101310", red = "D92B3A" },
	body = { segs = 9, len = 1.3, w = 1.2, h = 1.0, taper = 0.87, taperFrom = 5, alt = "dark" },
	head = { len = 1.5, w = 1.6, h = 0.95, up = 0.1, snout = { len = 0.7, w = 1.2, h = 0.6, v = 0.1 },
		jaw = { len = 1.4, w = 1.3, h = 0.3, fwd = 0.2, color = "belly" } },
	add = add,
}
