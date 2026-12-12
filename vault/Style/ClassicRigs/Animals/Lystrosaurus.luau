-- Lystrosaurus (v1, 2026-11-27, Opus batch): Quadruped template, no knees. Squat pig-sized dicynodont: wide
-- barrel body, short sprawled legs set out from the sides, low head on a very short neck with a short blunt smooth
-- turtle beak and two short ivory tusks pointing down, stub tail, dull pinkish-tan skin with brown blotches.
local body = {}
for _, uv in { { 0.45, 0.3 }, { -0.1, 0.45 }, { -0.55, 0.1 }, { 0.15, -0.3 }, { -0.5, -0.4 } } do
	table.insert(body, { "box", { 0.55, 0.4, 0.14 }, on = "body", face = "right", uv = uv, sink = 0.07, color = "blotch", mirror = true })
end
for _, uv in { { 0.5, 0.3 }, { -0.3, -0.1 }, { 0.1, -0.6 } } do
	table.insert(body, { "box", { 0.5, 0.45, 0.14 }, on = "body", face = "top", uv = uv, sink = 0.07, color = "blotch" })
end

return {
	archetype = "Quadruped",
	name = "Lystrosaurus",
	scale = 0.9,
	palette = { base = "8A6655", blotch = "4E3426", beak = "4A3E34", tusk = "D6CAAE", black = "120E0A", white = "FFFFFF", hoof = "4A3A30" },
	body = { len = 3.3, w = 2.5, h = 1.8 },
	leg = { len = 0.8, thick = 0.75, depth = 0.85, hoofH = 0.3, out = 0.35, inset = 0.25 },
	neck = { len = 0.9, w = 1.5, d = 1.4, angle = 80, at = 0.15 },
	head = { w = 1.7, h = 1.4, len = 1.3, pitch = 10, up = 0.2, fwd = 0.3 },
	tail = { len = 0.55, thick = 0.5, angle = 60, at = 0.3 },
	add = {
		Body = body,
		Head = {
			-- short blunt smooth beak on the lower skull front, tusks hanging from its bottom
			{ "box", { 1.1, 0.75, 0.55 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" },
			{ "box", { 0.8, 0.3, 0.25 }, on = "beak", face = "bottom", uv = { 0, 0.45 }, sink = 0.05, color = "beak", mat = "smooth" },
			{ "box", { 0.26, 0.26, 0.6 }, on = "skull", face = "bottom", uv = { 0.72, 0.75 }, sink = 0.1, color = "tusk", mat = "smooth", mirror = true },
			-- eyes high on the skull front
			{ "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.6 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.4, 0.35, 0.14 }, on = "skull", face = "top", uv = { 0.3, -0.4 }, sink = 0.07, color = "blotch" },
		},
	},
}
