-- Cougar (v1, 2026-11-27, Opus batch): Quadruped template. A long, low, plain tawny big cat with no spots: small
-- round head with short rounded ears (dark backs), pale cream muzzle, chin and belly, dark whisker patches beside
-- the muzzle, amber eyes, and a very long thick tail hanging in a low curve with a dark brown tip.
local paw = { { "box", { 1.0, 0.36, 1.12 }, { 0, -0.02, -0.1 }, "base", rel = "hoof" } }

return {
	archetype = "Quadruped",
	name = "Cougar",
	scale = 0.9,
	palette = { base = "9C6636", cream = "E8D4B2", dark = "4A2E1A", black = "141010", nose = "C27E72", eye = "D49A2A", hoof = "9C6636", white = "FFFFFF" },
	body = { len = 4.0, w = 1.8, h = 1.55 },
	leg = { len = 1.75, thick = 0.74, depth = 0.8, hoofH = 0.4, inset = 0.15 },
	neck = { len = 1.1, w = 1.25, d = 1.2, angle = 40, at = 0.25 },
	head = { w = 1.5, h = 1.35, len = 1.35, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.9, h = 0.62, len = 0.5, v = -0.45, sink = 0.25, color = "cream" } },
	tail = { len = 3.0, thick = 0.46, angle = 50, at = 0.3, tuft = { thick = 0.54, len = 0.6, color = "dark" } },
	add = {
		Body = {
			{ "box", { 1.2, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "cream" },
		},
		Neck = {
			-- pale throat
			{ "box", { 0.8, 0.7, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "cream" },
		},
		Head = {
			{ "box", { 0.34, 0.24, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "nose", mat = "smooth" },
			{ "box", { 0.09, 0.22, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.3 }, sink = 0.03, color = "dark", mat = "smooth" },
			-- dark whisker patches on the muzzle sides
			{ "box", { 0.3, 0.3, 0.12 }, on = "muzzle", face = "front", uv = { 0.68, -0.05 }, sink = 0.06, color = "dark", mirror = true },
			-- amber eyes with black slit pupils, pale patch under each
			{ "box", { 0.36, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.3 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.27, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "front", uv = { -0.3, 0.6 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.36, 0.14, 0.12 }, on = "skull", face = "front", uv = { 0.5, -0.12 }, sink = 0.06, color = "cream", mirror = true },
			-- short rounded ears set wide, dark backs
			{ "box", { 0.42, 0.26, 0.4 }, on = "skull", face = "top", uv = { 0.6, -0.35 }, sink = 0.08, color = "base", name = "ear", mirror = true },
			{ "box", { 0.3, 0.3, 0.12 }, on = "ear", face = "back", uv = { 0, 0 }, sink = 0.06, color = "dark", mirror = true },
			{ "box", { 0.24, 0.2, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.03, color = "nose", mirror = true },
		},
		LegF = paw,
		LegB = paw,
	},
}
