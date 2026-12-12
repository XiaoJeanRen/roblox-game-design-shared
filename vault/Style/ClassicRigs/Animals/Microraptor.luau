-- Microraptor (v1, 2026-11-27): Flyer template. Small four-winged feathered dinosaur: glossy black-blue feathers,
-- arm wings with blue tips (tip bone) and a second smaller leg-wing pair behind them (rel = "wing" plate, flaps with
-- the arms), a toothed dark snout, and a long thin tail ending in a diamond feather fan (a square plate turned 45).
local wing = {
	-- blue sheen bar along the arm wing
	{ "box", { 1.9, 0.26, 0.1 }, on = "wing", face = "top", uv = { 0.05, 0.5 }, sink = 0.05, color = "blue" },
	-- leg wing: smaller plate behind and a little below the arm wing
	{ "box", { 1.5, 0.1, 0.8 }, { -0.35, -0.12, 1.05 }, "base", rel = "wing", name = "legwing" },
	{ "box", { 1.2, 0.07, 0.24 }, { -0.1, 0.07, 0.15 }, "blue", rel = "legwing" },
}

local head = {
	-- toothed snout
	{ "box", { 0.44, 0.3, 0.6 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.1, color = "snout", mat = "smooth", name = "snout" },
	-- eyes: pale ring, black pupil, glint
	{ "box", { 0.24, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.66, 0.4 }, sink = 0.05, color = "eye", mat = "smooth", name = "ring", mirror = true },
	{ "box", { 0.13, 0.13, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.05, 0.05, 0.09 }, on = "pupil", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	-- small blue crest
	{ "box", { 0.14, 0.4, 0.5 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.1, color = "blue" },
}
for _, v in { 0.7, 0.3, -0.1 } do
	table.insert(head, { "box", { 0.07, 0.07, 0.13 }, on = "snout", face = "bottom", uv = { 0.7, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
end

local tail = {
	-- diamond feather fan at the tail end
	{ "box", { 1.1, 0.1, 1.1 }, { 0, 0, 1.75 }, "base", rel = "tail", rot = { 0, 45, 0 }, name = "fan" },
	{ "box", { 0.6, 0.07, 0.6 }, { 0, 0.07, 0 }, "blue", rel = "fan" },
	-- blue band halfway down the tail
	{ "box", { 0.38, 0.3, 0.3 }, { 0, 0, 0.2 }, "blue", rel = "tail" },
}

return {
	archetype = "Flyer",
	name = "Microraptor",
	scale = 0.85,
	palette = { base = "121626", blue = "2C4C96", snout = "3A3A44", eye = "C8DCF0", claw = "D6D0BE", black = "08080C", white = "F6F6F0" },
	body = { len = 2.0, w = 1.0, h = 0.9, float = 3.2, belly = { color = "snout", h = 0.35 } },
	head = { len = 0.9, w = 0.8, h = 0.74, up = 0.35 },
	wing = { span = 2.3, chord = 1.0, t = 0.14, at = 0.3, v = 0.5, color = "base", tip = { span = 1.6, chord = 0.8, back = 0.35, color = "blue" } },
	tail = { len = 3.4, w = 0.24, t = 0.18, up = 0.1 },
	feet = { len = 0.45, t = 0.14, color = "snout", at = 0.7 },
	add = { Head = head, Wing = wing, Tail = tail },
}
