-- Paraceratherium (v1, 2026-11-27, Opus batch): Quadruped template. Giant hornless rhino relative: very tall
-- pillar legs, long thick neck held high, small head with a short upper lip, grey-brown with a darker back.
return {
	archetype = "Quadruped",
	name = "Paraceratherium",
	scale = 1.0,
	palette = { base = "4E443A", dark = "2E2822", pale = "7A6E60", black = "120D0A", white = "F2ECE0", hoof = "2A2018" },
	body = { len = 4.6, w = 2.3, h = 2.2 },
	leg = { len = 3.6, thick = 0.85, depth = 0.95, color = "base", hoofH = 0.4, hoofColor = "hoof", hind = { thick = 1.05, depth = 1.15, lean = 0 } },
	neck = { len = 3.0, w = 1.25, d = 1.35, angle = 55, at = 0.25 },
	head = { w = 1.05, h = 0.95, len = 1.4, pitch = 30, up = 0.2, fwd = 0.25, color = "base", muzzle = { w = 0.8, h = 0.65, len = 0.6, v = -0.2, sink = 0.3 } },
	tail = { len = 1.0, thick = 0.22, angle = 15, at = 0.3, tuft = { thick = 0.34, len = 0.35, color = "dark" } },
	add = {
		Body = {
			-- darker saddle across the back
			{ "box", { 1.9, 3.6, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
		},
		Head = {
			-- short prehensile upper lip
			{ "box", { 0.6, 0.3, 0.2 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "dark", mat = "smooth" },
			-- eyes: pale patch then pupil
			{ "box", { 0.3, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.25, 0.25 }, color = "pale", name = "patch", mirror = true },
			{ "box", { 0.18, 0.2, 0.12 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- small round ears
			{ "box", { 0.3, 0.3, 0.42 }, on = "skull", face = "top", uv = { 0.38, -0.35 }, sink = 0.1, color = "dark", mirror = true },
		},
	},
}
