-- Fossa (v1, 2026-11-27, Opus batch): Quadruped template. Slim low-slung Madagascar hunter, half cat, half
-- mongoose: a long low body on short legs, a small head with round ears and a short muzzle, and a thick tail as
-- long as the body. Differs from Cougar (tall legs, big head) and Mongoose (small, pointed snout, tapering tail)
-- by the stretched low body, the very long even tail and the round ears.
local head = {
	{ "box", { 0.3, 0.2, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.3, 0.08, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.05, color = "black", mat = "smooth" },
	-- amber eyes with slit pupils
	{ "box", { 0.26, 0.24, 0.12 }, on = "skull", face = "front", uv = { 0.5, 0.5 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.2, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	-- round ears on the skull top, pale inside
	{ "box", { 0.46, 0.18, 0.42 }, on = "skull", face = "top", uv = { 0.56, -0.3 }, sink = 0.06, color = "base", name = "ear", mirror = true },
	{ "box", { 0.24, 0.2, 0.06 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.03, color = "inner", mirror = true },
	-- paler chin and cheeks
	{ "box", { 0.44, 0.3, 0.12 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.06, color = "belly" },
}

local body = {
	{ "box", { 0.8, 3.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
	-- darker back line
	{ "box", { 0.5, 3.8, 0.12 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.06, color = "dark" },
}

return {
	archetype = "Quadruped",
	name = "Fossa",
	scale = 0.75,
	palette = { base = "56301A", dark = "34190C", belly = "A07A56", inner = "C89A80", eye = "C89030", black = "120C08", hoof = "2A1A10" },
	body = { len = 4.6, w = 1.3, h = 1.25 },
	leg = { len = 0.95, thick = 0.44, depth = 0.5, hoofH = 0.26, out = 0.08, inset = 0.25, hind = { thick = 1.05, depth = 1.15, lean = 0 } },
	neck = { len = 1.0, w = 0.85, d = 0.9, angle = 55, at = 0.25 },
	head = { w = 1.05, h = 0.9, len = 0.9, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 0.62, h = 0.48, len = 0.45, v = -0.3, sink = 0.3 } },
	tail = { len = 4.3, thick = 0.42, angle = 74, at = 0.3, color = "base", tuft = { thick = 0.48, len = 0.5, color = "dark" } },
	add = { Body = body, Head = head },
}
