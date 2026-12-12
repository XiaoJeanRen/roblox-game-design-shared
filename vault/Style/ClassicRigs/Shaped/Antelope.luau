-- Antelope (shaped, 2026-11-28 rollout): Animals/Antelope.luau with the shaping pass. Quadruped template.
-- Reads as itself by: long straight horns raked far back, twisted ring by ring (a spiral twist, not a curve);
-- a dark stripe along each side over a white lower flank; white bars above the eyes and a white muzzle underside;
-- slim knee legs with small dark pointed hooves and the bent hind leg.
-- Joints and ends: front leg nearly straight (carpus), hind leg Z (stifle forward, hock back), small sloped hooves;
-- neck rising at a slant, tapering; head nose-down, muzzle narrowing to a black nose; upright ears narrowing to a
-- point, white inside; short black tail hanging in two pieces.
local head = {
	{ "box", { 0.4, 0.24, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.06, color = "black", mat = "smooth" },
	{ "box", { 0.56, 0.3, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "white" },
	-- eyes with a white bar above
	{ "box", { 0.3, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	{ "box", { 0.32, 0.14, 0.14 }, on = "skull", face = "front", uv = { 0.6, 0.74 }, sink = 0.07, color = "white", mirror = true },
	-- upright ears narrowing to a point, white inside
	{ "box", { 0.34, 0.42, 0.75 }, on = "skull", face = "right", uv = { -0.45, 0.6 }, sink = 0.1, rot = { 0, 0, 35 }, color = "base", name = "ear", mirror = true,
		taper = { 0.5, 0.45, axis = "x" } },
	{ "box", { 0.2, 0.24, 0.14 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.08, color = "white", mirror = true },
}

-- long straight horns: ring / gap pieces chained on each other's top, each turned 22 degrees about the horn's own
-- axis (the twist), thinning toward a tapered point
local prev
local N = 9
for i = 1, N do
	local f = 1 - 0.4 * (i - 1) / (N - 1)
	local ring = (i % 2 == 1)
	local t = (ring and 0.3 or 0.22) * f
	local p = { "box", { t, t, ring and 0.18 or 0.26 }, color = ring and "horn" or "ridge", mat = "smooth", name = "horn" .. i, mirror = true }
	if i == N then
		p[2] = { 0.18, 0.18, 0.5 }
		p.color, p.taper = "horn", { 0.3, 0.3, axis = "y" }
	end
	if prev then
		p.on, p.face, p.uv, p.sink, p.rot = prev, "top", { 0, 0 }, 0.02, { 0, 22, 0 }
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.4, -0.3 }, 0.12, { 50, 0, -8 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

return {
	archetype = "Quadruped",
	name = "Antelope",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "A86C34", white = "F4EDE0", stripe = "3A2416", horn = "2A221C", ridge = "463A30", black = "120D0A", hoof = "2A221C" },
	body = { len = 3.4, w = 1.4, h = 1.5, tuck = 0.8 },
	leg = { len = 2.6, thick = 0.5, depth = 0.55, hoofH = 0.32, knee = true, kneeAt = 0.55, out = 0.1, inset = 0.32,
		shape = { taper = 0.5, flare = 1.45, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.75, hoofSlope = 0.65 },
		hind = { thick = 1.1, depth = 1.08, lean = 14, hock = 18 } },
	neck = { len = 1.8, w = 0.85, d = 0.95, angle = 24, at = 0.3, inset = 0.02, taper = 0.75 },
	head = { w = 1.1, h = 1.0, len = 1.3, pitch = 15, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.8, h = 0.62, len = 0.65, v = -0.22, sink = 0.3, taper = { 0.75, { 1, 0.75 } } } },
	tail = { len = 0.7, thick = 0.26, angle = 22, at = 0.3, segments = 2, curve = -6, taper = 0.7, color = "black" },
	add = {
		Body = {
			-- dark side stripe, white lower flank (kept forward: the belly rises toward the rear), white belly and rump
			{ "box", { 2.9, 0.26, 0.14 }, on = "body", face = "right", uv = { 0, -0.12 }, sink = 0.07, color = "stripe", mirror = true },
			{ "box", { 2.2, 0.34, 0.14 }, on = "body", face = "right", uv = { 0.2, -0.5 }, sink = 0.07, color = "white", mirror = true },
			{ "box", { 0.9, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "white" },
			{ "box", { 0.95, 0.9, 0.14 }, on = "body", face = "back", uv = { 0, 0.15 }, sink = 0.07, color = "white" },
		},
		Neck = {
			{ "box", { 0.5, 0.55, 0.14 }, on = "neck", face = "front", uv = { 0, 0.55 }, sink = 0.1, color = "white" },
		},
		Head = head,
	},
}
