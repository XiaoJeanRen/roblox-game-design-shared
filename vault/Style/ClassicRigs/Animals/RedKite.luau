-- RedKite (v1, 2026-11-27): Flyer template. Rust-brown bird of prey, pale grey head with a yellow hooked beak,
-- long angled wings (tip bones swept back, black ends, white patch under each wingtip), long deeply forked rust-red
-- tail (two wide lobes), yellow feet.
local tip = {
	-- black outer end wrapped round the tip
	{ "box", { 0.7, 0.3, 1.08 }, { 0.98, 0, 0 }, "black", rel = "wingtip", name = "blackend" },
	-- white patch under the wingtip, just inside the black end
	{ "box", { 0.7, 0.6, 0.12 }, on = "wingtip", face = "bottom", uv = { 0.15, 0 }, sink = 0.05, color = "white" },
}
return {
	archetype = "Flyer",
	name = "RedKite",
	scale = 0.9,
	palette = { base = "7A3E22", rust = "9A3A1C", grey = "B4B0A8", black = "1A1614", white = "F2F0EA", yellow = "D9A320", dark = "4A2A1A" },
	body = { len = 2.6, w = 1.4, h = 1.3, float = 3.2 },
	head = { len = 1.0, w = 1.1, h = 1.1, up = 0.3, color = "grey", beak = { len = 0.6, w = 0.36, h = 0.5, v = -0.2, color = "yellow" } },
	wing = { span = 2.6, chord = 1.6, t = 0.2, at = 0.35, v = 0.3, back = 0.2, color = "base", tip = { span = 2.4, chord = 1.0, back = 0.55, color = "base" } },
	tail = { len = 1.0, w = 1.0, t = 0.2, up = 0.15, color = "rust" },
	feet = { len = 0.45, t = 0.22, color = "yellow", at = 0.7 },
	add = {
		Body = {
			{ "box", { 0.9, 1.6, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
		},
		Wing = {
			-- dark band along the front edge of the inner wing
			{ "box", { 2.2, 0.5, 0.14 }, on = "wing", face = "top", uv = { 0, 0.5 }, sink = 0.06, color = "dark" },
		},
		Head = {
			{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.3 }, sink = 0.05, color = "yellow", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.16, 0.16, 0.1 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
			-- hooked tip of the beak
			{ "box", { 0.24, 0.24, 0.2 }, on = "beak", face = "bottom", uv = { 0, 0.55 }, sink = 0.05, color = "dark", mat = "smooth" },
		},
		Tail = {
			-- deep fork: two wide lobes angled outward
			{ "box", { 0.45, 0.14, 1.7 }, { 0.32, 0, 1.1 }, "rust", rel = "tail", rot = { 0, 14, 0 } },
			{ "box", { 0.45, 0.26, 1.7 }, { -0.32, 0, 1.1 }, "rust", rel = "tail", rot = { 0, -14, 0 } },
		},
		WingTip = tip,
	},
}
