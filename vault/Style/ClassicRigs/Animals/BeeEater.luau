-- BeeEater (v1, 2026-11-27): Flyer template. Slim green bird, yellow throat, black eye stripe through the eye,
-- long thin down-curved dark beak (template beak + a tilted tip box), short tail with two thin central streamers
-- much longer than the tail.
return {
	archetype = "Flyer",
	name = "BeeEater",
	scale = 0.7,
	palette = { base = "2E8A3C", dark = "1E5E2A", yellow = "F2C81E", black = "121214", bill = "1A1A1E", white = "F7F4EE", rust = "8A4A1C" },
	body = { len = 2.4, w = 1.1, h = 1.0, float = 3.0, belly = { color = "dark", h = 0.35 } },
	head = { len = 1.0, w = 1.0, h = 0.95, up = 0.15, color = "rust" },
	wing = { span = 2.0, chord = 1.0, t = 0.14, at = 0.35, v = 0.35, back = 0.2 },
	tail = { len = 0.8, w = 0.6, t = 0.16, up = 0.1 },
	feet = { len = 0.3, t = 0.1, color = "black", at = 0.7 },
	add = {
		Head = {
			-- black eye stripe along each side, eye on it
			{ "box", { 1.04, 0.24, 0.12 }, on = "skull", face = "right", uv = { 0.0, 0.05 }, sink = 0.05, color = "black", name = "stripe", mirror = true },
			{ "box", { 0.22, 0.22, 0.1 }, on = "stripe", face = "right", uv = { 0.4, 0 }, sink = 0.04, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
			-- yellow throat, seen from the front and the sides
			{ "box", { 0.7, 0.4, 0.14 }, on = "skull", face = "front", uv = { 0, -0.55 }, sink = 0.07, color = "yellow" },
			{ "box", { 0.5, 0.36, 0.12 }, on = "skull", face = "right", uv = { 0.45, -0.6 }, sink = 0.05, color = "yellow", mirror = true },
			-- long thin down-curved beak: straight base, then a tip bent down
			{ "box", { 0.2, 0.18, 0.6 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill1" },
			{ "box", { 0.13, 0.12, 0.5 }, on = "bill1", face = "front", uv = { 0, -0.2 }, sink = 0.08, rot = { -25, 0, 0 }, color = "bill", mat = "smooth" },
		},
		Tail = {
			{ "box", { 0.1, 0.08, 1.6 }, on = "tail", face = "back", uv = { 0.2, 0 }, sink = 0.2, rot = { 0, 4, 0 }, color = "dark", name = "streamer", mirror = true },
		},
	},
}
