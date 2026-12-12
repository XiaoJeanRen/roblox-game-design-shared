-- Gerenuk (v1, 2026-11-27, Opus batch): Quadruped template. Very slim antelope: long thin legs, extremely long
-- thin neck held up, small head with big ears and short back-curved horns, red-brown back, pale belly side band.
return {
	archetype = "Quadruped",
	name = "Gerenuk",
	scale = 0.9,
	palette = { base = "6E3A20", pale = "D8C4A0", black = "120D0A", white = "F2ECE0", hoof = "2A2018", horn = "2E2620" },
	body = { len = 3.2, w = 1.2, h = 1.3 },
	leg = { len = 2.8, thick = 0.4, depth = 0.45, color = "pale", hoofH = 0.3, hind = { thick = 0.5, depth = 0.6, lean = 0 } },
	neck = { len = 3.0, w = 0.55, d = 0.6, angle = 60, at = 0.25 },
	head = { w = 0.8, h = 0.75, len = 1.1, pitch = 30, up = 0.2, fwd = 0.2, color = "base", muzzle = { w = 0.55, h = 0.45, len = 0.5, v = -0.2, sink = 0.25 } },
	tail = { len = 0.7, thick = 0.16, angle = 20, at = 0.3, tuft = { thick = 0.26, len = 0.25, color = "black" } },
	add = {
		Body = {
			-- pale lower band along both sides
			{ "box", { 2.6, 0.35, 0.14 }, on = "body", face = "right", uv = { 0, -0.6 }, sink = 0.07, color = "pale", mirror = true },
		},
		Head = {
			{ "box", { 0.35, 0.22, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
			-- eyes: pale ring then pupil
			{ "box", { 0.26, 0.28, 0.1 }, on = "skull", face = "right", uv = { 0.25, 0.25 }, color = "white", name = "ring", mirror = true },
			{ "box", { 0.16, 0.18, 0.12 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- big ears out to the sides
			{ "box", { 0.22, 0.75, 0.85 }, on = "skull", face = "right", uv = { -0.4, 0.6 }, sink = 0.1, rot = { 0, 0, 35 }, color = "base", name = "ear", mirror = true },
			{ "box", { 0.45, 0.5, 0.12 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.06, color = "pale", mirror = true },
			-- short horns leaning back
			{ "box", { 0.16, 0.16, 0.6 }, on = "skull", face = "top", uv = { 0.2, -0.1 }, sink = 0.05, rot = { -30, 0, 0 }, color = "horn", mat = "smooth", mirror = true },
		},
	},
}
