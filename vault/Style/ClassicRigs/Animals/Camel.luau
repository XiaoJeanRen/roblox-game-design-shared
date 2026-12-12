-- Camel (v1, 2026-11-27, Opus batch): Quadruped template with knees. Bactrian camel: sandy body with two humps
-- (extra body blocks with darker shaggy tops), long forward-leaning neck with a dark throat fringe, long head with a
-- big soft muzzle and nostril slits, small ears, long knee legs with wide dark foot pads, thin tail with a dark tuft.
return {
	archetype = "Quadruped",
	name = "Camel",
	scale = 1.0,
	palette = { base = "B5844A", dark = "6E4521", pad = "4A3220", black = "120D0A", white = "FFFFFF", hoof = "4A3220", lip = "A87A42" },
	body = { len = 4.2, w = 2.2, h = 2.0 },
	leg = { len = 3.3, thick = 0.75, knee = true, kneeAt = 0.5, hoofH = 0.35, hind = { thick = 1.1, depth = 1.3, lean = 10 } },
	neck = { len = 3.0, w = 1.1, d = 1.3, angle = 48, at = 0.15 },
	head = { w = 1.3, h = 1.2, len = 1.7, pitch = 12, up = 0.2, fwd = 0.3, muzzle = { w = 1.15, h = 1.0, len = 0.9, v = -0.15, sink = 0.3, color = "lip" } },
	tail = { len = 1.6, thick = 0.28, angle = 15, at = 0.3, tuft = { thick = 0.5, len = 0.55, color = "dark" } },
	add = {
		Body = {
			-- two humps, each with a darker shaggy top
			{ "box", { 1.6, 1.1, 1.5 }, on = "body", face = "top", uv = { 0, 0.45 }, sink = 0.1, color = "base", name = "hump1" },
			{ "box", { 1.0, 0.8, 0.5 }, on = "hump1", face = "top", uv = { 0, 0 }, sink = 0.1, color = "dark" },
			{ "box", { 1.5, 1.1, 1.3 }, on = "body", face = "top", uv = { 0, -0.35 }, sink = 0.1, color = "base", name = "hump2" },
			{ "box", { 1.0, 0.8, 0.5 }, on = "hump2", face = "top", uv = { 0, 0 }, sink = 0.1, color = "dark" },
		},
		Neck = {
			-- dark fringe under the throat
			{ "box", { 0.8, 1.6, 0.3 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "dark" },
		},
		Head = {
			{ "box", { 0.16, 0.3, 0.08 }, on = "muzzle", face = "front", uv = { 0.45, 0.45 }, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.8, 0.1, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, color = "dark", mat = "smooth" },
			{ "box", { 0.36, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- heavy brow over the eyes
			{ "box", { 0.5, 0.14, 0.2 }, on = "skull", face = "front", uv = { 0.56, 0.85 }, sink = 0.05, color = "dark", mirror = true },
			-- small ears at the back of the skull, dark tuft on top
			{ "box", { 0.4, 0.35, 0.45 }, on = "skull", face = "top", uv = { 0.65, -0.6 }, sink = 0.1, color = "base", mirror = true },
			{ "box", { 0.7, 0.6, 0.4 }, on = "skull", face = "top", uv = { 0, -0.3 }, sink = 0.16, color = "dark" },
		},
	},
}
