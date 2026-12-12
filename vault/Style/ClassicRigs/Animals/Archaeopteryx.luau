-- Archaeopteryx (v1, 2026-11-27): Flyer template. First bird: black feathered wings with rust tips and a rust bar,
-- three small pale claws on the front edge at the bend, a toothed grey-brown snout instead of a beak, and a long
-- bony tail with alternating black / rust feathers down both sides.
local tail = {}
for i = 0, 5 do
	local z = -0.85 + i * 0.46
	local c = (i % 2 == 0) and "rust" or "base"
	table.insert(tail, { "box", { 0.5, 0.09, 0.44 }, { 0.36, 0, z }, c, rel = "tail" })
	table.insert(tail, { "box", { 0.5, 0.09, 0.44 }, { -0.36, 0, z }, c, rel = "tail" })
end

local wing = {
	-- rust bar along the upper wing
	{ "box", { 2.1, 0.3, 0.1 }, on = "wing", face = "top", uv = { 0.05, 0.55 }, sink = 0.05, color = "rust" },
}
-- three small claws on the front edge at the bend
for i, u in { 0.62, 0.74, 0.86 } do
	table.insert(wing, { "box", { 0.1, 0.1, 0.24 }, on = "wing", face = "front", uv = { u, 0 }, sink = 0.05, color = "claw", mat = "smooth" })
end

local head = {
	-- toothed snout
	{ "box", { 0.5, 0.34, 0.7 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.1, color = "skin", mat = "smooth", name = "snout" },
	-- eyes: amber ring, black pupil, glint
	{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.66, 0.4 }, sink = 0.05, color = "amber", mat = "smooth", name = "ring", mirror = true },
	{ "box", { 0.15, 0.15, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.06, 0.06, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	-- rust cap on the skull top
	{ "box", { 0.6, 0.6, 0.14 }, on = "skull", face = "top", uv = { 0, 0 }, sink = 0.07, color = "rust" },
}
-- teeth under the snout
for _, v in { 0.75, 0.35, -0.05 } do
	table.insert(head, { "box", { 0.08, 0.08, 0.14 }, on = "snout", face = "bottom", uv = { 0.7, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
end

return {
	archetype = "Flyer",
	name = "Archaeopteryx",
	scale = 0.85,
	palette = { base = "231C1A", rust = "A4441C", skin = "6E5C4C", amber = "E0A030", claw = "E6DEC6", black = "0E0C0C", white = "FAF6EE" },
	body = { len = 2.2, w = 1.2, h = 1.1, float = 3.2, belly = { color = "rust", h = 0.4 } },
	head = { len = 1.0, w = 0.9, h = 0.8, up = 0.35 },
	wing = { span = 2.6, chord = 1.2, t = 0.14, at = 0.35, v = 0.4, color = "base", tip = { span = 1.8, chord = 1.0, back = 0.4, color = "rust" } },
	tail = { len = 3.0, w = 0.3, t = 0.22, up = 0.2 },
	feet = { len = 0.4, t = 0.14, color = "skin", at = 0.6 },
	add = { Head = head, Wing = wing, Tail = tail },
}
