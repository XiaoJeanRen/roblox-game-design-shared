-- Impala (shaped, 2026-11-28 rollout): Animals/Impala.luau with the shaping pass. Quadruped template.
-- Reads as itself by: long lyre-shaped ringed horns (out and back, then up, tips turning in); two-tone red-brown
-- back over a paler fawn band and a white belly; black "M" on the rump (stripes down the rump and each thigh) and
-- black ear tips; black tufts at the back of the hind fetlocks.
-- Joints and ends: front leg nearly straight, hind leg Z (haunch forward, hock back), small dark sloped hooves;
-- slim neck rising at a slant, tapering; head nose-down, muzzle narrowing to a black nose; big ears angled out;
-- tail in two pieces, white.
local head = {
	{ "box", { 0.38, 0.22, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.06, color = "black", mat = "smooth" },
	{ "box", { 0.52, 0.28, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.15 }, sink = 0.07, color = "white" },
	-- pale eye patch, dark eye, glint
	{ "box", { 0.36, 0.38, 0.12 }, on = "skull", face = "front", uv = { 0.56, 0.25 }, sink = 0.06, color = "white", name = "ring", mirror = true },
	{ "box", { 0.24, 0.26, 0.1 }, on = "ring", face = "front", uv = { 0, -0.05 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- big ears angled out, narrowing, with a black tip
	{ "box", { 0.32, 0.42, 0.75 }, on = "skull", face = "right", uv = { -0.45, 0.55 }, sink = 0.1, rot = { 0, 0, 30 }, color = "base", name = "ear", mirror = true,
		taper = { 0.6, 0.55, axis = "x" } },
	{ "box", { 0.22, 0.26, 0.14 }, on = "ear", face = "front", uv = { 0, -0.15 }, sink = 0.08, color = "fawn", mirror = true },
	{ "box", { 0.28, 0.34, 0.16 }, on = "ear", face = "right", uv = { 0, 0 }, sink = 0.1, color = "black", mirror = true },
}
-- long lyre horns: ringed pieces, the first leaning out and back, a bend upward in the middle, then the upper
-- pieces turning in and forward, thinning to a tapered point
local prev
local N = 11
for i = 1, N do
	local ring = (i % 2 == 1)
	local f = 1 - 0.4 * (i - 1) / (N - 1)
	local t = (ring and 0.25 or 0.18) * f
	local p = { "box", { t, t, ring and 0.16 or 0.24 }, color = ring and "horn" or "ridge", mat = "smooth", name = "horn" .. i, mirror = true }
	if i == N then
		p[2] = { 0.15, 0.15, 0.42 }
		p.color, p.taper = "horn", { 0.3, 0.3, axis = "y" }
	end
	if prev then
		p.on, p.face, p.uv, p.sink = prev, "top", { 0, 0 }, 0.02
		if i == 5 or i == 6 then p.rot = { -18, 0, 10 } end
		if i == 9 then p.rot = { -18, 0, 14 } end
		if i == 11 then p.rot = { -10, 0, 6 } end
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.3, -0.25 }, 0.1, { 45, 0, -22 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

-- black tuft at the back of each hind fetlock
local tuft = { { "box", { 0.22, 0.3, 0.14 }, on = "shin", face = "back", uv = { 0, -0.8 }, sink = 0.1, color = "black" } }

return {
	archetype = "Quadruped",
	name = "Impala",
	scale = 0.82,
	bevel = 0.12,
	palette = { base = "763A1C", fawn = "A87048", white = "F4EEE2", black = "120C08", horn = "2A221C", ridge = "4E4236", hoof = "241C16" },
	body = { len = 3.4, w = 1.35, h = 1.45, tuck = 0.8 },
	leg = { len = 2.6, thick = 0.44, depth = 0.5, hoofH = 0.3, knee = true, kneeAt = 0.55, out = 0.1, inset = 0.32,
		shape = { taper = 0.5, flare = 1.45, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.72, hoofSlope = 0.65 },
		hind = { thick = 1.1, depth = 1.08, lean = 14, hock = 18 } },
	neck = { len = 1.7, w = 0.72, d = 0.82, angle = 26, at = 0.3, inset = 0.02, taper = 0.75 },
	head = { w = 0.95, h = 0.9, len = 1.25, pitch = 15, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.66, h = 0.54, len = 0.6, v = -0.22, sink = 0.3, taper = { 0.75, { 1, 0.75 } } } },
	tail = { len = 0.75, thick = 0.24, angle = 25, at = 0.3, segments = 2, curve = -6, taper = 0.75, color = "white" },
	add = {
		Body = {
			-- paler fawn band on the lower sides (kept forward of the rising belly), white belly
			{ "box", { 2.3, 0.4, 0.14 }, on = "body", face = "right", uv = { 0.15, -0.42 }, sink = 0.07, color = "fawn", mirror = true },
			{ "box", { 0.8, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "white" },
			-- white rump patch framed by black stripes (the "M")
			{ "box", { 0.66, 0.8, 0.14 }, on = "body", face = "back", uv = { 0, 0.15 }, sink = 0.07, color = "white" },
			{ "box", { 0.12, 0.85, 0.2 }, on = "body", face = "back", uv = { 0.55, 0.15 }, sink = 0.08, color = "black", mirror = true },
			-- black stripe down each rear side, onto the thigh line
			{ "box", { 0.14, 0.9, 0.16 }, on = "body", face = "right", uv = { -0.86, 0.1 }, sink = 0.08, color = "black", mirror = true },
		},
		Neck = {
			{ "box", { 0.42, 0.5, 0.14 }, on = "neck", face = "front", uv = { 0, 0.55 }, sink = 0.1, color = "white" },
		},
		Head = head,
		ShinB = tuft,
	},
}
