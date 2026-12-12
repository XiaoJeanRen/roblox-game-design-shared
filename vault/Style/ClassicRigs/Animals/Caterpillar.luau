-- Caterpillar (v1, 2026-11-27): Crawler template, inching (crawl = "inch"). Chubby green segments, every second
-- one smaller and lime, stubby dark legs under each, yellow side dots, a round orange head with big eyes and two
-- antennae. Second example of the Crawler archetype.
local add = {
	Body = {},
	Head = {
		{ "box", { 0.5, 0.6, 0.1 }, on = "skull", face = "front", uv = { 0.45, 0.2 }, color = "white", mat = "smooth", name = "eye", mirror = true },
		{ "box", { 0.26, 0.32, 0.09 }, on = "eye", face = "front", uv = { -0.2, -0.15 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.5, 0.1, 0.08 }, on = "skull", face = "front", uv = { 0, -0.55 }, color = "black", mat = "smooth" },
		{ "box", { 0.14, 0.14, 0.7 }, on = "skull", face = "top", uv = { 0.5, 0.3 }, sink = 0.1, rot = { 0, 0, -15 }, color = "dark", name = "feeler", mirror = true },
		{ "box", { 0.28, 0.28, 0.28 }, on = "feeler", face = "top", uv = { 0, 0 }, sink = 0.08, color = "yellow", mat = "smooth", mirror = true },
	},
}
local function decorate(list, host)
	table.insert(list, { "box", { 0.3, 0.3, 0.36 }, on = host, face = "bottom", uv = { 0.6, 0 }, sink = 0.06, color = "dark", mirror = true })
	table.insert(list, { "box", { 0.34, 0.34, 0.12 }, on = host, face = "right", uv = { 0, 0.2 }, sink = 0.06, color = "yellow", mat = "smooth", mirror = true })
end
decorate(add.Body, "body")
for i = 1, 5 do
	add["Seg" .. i] = {}
	decorate(add["Seg" .. i], "seg" .. i)
end
return {
	archetype = "Crawler",
	name = "Caterpillar",
	crawl = "inch",
	scale = 0.8,
	palette = { base = "4CB944", lime = "A6D93B", dark = "2A3B24", yellow = "F7D634", head = "F28A1E", white = "FAFAF5", black = "14160F" },
	body = { segs = 6, len = 1.15, w = 1.4, h = 1.3, taper = 1, pulse = 0.14, lift = 0.3, overlap = 0.25, alt = "lime" },
	head = { len = 1.3, w = 1.5, h = 1.5, up = 0.1, color = "head" },
	add = add,
}
