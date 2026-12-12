-- Flounder (v1, 2026-11-27): Swimmer template, up-down swim (a flatfish undulates up and down). Lying flat: a wide
-- low body, both eyes raised on the top of the head (offset to one side), a fringe fin round both edges, sandy
-- brown with darker speckles, a pale underside (belly panel), a level tail fan.
local body = {
	-- fringe fins along both edges: a long thin plate and a second, shorter one standing out further (wavy edge)
	{ "box", { 3.2, 0.12, 0.5 }, on = "body", face = "right", uv = { 0, 0.3 }, sink = 0.05, color = "fin", name = "fringe", mirror = true },
	{ "box", { 2.0, 0.1, 0.32 }, on = "fringe", face = "right", uv = { 0.1, 0 }, sink = 0.05, color = "fin", mirror = true },
	-- rounded outline: cross boxes a little lower than the body so the top planes are not shared
	{ "box", { 3.5, 0.42, 2.6 }, { 0, -0.02, 0 }, "base", rel = "body" },
}
-- darker speckles on the back, scattered, two sizes and two depths
local specks = {
	{ { 0.5, 0.45 }, 0.5 }, { { -0.45, 0.3 }, 0.4 }, { { 0.1, -0.1 }, 0.55 }, { { -0.6, -0.4 }, 0.45 },
	{ { 0.55, -0.55 }, 0.35 }, { { -0.1, 0.7 }, 0.3 }, { { 0.25, 0.25 }, 0.25 }, { { -0.3, -0.75 }, 0.3 },
}
for i, s in specks do
	local deep = (i % 2 == 0)
	table.insert(body, { "box", { s[2], s[2], deep and 0.15 or 0.14 }, on = "body", face = "top", uv = s[1],
		sink = deep and 0.08 or 0.07, color = (i % 3 == 0) and "light" or "speck" })
end
local head = {
	-- both eyes on the top, raised, offset to the right side
	{ "box", { 0.38, 0.38, 0.34 }, on = "skull", face = "top", uv = { 0.15, 0.1 }, sink = 0.05, color = "eyeball", mat = "smooth", name = "eye1" },
	{ "box", { 0.38, 0.38, 0.3 }, on = "skull", face = "top", uv = { 0.6, -0.35 }, sink = 0.05, color = "eyeball", mat = "smooth", name = "eye2" },
	{ "box", { 0.2, 0.2, 0.09 }, on = "eye1", face = "top", uv = { 0, 0.2 }, color = "black", mat = "smooth" },
	{ "box", { 0.2, 0.2, 0.09 }, on = "eye2", face = "top", uv = { 0, 0.2 }, color = "black", mat = "smooth" },
	-- small crooked mouth
	{ "box", { 0.5, 0.1, 0.09 }, on = "skull", face = "front", uv = { -0.3, 0 }, color = "black", mat = "smooth" },
	{ "box", { 0.4, 0.4, 0.14 }, on = "skull", face = "top", uv = { -0.5, -0.4 }, sink = 0.07, color = "speck" },
}
local tail = {
	{ "box", { 0.4, 0.4, 0.14 }, on = "tail", face = "top", uv = { 0.3, 0 }, sink = 0.07, color = "speck" },
}
return {
	archetype = "Swimmer",
	name = "Flounder",
	swim = "updown",
	scale = 0.85,
	palette = { base = "7E6040", speck = "3A2A18", light = "B39463", fin = "5E4529", eyeball = "E8D9A8", black = "0E0B08", belly = "EEE6D2" },
	body = { len = 3.4, w = 3.0, h = 0.5, float = 0.5, belly = { color = "belly", h = 0.4 } },
	head = { len = 1.1, w = 2.0, h = 0.44, up = 0.0 },
	tail = { len = 0.8, w = 1.0, h = 0.36 },
	fluke = { span = 2.0, len = 1.0, t = 0.12, fork = 0, level = true, color = "fin" },
	fin = { len = 0.7, w = 0.5, t = 0.1, at = 0.12, v = 0.2, droop = 0, sweep = 45, color = "fin" },
	add = { Body = body, Head = head, Tail = tail },
}
