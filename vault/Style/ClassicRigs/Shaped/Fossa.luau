-- Fossa (shaped, 2026-11-28 rollout): Animals/Fossa.luau with the shaping pass. Quadruped template.
-- Species notes: slim low-slung Madagascar hunter, half cat, half mongoose - short sturdy legs, front with a slight
-- brace, hind only mildly bent with a low heel (near-plantigrade feet); a long low body with a gentle tuck; short
-- neck, small rounded head with a short muzzle; small ROUND ears; a thick tail as long as the body, carried low and
-- curving up a little toward the tip.
-- Reads as itself by: the stretched low body on short legs, the very long even tail, plain dark-brown coat with a
-- paler belly and darker back line, round ears and amber slit eyes (genet: spotted, ringed tail; devil: black, stocky).
local head = {
	{ "box", { 0.28, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.25 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.07, 0.2, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.03, color = "black", mat = "smooth" },
	{ "box", { 0.28, 0.26, 0.12 }, on = "skull", face = "front", uv = { 0.5, 0.45 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.2, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	-- small round ears, pale inside
	{ "box", { 0.46, 0.18, 0.4 }, on = "skull", face = "top", uv = { 0.56, -0.3 }, sink = 0.06, color = "base", name = "ear", mirror = true,
		bevel = 0.06, taper = { 0.8, 0.8, axis = "y" } },
	{ "box", { 0.26, 0.22, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.03, color = "inner", mirror = true },
	-- paler chin
	{ "box", { 0.46, 0.4, 0.22 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "belly" },
}

local body = {
	{ "box", { 0.8, 2.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "belly" },
	{ "box", { 0.5, 3.8, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
}

return {
	archetype = "Quadruped",
	name = "Fossa",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "56301A", dark = "34190C", belly = "A07A56", inner = "C89A80", eye = "C89030", black = "120C08", hoof = "2A1A10" },
	body = { len = 4.4, w = 1.25, h = 1.15, tuck = 0.85 },
	leg = { len = 1.0, thick = 0.46, depth = 0.5, hoofH = 0.26, knee = true, kneeAt = 0.5, out = 0.08, inset = 0.3,
		shape = { taper = 0.62, flare = 1.38, shoulder = 0.42, lean = -4, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.08, lean = 12, hock = 8 } },
	neck = { len = 0.9, w = 0.72, d = 0.8, angle = 34, at = 0.3, inset = 0.06, taper = 0.88 },
	head = { w = 1.05, h = 0.9, len = 0.95, pitch = 0, up = 0.22, fwd = 0.32,
		muzzle = { w = 0.6, h = 0.46, len = 0.5, v = -0.3, sink = 0.3, taper = { 0.8, { 1, 0.8 } } } },
	tail = { len = 4.2, thick = 0.48, angle = 72, at = 0.3, segments = 3, curve = -8, taper = 0.7, tuft = { thick = 0.36, len = 0.4, color = "dark" } },
	add = { Body = body, Head = head },
}
