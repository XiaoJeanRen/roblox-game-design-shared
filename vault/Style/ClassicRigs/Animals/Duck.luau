-- Duck (v1, 2026-11-27): Biped template. Mallard drake: low leaning body, short neck, green head, flat wide bill,
-- white neck ring, brown chest, wings as side plates, short upturned tail, webbed orange feet.
return {
	archetype = "Biped",
	name = "Duck",
	scale = 0.9,
	palette = { base = "857565", wing = "5A4E44", green = "1F6E45", ring = "F5F5F0", chest = "6B3A26", bill = "F2C230", orange = "F28A24", black = "14161C", white = "FFFFFF", tail = "2A2A30" },
	body = { w = 2.4, h = 3.4, d = 2.0, lean = 82, hipAt = 0.42 },
	leg = { len = 1.7, thick = 0.4, x = 0.6, footLen = 1.2, footH = 0.2, color = "orange" },
	neck = { len = 1.7, w = 1.1, d = 1.1, angle = 12, rise = 0.25, color = "green" },
	head = { w = 1.5, h = 1.35, len = 1.6, fwd = 0.15, color = "green" },
	arm = { len = 2.2, thick = 0.3, depth = 1.4, at = 0.58, angle = -80, color = "wing" },
	tail = { len = 1.3, w = 1.2, t = 0.35, angle = 112, rise = 0.6, color = "tail" },
	add = {
		Body = {
			{ "box", { 2.0, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.55 }, sink = 0.07, color = "chest" },
			{ "box", { 2.0, 1.6, 0.14 }, on = "body", face = "top", uv = { 0, -0.1 }, sink = 0.07, color = "chest" },
		},
		Neck = {
			{ "box", { 1.2, 0.22, 1.2 }, on = "neck", face = "front", uv = { 0, -0.15 }, sink = 1.15, color = "ring" },
		},
		Head = {
			{ "box", { 0.3, 0.34, 0.08 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 1.1, 0.32, 1.1 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.25, color = "bill", mat = "smooth", name = "bill" },
			{ "box", { 0.28, 0.12, 0.06 }, on = "bill", face = "top", uv = { 0, 0.75 }, color = "black", mat = "smooth" },
		},
		Leg = {
			{ "box", { 0.95, 1.0, 0.1 }, on = "foot", face = "top", uv = { 0, 0.1 }, sink = 0.05, color = "orange" },
		},
		Tail = {
			{ "box", { 0.5, 0.5, 0.3 }, on = "tail", face = "back", uv = { 0, 0.7 }, sink = 0.15, color = "tail" },
		},
	},
}
