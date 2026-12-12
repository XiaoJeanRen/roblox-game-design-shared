-- MuskDeer (v1, 2026-11-27, Opus batch): Quadruped template. Small hornless dark grey-brown deer with a hunched back:
-- a stacked rump block makes the hindquarters clearly higher than the shoulders, thicker leaning hind legs, thin front
-- legs. Big round ears with pale insides, two long white fangs hanging down from the upper jaw, pale throat stripes,
-- tiny tail.
return {
	archetype = "Quadruped",
	name = "MuskDeer",
	scale = 0.85,
	palette = { base = "443A34", dark = "2C231E", pale = "BCA88C", fang = "F4EEE0", black = "100C0A", white = "FFFFFF", hoof = "1C1614" },
	body = { len = 3.0, w = 1.35, h = 1.25, rump = true },
	leg = { len = 1.45, thick = 0.36, depth = 0.42, hoofH = 0.28, inset = 0.12, hind = { thick = 1.2, depth = 1.45, lean = 10 } },
	neck = { len = 1.05, w = 0.8, d = 0.8, angle = 45, at = 0.15 },
	head = { w = 1.0, h = 0.88, len = 1.0, pitch = 10, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.62, h = 0.5, len = 0.62, v = -0.3, sink = 0.25 } },
	tail = { len = 0.4, thick = 0.2, angle = 120, at = 0.3 },
	add = {
		Body = {
			-- stacked rump block: hindquarters higher than the shoulders
			{ "box", { 1.35 + 0.16, 0.9, 1.3 }, { 0, 0.45, 0.05 }, "base", rel = "rump", name = "hip" },
			{ "wedge", { 1.35 - 0.2, 1.0, 0.6 }, on = "body", face = "top", uv = { 0, -0.2 }, sink = 0.05, color = "base" },
			-- darker back line
			{ "box", { 0.4, 1.0, 0.12 }, on = "hip", face = "top", uv = { 0, 0 }, sink = 0.06, color = "dark" },
		},
		Neck = {
			-- pale throat stripes
			{ "box", { 0.16, 0.8, 0.12 }, on = "neck", face = "front", uv = { 0.45, 0 }, sink = 0.06, color = "pale", mirror = true },
		},
		Head = {
			{ "box", { 0.32, 0.22, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
			-- long fangs hanging down from the upper jaw
			{ "box", { 0.1, 0.1, 0.6 }, on = "muzzle", face = "bottom", uv = { 0.55, 0.45 }, sink = 0.08, color = "fang", mat = "smooth", mirror = true },
			-- big dark eyes with a glint, pale ring under
			{ "box", { 0.3, 0.1, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.05 }, sink = 0.05, color = "pale", mirror = true },
			{ "box", { 0.28, 0.28, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.42 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- big round ears with pale insides
			{ "box", { 0.6, 0.2, 0.62 }, on = "skull", face = "top", uv = { 0.62, -0.45 }, sink = 0.06, color = "base", name = "ear", mirror = true },
			{ "box", { 0.42, 0.42, 0.08 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.03, color = "pale", mirror = true },
		},
	},
}
