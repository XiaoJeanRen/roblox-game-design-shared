-- MuskDeer (shaped, 2026-11-28 rollout): Animals/MuskDeer.luau with the shaping pass. Quadruped template.
-- Reads as itself by: no horns or antlers; two long white fangs hanging from the upper jaw, tapering to points;
-- a hunched back (hindquarters clearly higher than the shoulders, a ramp up from the withers); heavy bent hind
-- legs and thin front legs; big rounded ears with pale insides; dark grey-brown coat with pale throat stripes.
-- Joints and ends: front leg nearly straight, hind leg strongly Z-bent (big haunch forward, hock back), small dark
-- sloped hooves; short neck, head carried low over the chest; muzzle narrowing to a black nose; tiny tail.
local fang = { "box", { 0.1, 0.1, 0.55 }, on = "muzzle", face = "bottom", uv = { 0.55, 0.45 }, sink = 0.08, color = "fang", mat = "smooth", mirror = true,
	taper = { 0.45, 0.45, axis = "-y" } }

return {
	archetype = "Quadruped",
	name = "MuskDeer",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "443A34", dark = "2C231E", pale = "BCA88C", fang = "F4EEE0", black = "100C0A", white = "FFFFFF", hoof = "1C1614" },
	body = { len = 3.0, w = 1.35, h = 1.25, rump = true, tuck = 0.85 },
	leg = { len = 1.5, thick = 0.38, depth = 0.44, hoofH = 0.28, knee = true, kneeAt = 0.55, out = 0.08, inset = 0.14,
		shape = { taper = 0.52, flare = 1.4, shoulder = 0.45, lean = -2, shinLean = 2, shinTaper = 0.75, hoofSlope = 0.65 },
		hind = { thick = 1.2, depth = 1.1, lean = 16, hock = 22 } },
	neck = { len = 1.05, w = 0.78, d = 0.82, angle = 45, at = 0.15, inset = 0.03, taper = 0.85 },
	head = { w = 1.0, h = 0.88, len = 1.0, pitch = 10, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.64, h = 0.5, len = 0.64, v = -0.3, sink = 0.25, taper = { 0.8, { 1, 0.8 } } } },
	tail = { len = 0.4, thick = 0.2, angle = 120, at = 0.3 },
	add = {
		Body = {
			-- stacked hip block: hindquarters higher than the shoulders, with a ramp up from the withers
			{ "box", { 1.35 + 0.16, 0.9, 1.3 }, { 0, 0.45, 0.05 }, "base", rel = "rump", name = "hip", bevel = 0.12 },
			{ "wedge", { 1.35 - 0.2, 1.0, 0.6 }, on = "body", face = "top", uv = { 0, -0.2 }, sink = 0.05, color = "base" },
			-- darker back line on the hip
			{ "box", { 0.4, 1.0, 0.14 }, on = "hip", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
		},
		Neck = {
			-- pale throat stripes
			{ "box", { 0.16, 0.8, 0.14 }, on = "neck", face = "front", uv = { 0.42, -0.1 }, sink = 0.09, color = "pale", mirror = true },
		},
		Head = {
			{ "box", { 0.32, 0.2, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.06, color = "black", mat = "smooth" },
			fang,
			-- big dark eyes with a glint, pale ring under
			{ "box", { 0.3, 0.1, 0.12 }, on = "skull", face = "front", uv = { 0.55, 0.05 }, sink = 0.06, color = "pale", mirror = true },
			{ "box", { 0.28, 0.28, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.42 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- big rounded ears standing up, pale inside
			{ "box", { 0.6, 0.2, 0.62 }, on = "skull", face = "top", uv = { 0.62, -0.45 }, sink = 0.06, color = "base", name = "ear", mirror = true, bevel = 0.08 },
			{ "box", { 0.42, 0.42, 0.08 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.03, color = "pale", mirror = true },
		},
	},
}
