-- Bear (shaped pilot, 2026-11-27): Animals/Bear.luau with the shaping pass. Quadruped template.
-- Species notes: plantigrade - thick column legs that barely bend at rest (no strong hock), wide flat paws with
-- long cream claws in front; heavy shoulder hump higher than the rump; wide deep body; short thick neck, big
-- head carried low over the chest; broad muzzle narrowing to a black nose; small round ears; stub tail.
-- Gait: slow walk, legs swing under the body.
local claws = {}
for i, u in { -0.6, -0.2, 0.2, 0.6 } do
	local l = (i == 1 or i == 4) and 0.22 or 0.28
	table.insert(claws, { "box", { 0.15, 0.16, l }, on = "hoof", face = "front", uv = { u, -0.15 }, sink = 0.1, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Bear",
	scale = 1.05,
	bevel = 0.12,
	palette = { base = "5A3217", tan = "C8955A", dark = "2E190C", black = "120D0A", white = "FFFFFF", claw = "F1E6CC", hoof = "3A2010" },
	body = { len = 4.6, w = 3.0, h = 2.8, tuck = 0.9 },
	leg = { len = 1.6, thick = 1.25, depth = 1.35, hoofH = 0.5, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.35,
		shape = { taper = 0.78, flare = 1.3, shoulder = 0.5, lean = 0, shinLean = 1, shinTaper = 0.95, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.08, lean = 6, hock = 5 } },
	neck = { len = 1.1, w = 1.8, d = 1.9, angle = 42, at = 0.25, inset = 0.06, taper = 0.9 },
	head = { w = 2.4, h = 2.1, len = 1.9, pitch = 0, up = 0.15, fwd = 0.3,
		muzzle = { w = 1.35, h = 1.0, len = 1.0, v = -0.4, sink = 0.3, color = "tan", taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 0.8, thick = 0.55, angle = 110, at = 0.25, segments = 2, curve = 20, taper = 0.7 },
	add = {
		Body = {
			-- shoulder hump: a block over the front of the back, sloping toward the rear
			{ "box", { 2.5, 1.9, 0.7 }, on = "body", face = "top", uv = { 0, 0.45 }, sink = 0.15, color = "base", bevel = 0.12,
				taper = { 0.8, { 1, 0.55 }, axis = "y" } },
			-- darker belly on the front part of the underside (the rear rises with the tuck)
			{ "box", { 1.6, 2.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.07, color = "dark" },
		},
		Head = {
			{ "box", { 0.62, 0.4, 0.2 }, on = "muzzle", face = "front", uv = { 0, 0.22 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.5, 0.08, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, color = "dark", mat = "smooth" },
			{ "box", { 0.4, 0.46, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- small round ears: a block narrowing to the top, tan inside
			{ "box", { 0.75, 0.55, 0.55 }, on = "skull", face = "top", uv = { 0.66, -0.1 }, sink = 0.1, color = "base", name = "ear", mirror = true,
				taper = { 0.75, 0.8, axis = "y" } },
			{ "box", { 0.42, 0.36, 0.14 }, on = "ear", face = "front", uv = { 0, -0.15 }, sink = 0.06, color = "tan", mirror = true },
		},
		ShinF = claws,
		ShinB = claws,
	},
}
