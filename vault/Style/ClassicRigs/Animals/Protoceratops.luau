-- Protoceratops (v1, 2026-11-27, Opus batch): Quadruped template. Sheep-sized horn-less ceratopsian: stocky legs,
-- big head with a hooked dark parrot beak, a broad bony neck frill swept back over the neck (darker rim), no horns,
-- sandy tan with brown back bands and a pale belly, thick stepped tail.
local head = {
	-- broad frill: wide plate on the back of the skull top, leaning back, darker rim behind it
	{ "box", { 3.5, 0.4, 1.6 }, on = "skull", face = "top", uv = { 0, -0.7 }, sink = 0.3, rot = { 40, 0, 0 }, color = "base", name = "frill" },
	{ "box", { 3.8, 1.8, 0.18 }, on = "frill", face = "back", uv = { 0, 0.05 }, sink = 0.07, color = "rim", name = "rim" },
	-- parrot beak: smooth box on the muzzle front plus a hook hanging down
	{ "box", { 0.9, 0.7, 0.45 }, on = "muzzle", face = "front", uv = { 0, -0.05 }, sink = 0.1, color = "beak", mat = "smooth", name = "beak" },
	{ "box", { 0.6, 0.4, 0.35 }, on = "beak", face = "bottom", uv = { 0, 0.4 }, sink = 0.08, color = "beak", mat = "smooth" },
	-- eyes on the skull sides: pale patch then pupil
	{ "box", { 0.5, 0.5, 0.1 }, on = "skull", face = "right", uv = { -0.1, 0.2 }, color = "belly", name = "eyepatch", mirror = true },
	{ "box", { 0.3, 0.3, 0.12 }, on = "eyepatch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- small cheek bumps (no horns)
	{ "box", { 0.3, 0.3, 0.25 }, on = "skull", face = "right", uv = { 0.3, -0.5 }, sink = 0.05, color = "rim", mirror = true },
}
-- spots on the frill front
for _, p in { { -0.5, 0.3 }, { 0.5, 0.3 } } do
	table.insert(head, { "box", { 0.4, 0.4, 0.12 }, on = "frill", face = "front", uv = p, sink = 0.06, color = "band" })
end

-- brown bands across the back (v = forward on a top face)
local body = {
	{ "box", { 1.6, 2.9, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
}
for _, v in { 0.5, 0.0, -0.5 } do
	table.insert(body, { "box", { 1.7, 0.35, 0.14 }, on = "body", face = "top", uv = { 0, v }, sink = 0.07, color = "band" })
end

local tail = {
	{ "box", { 0.6, 0.6, 1.0 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.12, color = "base", name = "t2" },
	{ "box", { 0.36, 0.36, 0.7 }, on = "t2", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "base" },
	{ "box", { 0.4, 0.3, 0.12 }, on = "tail", face = "back", uv = { 0, 0 }, sink = 0.06, color = "band" },
}

return {
	archetype = "Quadruped",
	name = "Protoceratops",
	scale = 0.8,
	palette = { base = "8C6A3E", band = "5A3E22", belly = "D2C09A", rim = "6E4A2A", beak = "2B2620", black = "120F0D", white = "FFFFFF", hoof = "4A3826" },
	body = { len = 3.6, w = 2.2, h = 1.9 },
	leg = { len = 1.1, thick = 0.8, depth = 0.9, hoofH = 0.3 },
	neck = { len = 0.8, w = 1.5, d = 1.3, angle = 80, at = 0.05 },
	head = { w = 1.8, h = 1.6, len = 1.7, pitch = 10, up = 0.2, fwd = 0.35, muzzle = { w = 1.1, h = 0.9, len = 0.7, v = -0.2, sink = 0.25 } },
	tail = { len = 1.4, thick = 0.85, angle = 82, at = 0.3 },
	add = { Body = body, Head = head, Tail = tail },
}
