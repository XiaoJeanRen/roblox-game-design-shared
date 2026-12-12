-- Babirusa (v1, 2026-11-27, Opus batch): Quadruped template. Hairless grey-pink wild pig on long thin legs with a
-- tall, short body and a long narrow tapering snout. Two pairs of tusks: the upper pair grows straight up through the
-- top of the snout and curls back toward the forehead; the lower pair comes out of the mouth sides and goes up.
-- Small eyes, small pointed ears, thin drooping tail with a small tuft. No mane, no warts (unlike Warthog / Boar).
local head = {
	-- snout disc and nostrils
	{ "box", { 0.62, 0.46, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.05, color = "snout", mat = "smooth", name = "disc" },
	{ "box", { 0.12, 0.14, 0.09 }, on = "disc", face = "front", uv = { 0.4, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- upper tusks: up through the snout top, then back toward the forehead, tip bending down
	{ "box", { 0.15, 0.15, 0.8 }, on = "muzzle", face = "top", uv = { 0.45, 0.15 }, sink = 0.1, color = "tusk", mat = "smooth", name = "utusk", mirror = true },
	{ "box", { 0.13, 0.15, 0.6 }, on = "utusk", face = "back", uv = { 0, 0.8 }, sink = 0.05, color = "tusk", mat = "smooth", name = "ucurl", mirror = true },
	{ "box", { 0.11, 0.11, 0.22 }, on = "ucurl", face = "bottom", uv = { 0, -0.75 }, sink = 0.04, color = "tusk", mat = "smooth", mirror = true },
	-- lower tusks: out of the mouth sides and up
	{ "box", { 0.16, 0.14, 0.2 }, on = "muzzle", face = "right", uv = { 0.2, -0.55 }, sink = 0.04, color = "tusk", mat = "smooth", name = "ltusk", mirror = true },
	{ "box", { 0.13, 0.13, 0.42 }, on = "ltusk", face = "top", uv = { 0.2, 0 }, sink = 0.05, color = "tusk", mat = "smooth", mirror = true },
	-- small dark eyes with a glint
	{ "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "front", uv = { 0.72, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
	-- small pointed ears
	{ "box", { 0.42, 0.16, 0.42 }, on = "skull", face = "top", uv = { 0.65, -0.5 }, sink = 0.21, rot = { 0, 0, 45 }, color = "dark", mirror = true },
}

return {
	archetype = "Quadruped",
	name = "Babirusa",
	scale = 0.9,
	palette = { base = "94786E", dark = "5E4842", snout = "C48E88", tusk = "F0E6D2", black = "120E0C", white = "FFFFFF",
		hoof = "2A2220", tuft = "3A2E2A" },
	body = { len = 3.0, w = 1.55, h = 1.5, rump = true },
	leg = { len = 1.9, thick = 0.4, depth = 0.46, hoofH = 0.3, inset = 0.15 },
	neck = { len = 1.0, w = 1.15, d = 1.15, angle = 60, at = 0.15 },
	head = { w = 1.25, h = 1.0, len = 1.1, pitch = 15, up = 0.15, fwd = 0.35,
		muzzle = { w = 0.8, h = 0.6, len = 1.2, v = -0.2, sink = 0.25 } },
	tail = { len = 0.9, thick = 0.14, angle = 25, at = 0.3, tuft = { thick = 0.26, len = 0.3, color = "tuft" } },
	add = {
		Body = {
			-- darker back line, wrinkly skin folds on the sides
			{ "box", { 0.5, 2.2, 0.14 }, on = "body", face = "top", uv = { 0, -0.1 }, sink = 0.07, color = "dark" },
			{ "box", { 0.1, 1.0, 0.14 }, on = "body", face = "right", uv = { -0.45, 0 }, sink = 0.07, color = "dark", mirror = true },
		},
		Head = head,
	},
}
