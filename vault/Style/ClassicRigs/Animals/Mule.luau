-- Mule (v1, 2026-11-27, Opus batch): Quadruped template with knees. Horse build (taller, longer legs and body
-- than the Donkey) with long ears (shorter than a donkey's), warm grey-brown coat, pale muzzle, eye rings and belly,
-- short upright dark mane, horse-like tail with a long dark switch, no back cross.
return {
	archetype = "Quadruped",
	name = "Mule",
	scale = 0.9,
	palette = { base = "584838", pale = "D8CCB8", dark = "221A14", black = "100C0A", white = "FFFFFF", nose = "3A2E26", hoof = "2A231E" },
	body = { len = 4.5, w = 1.9, h = 2.0 },
	leg = { len = 2.5, thick = 0.66, knee = true, hoofH = 0.45, hind = { thick = 1.1, depth = 1.3, lean = 10 } },
	neck = { len = 2.0, w = 1.1, d = 1.4, angle = 32, at = 0.3 },
	head = { w = 1.3, h = 1.35, len = 2.0, pitch = 35, up = 0.15, fwd = 0.3, muzzle = { w = 1.1, h = 1.05, len = 0.75, v = -0.2, sink = 0.3, color = "pale" } },
	tail = { len = 1.5, thick = 0.32, angle = 20, at = 0.3, tuft = { thick = 0.55, len = 1.3, color = "dark" } },
	add = {
		Body = {
			-- pale belly
			{ "box", { 1.4, 3.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
		},
		Neck = {
			-- short upright dark mane (stands like a brush)
			{ "box", { 0.36, 1.7, 0.5 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.1, color = "dark" },
		},
		Head = {
			{ "box", { 0.2, 0.26, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.3 }, color = "nose", mat = "smooth", mirror = true },
			{ "box", { 0.6, 0.08, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.0, color = "nose", mat = "smooth" },
			-- pale eye patches with dark eyes
			{ "box", { 0.46, 0.46, 0.08 }, on = "skull", face = "front", uv = { 0.6, 0.6 }, sink = 0.02, color = "pale", name = "ring", mirror = true },
			{ "box", { 0.3, 0.32, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			-- long ears (shorter than the donkey's), pale inside
			{ "box", { 0.34, 0.26, 1.2 }, on = "skull", face = "top", uv = { 0.65, -0.15 }, sink = 0.15, rot = { 0, 0, -14 }, color = "base", name = "ear", mirror = true },
			{ "box", { 0.2, 0.7, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.02, color = "pale", mirror = true },
		},
	},
}
