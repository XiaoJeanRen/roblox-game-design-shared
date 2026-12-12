-- Kudu (shaped, 2026-11-28 rollout): Animals/Kudu.luau with the shaping pass. Quadruped template.
-- Reads as itself by: two long OPEN corkscrew horns winding up and out with pale tips; very big round ears held out
-- sideways; tall slim grey-brown body with thin white stripes down the sides and a white spine line; a white chevron
-- between the eyes and a pale throat fringe.
-- Joints and ends: long thin legs, front nearly straight, hind Z (stifle forward, hock back), small dark sloped
-- hooves; neck rising at a slant, tapering; head nose-down, muzzle narrowing to a black nose; tail hanging in two
-- pieces to a white tuft.
local head = {
	{ "box", { 0.4, 0.26, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.06, color = "black", mat = "smooth" },
	{ "box", { 0.3, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.08 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- white chevron between the eyes (two bars in a V)
	{ "box", { 0.36, 0.1, 0.14 }, on = "skull", face = "front", uv = { 0.14, 0.05 }, sink = 0.07, rot = { 0, 0, -35 }, color = "white" },
	{ "box", { 0.36, 0.1, 0.16 }, on = "skull", face = "front", uv = { -0.14, 0.05 }, sink = 0.08, rot = { 0, 0, 35 }, color = "white" },
	-- white chin
	{ "box", { 0.56, 0.4, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "white" },
	-- very big round ears held out to the sides, pale inside (tapered only a little: they are round, not pointed)
	{ "box", { 0.3, 0.85, 1.05 }, on = "skull", face = "right", uv = { -0.35, 0.45 }, sink = 0.1, rot = { 0, 0, 18 }, color = "base", name = "ear", mirror = true,
		taper = { 0.8, 0.85, axis = "x" } },
	{ "box", { 0.5, 0.55, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.08, color = "inner", mirror = true },
}

-- open corkscrew horns: a chain of `rel` pieces, each offset sideways and turned 55 degrees about the chain axis,
-- so the chain winds upward as an open helix; thinning, last two pale, the very tip tapered to a point
local N, L = 10, 0.4
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	for i = 1, N do
		local t = 0.3 - 0.014 * (i - 1)
		local p = { "box", { t, L + 0.05, t }, nil, (i >= N - 1) and "tip" or "horn", mat = "smooth", name = "horn" .. tag .. i }
		if i == 1 then
			p[3], p.rel, p.rot = { 0.3 * side, 0.58, 0.15 }, "skull", { 26, 0, -18 * side }
		else
			p[3], p.rel, p.rot = { 0.24 * side, L * 0.85, 0 }, "horn" .. tag .. (i - 1), { 0, 55 * side, 0 }
		end
		if i == N then p.taper = { 0.3, 0.3, axis = "y" } end
		table.insert(head, p)
	end
end

-- thin white vertical stripes down the body sides, a white spine line
local body = {
	{ "box", { 0.9, 2.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.07, color = "pale" },
	{ "box", { 0.14, 2.8, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "white" },
}
for _, u in { -0.5, -0.25, 0, 0.25, 0.5 } do
	table.insert(body, { "box", { 0.1, 1.15, 0.14 }, on = "body", face = "right", uv = { u, 0.22 }, sink = 0.07, color = "white", mirror = true })
end

return {
	archetype = "Quadruped",
	name = "Kudu",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "6E5E4C", pale = "B8A890", white = "F2EEE6", inner = "D8C4B0", horn = "3E3228", tip = "D8CCB4", black = "120E0B", hoof = "2A221C" },
	body = { len = 3.9, w = 1.6, h = 1.75, chest = true, tuck = 0.8 },
	leg = { len = 2.7, thick = 0.52, depth = 0.58, hoofH = 0.32, knee = true, kneeAt = 0.55, out = 0.1, inset = 0.35,
		shape = { taper = 0.5, flare = 1.5, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.75, hoofSlope = 0.65 },
		hind = { thick = 1.1, depth = 1.1, lean = 14, hock = 18 } },
	neck = { len = 2.0, w = 0.95, d = 1.1, angle = 26, at = 0.3, inset = 0.02, taper = 0.75 },
	head = { w = 1.15, h = 1.05, len = 1.35, pitch = 15, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.82, h = 0.66, len = 0.75, v = -0.22, sink = 0.3, taper = { 0.75, { 1, 0.75 } } } },
	tail = { len = 1.1, thick = 0.28, angle = 22, at = 0.3, segments = 2, curve = -6, taper = 0.75, tuft = { thick = 0.36, len = 0.4, color = "white" } },
	add = {
		Body = body,
		Neck = {
			-- pale throat fringe (a male kudu's short beard along the throat)
			{ "box", { 0.4, 1.1, 0.3 }, on = "neck", face = "front", uv = { 0, 0.05 }, sink = 0.1, color = "pale", taper = { 1, 0.6, axis = "-y" } },
		},
		Head = head,
	},
}
