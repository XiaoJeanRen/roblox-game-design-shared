-- Oryx (shaped, 2026-11-28 rollout): Animals/Oryx.luau with the shaping pass. Quadruped template.
-- Reads as itself by: two very long STRAIGHT thin horns in line with the face, raked far back (ringed at the base,
-- tapering to needle points); a black-and-white face mask (nose band, eye stripes down the cheeks, forehead
-- patch); pale grey body with a black stripe along the lower side and a black spine line; white lower legs with a
-- black band at the knee; long black tail.
-- Joints and ends: front leg nearly straight, hind Z (stifle forward, hock back), small dark sloped hooves; neck at
-- a slant, tapering; head nose-down, muzzle narrowing to a black nose; ears out to the sides with black tips.
local head = {
	{ "box", { 0.4, 0.24, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.25 }, sink = 0.06, color = "black", mat = "smooth" },
	-- black band over the nose
	{ "box", { 0.82, 0.26, 0.14 }, on = "muzzle", face = "top", uv = { 0, -0.1 }, sink = 0.07, color = "black" },
	-- black eye stripes running down the cheeks, eye on the stripe
	{ "box", { 0.26, 0.75, 0.14 }, on = "skull", face = "front", uv = { 0.6, -0.05 }, sink = 0.07, color = "black", name = "mask", mirror = true },
	{ "box", { 0.18, 0.18, 0.1 }, on = "mask", face = "front", uv = { 0, 0.4 }, sink = 0.04, color = "white", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.08 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	-- black forehead patch
	{ "box", { 0.32, 0.32, 0.14 }, on = "skull", face = "front", uv = { 0, 0.35 }, sink = 0.07, color = "black" },
	-- ears out to the sides, narrowing, black tips
	{ "box", { 0.3, 0.36, 0.7 }, on = "skull", face = "right", uv = { -0.4, 0.45 }, sink = 0.1, rot = { 0, 0, 20 }, color = "base", name = "ear", mirror = true,
		taper = { 0.55, 0.5, axis = "x" } },
	{ "box", { 0.2, 0.26, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.08, color = "white", mirror = true },
	-- very long straight horns raked back in line with the face, tapering to a needle point
	{ "box", { 0.22, 3.2, 0.22 }, { 0.25, 1.2, 1.35 }, "horn", rel = "skull", rot = { 62, 0, -4 }, mat = "smooth", name = "horn", mirror = true,
		taper = { 0.3, 0.3, axis = "y" } },
}
-- rings at the horn base
for i, y in { -1.3, -1.08, -0.86 } do
	table.insert(head, { "box", { 0.28 - 0.015 * i, 0.1, 0.28 - 0.015 * i }, { 0, y, 0 }, "ring", rel = "horn", mat = "smooth", mirror = true })
end

local body = {
	-- white belly (forward part: the belly rises toward the rear)
	{ "box", { 0.8, 2.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.07, color = "white" },
	-- black stripe along the lower side, black spine line
	{ "box", { 2.6, 0.26, 0.14 }, on = "body", face = "right", uv = { -0.05, -0.28 }, sink = 0.07, color = "black", mirror = true },
	{ "box", { 0.16, 2.6, 0.14 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "black" },
}

-- white lower legs with a black band just under the knee (wrap-around, on the shin)
local function band(w, d)
	return { { "box", { w + 0.1, 0.3, d + 0.1 }, { 0, 0.12, 0 }, "black", rel = "shin" } }
end

return {
	archetype = "Quadruped",
	name = "Oryx",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "A8A49C", white = "EEEAE2", black = "141210", horn = "26201C", ring = "3A322C", hoof = "1E1A16" },
	body = { len = 3.6, w = 1.5, h = 1.55, chest = true, tuck = 0.8 },
	leg = { len = 2.4, thick = 0.48, depth = 0.55, hoofH = 0.3, knee = true, kneeAt = 0.55, out = 0.1, inset = 0.32, shinColor = "white",
		shape = { taper = 0.52, flare = 1.45, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.75, hoofSlope = 0.65 },
		hind = { thick = 1.1, depth = 1.1, lean = 14, hock = 17 } },
	neck = { len = 1.7, w = 0.9, d = 1.0, angle = 30, at = 0.3, inset = 0.02, taper = 0.75 },
	head = { w = 1.0, h = 0.95, len = 1.25, pitch = 15, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.76, h = 0.58, len = 0.7, v = -0.25, sink = 0.3, taper = { 0.78, { 1, 0.78 } } } },
	tail = { len = 1.3, thick = 0.24, angle = 16, at = 0.3, segments = 2, curve = -5, taper = 0.8, color = "black", tuft = { thick = 0.34, len = 0.55, color = "black" } },
	add = {
		Body = body,
		Neck = {
			-- black throat line
			{ "box", { 0.24, 1.1, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.09, color = "black" },
		},
		Head = head,
		ShinF = band(0.42, 0.37),
		ShinB = band(0.47, 0.43),
	},
}
