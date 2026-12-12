-- Nutria (v1, 2026-11-27, Opus batch): Quadruped template. Big water rodent: low dark brown shaggy body on short
-- legs, a blunt square muzzle with a white whisker patch and big orange front teeth, small ears, and a long thin
-- round tail.
local head = {
	-- white whisker patch on the muzzle front, nose on it
	{ "box", { 0.9, 0.5, 0.12 }, on = "muzzle", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "white", mat = "smooth", name = "patch" },
	{ "box", { 0.4, 0.22, 0.1 }, on = "patch", face = "front", uv = { 0, 0.5 }, sink = 0.04, color = "nose", mat = "smooth" },
	-- orange incisors hanging below the muzzle front
	{ "box", { 0.3, 0.42, 0.2 }, on = "muzzle", face = "front", uv = { 0, -1.0 }, sink = 0.12, color = "tooth", mat = "smooth" },
	-- eyes high on the skull sides: pale patch then pupil
	{ "box", { 0.28, 0.26, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.4 }, sink = 0.06, color = "pale", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.16, 0.16, 0.1 }, on = "eye", face = "right", uv = { 0.3, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- small round ears
	{ "box", { 0.3, 0.26, 0.28 }, on = "skull", face = "top", uv = { 0.68, -0.55 }, sink = 0.1, color = "dark", mirror = true },
}

-- shaggy back: staggered fur tufts on top
local body = {
	{ "box", { 1.3, 1.0, 0.3 }, on = "body", face = "top", uv = { 0.1, 0.3 }, sink = 0.1, color = "dark" },
	{ "box", { 1.1, 0.9, 0.34 }, on = "body", face = "top", uv = { -0.1, -0.05 }, sink = 0.12, color = "dark" },
	{ "box", { 1.2, 0.9, 0.26 }, on = "body", face = "top", uv = { 0.05, -0.4 }, sink = 0.08, color = "dark" },
	{ "box", { 1.0, 2.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
}

return {
	archetype = "Quadruped",
	name = "Nutria",
	scale = 0.7,
	palette = { base = "4A3020", dark = "2C1C12", belly = "7A604A", white = "ECE8E0", pale = "E8DCC8", nose = "1A1210", black = "100C0A", tooth = "D8701C", hoof = "1A1410" },
	body = { len = 3.8, w = 1.9, h = 1.6, rump = true },
	leg = { len = 0.8, thick = 0.5, depth = 0.6, out = 0.06, hoofH = 0.15, hoof = "dark", hind = { thick = 1.1, depth = 1.2, lean = 5 } },
	neck = { len = 0.8, w = 1.3, d = 1.2, angle = 60, at = 0.2 },
	head = { w = 1.5, h = 1.25, len = 1.3, pitch = 5, up = 0.2, fwd = 0.3, muzzle = { w = 1.1, h = 0.85, len = 0.6, v = -0.15, sink = 0.2 } },
	tail = { len = 3.2, thick = 0.24, angle = 80, at = 0.3, color = "dark" },
	add = { Body = body, Head = head },
}
