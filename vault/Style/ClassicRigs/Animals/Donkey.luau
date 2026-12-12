-- Donkey (v1, 2026-11-27, Opus batch): Quadruped template with knees. Grey-brown donkey: very long upright ears
-- with pale insides and dark tips, big long nose-down head with a pale muzzle and eye rings, short upright dark
-- mane, the dark "cross" (stripe along the back + bar over the shoulders), pale belly, thin tail with a dark tuft.
return {
	archetype = "Quadruped",
	name = "Donkey",
	scale = 0.9,
	palette = { base = "6E5E4E", pale = "E8E0D2", dark = "2A221C", black = "120E0B", white = "FFFFFF", nose = "3A302A", hoof = "2E2722" },
	body = { len = 3.8, w = 1.8, h = 1.8 },
	leg = { len = 2.0, thick = 0.62, knee = true, hoofH = 0.4, hind = { thick = 1.05, depth = 1.25, lean = 10 } },
	neck = { len = 1.8, w = 1.0, d = 1.3, angle = 35, at = 0.3 },
	head = { w = 1.25, h = 1.3, len = 1.8, pitch = 35, up = 0.15, fwd = 0.3, muzzle = { w = 1.05, h = 1.0, len = 0.7, v = -0.2, sink = 0.3, color = "pale" } },
	tail = { len = 1.6, thick = 0.25, angle = 20, at = 0.3, tuft = { thick = 0.45, len = 0.6, color = "dark" } },
	add = {
		Body = {
			-- the cross: stripe along the back and a bar over the shoulders, running down the sides
			{ "box", { 0.3, 3.6, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
			{ "box", { 1.5, 0.36, 0.18 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.09, color = "dark" },
			{ "box", { 0.36, 0.8, 0.14 }, on = "body", face = "right", uv = { 0.5, 0.55 }, sink = 0.07, color = "dark", mirror = true },
			-- pale belly
			{ "box", { 1.3, 3.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
		},
		Neck = {
			-- short upright dark mane along the back of the neck
			{ "box", { 0.4, 1.5, 0.4 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.1, color = "dark" },
		},
		Head = {
			{ "box", { 0.2, 0.26, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.3 }, color = "nose", mat = "smooth", mirror = true },
			{ "box", { 0.6, 0.08, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.0, color = "nose", mat = "smooth" },
			-- eyes with pale rings, on the upper sides of the face
			{ "box", { 0.34, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.62 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.4, 0.1, 0.12 }, on = "skull", face = "front", uv = { 0.62, 0.9 }, sink = 0.05, color = "pale", mirror = true },
			-- forelock
			{ "box", { 0.5, 0.5, 0.25 }, on = "skull", face = "top", uv = { 0, 0.55 }, sink = 0.08, color = "dark" },
			-- very long upright ears: pale inside, dark tip
			{ "box", { 0.34, 0.24, 1.6 }, on = "skull", face = "top", uv = { 0.7, -0.15 }, sink = 0.15, rot = { 0, 0, -16 }, color = "base", name = "ear", mirror = true },
			{ "box", { 0.2, 1.0, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.02, color = "pale", mirror = true },
			{ "box", { 0.4, 0.3, 0.3 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.15, color = "dark", mirror = true },
		},
	},
}
