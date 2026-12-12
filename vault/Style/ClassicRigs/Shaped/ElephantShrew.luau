-- ElephantShrew (shaped, 2026-11-28 rollout): Animals/ElephantShrew.luau with the shaping pass. Quadruped template.
-- Joints and ends: thin stilt legs, front nearly straight, hind long and strongly bent (big haunch, knee back,
-- foot forward) for its bounding run; small dark feet; short body with the belly rising to the rear; slim neck;
-- long thin flexible snout in three pieces bending down to a pink tip; big round upright ears; long thin tail.
-- Reads as itself by: the bendy trunk-like snout, big dark eyes in white rings, long legs (the leggiest animal of the
-- batch for its size), the chequered back (shrew: tiny low ball with a straight snout).
local head = {
	-- snout chain: muzzle, then a thinner piece bending down, then a pink tip bending more
	{ "box", { 0.17, 0.16, 0.5 }, { 0, -0.085, -0.55 }, "head", rel = "muzzle", rot = { -18, 0, 0 }, name = "nose2", taper = { 0.75, 0.75, axis = "-z" } },
	{ "box", { 0.13, 0.13, 0.18 }, { 0, -0.01, -0.3 }, "pink", rel = "nose2", rot = { -12, 0, 0 }, mat = "smooth" },
	-- big eyes in white rings on the skull sides
	{ "box", { 0.38, 0.36, 0.1 }, on = "skull", face = "right", uv = { 0.15, 0.25 }, sink = 0.04, color = "white", name = "ring", mirror = true },
	{ "box", { 0.24, 0.24, 0.08 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.07, 0.07, 0.07 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
	-- big round upright ears, leaning out a little, pink inside
	{ "box", { 0.42, 0.5, 0.1 }, { 0.27, 0.56, 0.12 }, "head", rel = "skull", rot = { 0, 0, -12 }, name = "ear", mirror = true, bevel = 0.05 },
	{ "box", { 0.28, 0.32, 0.06 }, on = "ear", face = "front", uv = { 0, -0.05 }, sink = 0.03, color = "pink", mirror = true },
}

-- chequered back: pale and dark squares alternating
local body = {}
for i, u in { -0.55, 0, 0.55 } do
	for j, v in { -0.66, -0.22, 0.22, 0.66 } do
		local pale = (i + j) % 2 == 0
		table.insert(body, { "box", { 0.24, 0.3, pale and 0.14 or 0.12 }, on = "body", face = "top", uv = { u, v },
			sink = pale and 0.07 or 0.06, color = pale and "pale" or "dark" })
	end
end
table.insert(body, { "box", { 0.7, 0.9, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "pale" })

return {
	archetype = "Quadruped",
	name = "ElephantShrew",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "66301A", head = "6E5C48", pale = "E2D4B4", dark = "2E1E14", pink = "C98A88", white = "FFFFFF", black = "121010", leg = "5A4C40", hoof = "3A302A" },
	body = { len = 2.1, w = 1.05, h = 1.0, tuck = 0.85 },
	leg = { len = 1.05, thick = 0.25, depth = 0.27, hoofH = 0.12, knee = true, kneeAt = 0.5, out = 0.05, inset = 0.12, color = "leg",
		shape = { taper = 0.55, flare = 1.6, shoulder = 0.42, lean = -4, shinLean = 3, shinTaper = 0.75, hoofSlope = 0.85 },
		hind = { thick = 1.25, depth = 1.35, lean = 24, hock = 26 } },
	neck = { len = 0.55, w = 0.6, d = 0.6, angle = 40, at = 0.3, inset = 0.05, taper = 0.88, color = "head" },
	head = { w = 0.85, h = 0.72, len = 0.75, pitch = 5, up = 0.2, fwd = 0.3, color = "head",
		muzzle = { w = 0.3, h = 0.28, len = 0.7, v = -0.3, sink = 0.12, taper = { 0.7, { 1, 0.7 } } } },
	tail = { len = 1.8, thick = 0.15, angle = 70, at = 0.3, segments = 3, curve = -5, taper = 0.5, color = "head" },
	add = { Body = body, Head = head },
}
