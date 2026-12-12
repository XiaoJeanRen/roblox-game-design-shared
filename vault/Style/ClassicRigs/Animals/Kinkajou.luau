-- Kinkajou (v1, 2026-11-27, Opus batch): Quadruped template. Small golden-brown tree mammal: a round head with
-- small round ears and big dark eyes, short muzzle, low long body on short legs, and a very long thick tail that
-- curls down at the tip.
local head = {
	-- dark nose
	{ "box", { 0.32, 0.22, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.05, color = "nose", mat = "smooth" },
	-- big dark eyes on the face front with a glint
	{ "box", { 0.36, 0.36, 0.12 }, on = "skull", face = "front", uv = { 0.5, 0.35 }, sink = 0.06, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.35, 0.35 }, sink = 0.03, color = "pale", mat = "smooth", mirror = true },
	-- small round ears low on the skull sides-top
	{ "box", { 0.34, 0.3, 0.32 }, on = "skull", face = "top", uv = { 0.72, -0.3 }, sink = 0.1, color = "dark", name = "ear", mirror = true },
	{ "box", { 0.2, 0.16, 0.12 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "belly", mirror = true },
}

local body = {
	{ "box", { 0.8, 2.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
	{ "box", { 0.5, 2.4, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
}

-- curl at the tail tip: face "bottom" is the far end on a level tail
local tail = {
	{ "box", { 0.8, 1.0, 0.8 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "dark", name = "curl" },
	{ "box", { 0.7, 0.7, 0.9 }, on = "curl", face = "front", uv = { 0, 0.25 }, sink = 0.15, color = "dark", name = "curl2" },
}

return {
	archetype = "Quadruped",
	name = "Kinkajou",
	scale = 0.6,
	palette = { base = "7A4C1E", dark = "5A3816", belly = "B08048", pale = "F4EEE0", nose = "201410", black = "120C08", hoof = "2A1A10" },
	body = { len = 3.4, w = 1.5, h = 1.4 },
	leg = { len = 0.9, thick = 0.5, depth = 0.55, out = 0.05, hoofH = 0.15, hoof = "dark", hind = { thick = 1.05, depth = 1.1, lean = 5 } },
	neck = { len = 0.8, w = 1.0, d = 1.0, angle = 50, at = 0.25 },
	head = { w = 1.7, h = 1.5, len = 1.4, pitch = 0, up = 0.2, fwd = 0.25, muzzle = { w = 0.7, h = 0.55, len = 0.5, v = -0.3, sink = 0.2 } },
	tail = { len = 4.2, thick = 0.72, angle = 88, at = 0.3 },
	add = { Body = body, Head = head, Tail = tail },
}
