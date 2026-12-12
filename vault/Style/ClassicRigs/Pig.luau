-- Pig (v1, 2026-11-26): Quadruped template. Fat body, very short legs, almost no neck, big level head.
return {
	archetype = "Quadruped",
	name = "Pig",
	scale = 0.8,
	palette = { base = "F6A9C4", dark = "E27AA3", snout = "EE8FB2", hoof = "8A4A5E", white = "FFFFFF", black = "14161C" },
	body = { len = 3.8, w = 2.8, h = 2.5 },
	leg = { len = 1.1, thick = 0.9, depth = 0.9, hoofH = 0.4 },
	neck = { len = 1.2, w = 2.2, d = 2.0, angle = 80, at = 0.05 },
	head = { w = 2.5, h = 2.2, len = 1.8, pitch = 4, up = 0.2, muzzle = { w = 1.2, h = 0.85, len = 0.7, color = "snout", v = -0.25 } },
	tail = { len = 0.9, thick = 0.3, angle = 70, color = "dark" },
	add = {
		Head = {
			{ "box", { 0.2, 0.34, 0.08 }, on = "muzzle", face = "front", uv = { 0.4, 0 }, color = "dark", mat = "smooth", mirror = true },
			{ "box", { 0.45, 0.55, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.35 }, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.28, 0.36, 0.08 }, on = "eye", face = "front", uv = { -0.25, -0.2 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.11, 0.11, 0.08 }, on = "pupil", face = "front", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.8, 0.8, 0.3 }, on = "skull", face = "top", uv = { 0.7, 0.35 }, sink = 0.15, rot = { 0, 0, 45 }, color = "dark", mirror = true },
		},
		Tail = {
			{ "box", { 0.3, 0.3, 0.5 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.1, rot = { 0, 0, 0 }, color = "dark" },
		},
	},
}
