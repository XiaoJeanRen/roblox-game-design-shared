-- SeaTurtle (v1, 2026-11-27): Swimmer template, up-down swim. Wide flat body = the shell, domed with two stacked
-- boxes and a grid of lighter plates on top, pale underside, long flat front flippers (the side fins), small hind
-- flippers, short olive head and tail.
local body = {
	-- dome
	{ "box", { 2.6, 2.9, 0.45 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "dome1" },
	{ "box", { 1.7, 2.0, 0.4 }, on = "dome1", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "dome2" },
	-- small hind flippers at the back corners
	{ "box", { 0.7, 0.2, 0.9 }, on = "body", face = "right", uv = { -0.7, -0.45 }, sink = 0.1, rot = { 0, -25, 0 }, color = "skin", mirror = true },
}
-- plate pattern: the centre row on the top dome, side rows on the lower dome
for i = -1, 1 do
	table.insert(body, { "box", { 0.7, 0.5, 0.12 }, on = "dome2", face = "top", uv = { 0, i * 0.6 }, sink = 0.05, color = "plate" })
	for _, u in { -0.75, 0.75 } do
		table.insert(body, { "box", { 0.4, 0.6, 0.12 }, on = "dome1", face = "top", uv = { u, i * 0.6 }, sink = 0.06, color = "plate" })
	end
end
-- rim plates along both sides of the shell
for i = -1, 1 do
	table.insert(body, { "box", { 0.7, 0.3, 0.12 }, on = "body", face = "right", uv = { i * 0.6, 0.35 }, sink = 0.06, color = "plate", mirror = true })
end
return {
	archetype = "Swimmer",
	name = "SeaTurtle",
	scale = 0.9,
	swim = "updown",
	palette = { base = "5A4426", shell = "5A4426", plate = "8A7540", skin = "4A5626", pale = "E3D9A8", black = "100E0A", shine = "FFFFFF" },
	body = { len = 3.6, w = 3.2, h = 1.2, float = 1.1, color = "shell", belly = { color = "pale", h = 0.35 } },
	head = { len = 1.1, w = 1.0, h = 0.85, up = 0.05, color = "skin" },
	tail = { len = 0.7, w = 0.5, h = 0.35, color = "skin" },
	fin = { len = 2.6, w = 1.0, t = 0.22, at = 0.22, v = -0.2, droop = 10, sweep = 30, color = "skin" },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.26, 0.26, 0.09 }, on = "skull", face = "right", uv = { 0.35, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
			-- short dark beak and pale chin
			{ "box", { 0.7, 0.1, 0.09 }, on = "skull", face = "front", uv = { 0, -0.35 }, color = "black", mat = "smooth" },
			{ "box", { 0.8, 0.8, 0.12 }, on = "skull", face = "bottom", uv = { 0, 0.1 }, sink = 0.06, color = "pale" },
			-- head scales
			{ "box", { 0.5, 0.4, 0.12 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.06, color = "plate" },
		},
		Fin = {
			{ "box", { 2.2, 0.7, 0.1 }, on = "fin", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "pale" },
		},
	},
}
