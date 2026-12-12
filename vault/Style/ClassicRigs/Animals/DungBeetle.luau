-- DungBeetle (v1, 2026-11-27): Insect template. Round shiny black-blue beetle: domed wing case with a seam and
-- blue shine lines, a flat wide shovel head with a toothed front lip, rear legs reaching back to a big brown
-- stepped dung ball (boxes in three directions) that is part of the Body bone.
local ball = {}
local bz, by = 3.7, 1.5
table.insert(ball, { "box", { 2.5, 2.5, 2.5 }, { 0, by, bz }, "dung", name = "ball" })
table.insert(ball, { "box", { 3.0, 1.6, 1.6 }, { 0, by, bz }, "dung" })
table.insert(ball, { "box", { 1.6, 3.0, 1.6 }, { 0, by, bz }, "dung" })
table.insert(ball, { "box", { 1.6, 1.6, 3.0 }, { 0, by, bz }, "dung" })
-- a few darker lumps
table.insert(ball, { "box", { 0.5, 0.5, 0.42 }, on = "ball", face = "right", uv = { 0.55, 0.55 }, sink = 0.1, color = "lump" })
table.insert(ball, { "box", { 0.5, 0.45, 0.42 }, on = "ball", face = "left", uv = { -0.55, -0.55 }, sink = 0.1, color = "lump" })
table.insert(ball, { "box", { 0.45, 0.5, 0.42 }, on = "ball", face = "top", uv = { 0.55, -0.55 }, sink = 0.1, color = "lump" })
table.insert(ball, { "box", { 0.5, 0.5, 0.42 }, on = "ball", face = "back", uv = { -0.55, 0.55 }, sink = 0.1, color = "lump" })
-- shovel lip in front of the head
local head = {
	{ "box", { 1.9, 0.14, 0.55 }, { 0, 0.47, -1.3 }, "base", name = "lip" },
	{ "box", { 0.2, 0.22, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.2 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	-- short clubbed feelers
	{ "box", { 0.08, 0.08, 0.45 }, { 0.75, 0.62, -1.0 }, "leg", rot = { -25, 130, 0 }, mirror = true, name = "feeler" },
	{ "box", { 0.18, 0.18, 0.22 }, { 0.93, 0.72, -1.15 }, "shine", rot = { -25, 130, 0 }, mat = "smooth", mirror = true },
}
for i = -1, 1 do
	table.insert(head, { "box", { 0.22, 0.14, 0.2 }, on = "lip", face = "front", uv = { i * 0.6, 0 }, sink = 0.05, color = "base" })
end
return {
	archetype = "Insect",
	name = "DungBeetle",
	scale = 0.85,
	palette = { base = "141826", shell = "1A2444", shine = "3E62B0", dung = "6B4423", lump = "4E3018", leg = "101218",
		eye = "8A6A2A", white = "F6F3EA" },
	body = { len = 1.0, w = 1.8, h = 0.8, float = 0.4 },
	head = { len = 0.9, w = 1.6, h = 0.35, up = -0.3 },
	abdomen = { len = 2.0, w = 2.1, h = 1.0, up = 0.1, color = "shell" },
	leg = { pairs = 3, up = 0.6, rise = 15, splay = 40, thick = 0.25, yaws = { 45, 5, -70 }, at = { 0.15, 0.6, 1.0 }, hip = 0.3, color = "leg" },
	add = {
		Head = head,
		Body = ball,
		Abdomen = {
			{ "box", { 1.7, 1.6, 0.35 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "dome" },
			{ "box", { 0.1, 1.66, 0.14 }, on = "dome", face = "top", uv = { 0, 0 }, sink = 0.07, color = "base" },
			{ "box", { 0.14, 1.1, 0.12 }, on = "dome", face = "top", uv = { 0.5, 0.15 }, sink = 0.05, color = "shine", mirror = true },
			{ "box", { 1.4, 0.12, 0.12 }, on = "abdomen", face = "right", uv = { 0, 0.35 }, sink = 0.05, color = "shine", mirror = true },
		},
	},
}
