-- Bongo (shaped, 2026-11-28 rollout): Animals/Bongo.luau with the shaping pass. Quadruped template.
-- Reads as itself by: deep chestnut-red coat with a dozen thin white stripes; heavy smooth LYRE horns (out, then
-- curving back in at the top, one slow twist, no open corkscrew) with pale tips; black-and-white banded lower legs;
-- a white chevron, white cheek spots and a white lip band on a dark face. Shorter legs and a lower, stockier body
-- than the plains antelopes (a forest animal).
-- Joints and ends: front leg nearly straight, hind Z (stifle forward, hock back), small dark sloped hooves; neck at
-- a slant, tapering; head nose-down, muzzle narrowing to a black nose; big ears out to the sides; a dark spine
-- crest; tail hanging in two pieces to a dark tuft.
local head = {
	{ "box", { 0.44, 0.26, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.25 }, sink = 0.06, color = "black", mat = "smooth" },
	-- white lip band
	{ "box", { 0.62, 0.14, 0.14 }, on = "muzzle", face = "front", uv = { 0, -0.6 }, sink = 0.07, color = "white" },
	{ "box", { 0.3, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.08 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- white chevron between the eyes
	{ "box", { 0.38, 0.1, 0.14 }, on = "skull", face = "front", uv = { 0.14, 0.0 }, sink = 0.07, rot = { 0, 0, -35 }, color = "white" },
	{ "box", { 0.38, 0.1, 0.16 }, on = "skull", face = "front", uv = { -0.14, 0.0 }, sink = 0.08, rot = { 0, 0, 35 }, color = "white" },
	-- white cheek spots
	{ "box", { 0.28, 0.24, 0.14 }, on = "skull", face = "right", uv = { -0.45, -0.45 }, sink = 0.07, color = "white", mirror = true },
	-- big ears out to the sides, pale inside
	{ "box", { 0.3, 0.7, 0.9 }, on = "skull", face = "right", uv = { 0.3, 0.4 }, sink = 0.1, rot = { 0, 0, 20 }, color = "base", name = "ear", mirror = true,
		taper = { 0.7, 0.7, axis = "x" } },
	{ "box", { 0.4, 0.42, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.08, color = "inner", mirror = true },
}

-- heavy lyre horns: up and back, bending out, then curving back in at the top; thick, last two pale, tapered tip
local N, L = 6, 0.44
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	for i = 1, N do
		local t = 0.38 - 0.03 * (i - 1)
		local p = { "box", { t, L + 0.06, t }, nil, (i >= N - 1) and "tip" or "horn", mat = "smooth", name = "horn" .. tag .. i }
		if i == 1 then
			p[3], p.rel, p.rot = { 0.3 * side, 0.58, 0.2 }, "skull", { 32, 0, -22 * side }
		else
			p[3], p.rel, p.rot = { 0, L * 0.88, 0 }, "horn" .. tag .. (i - 1), { -8, 6 * side, (i <= 2 and -8 or 16) * side }
		end
		if i == N then p.taper = { 0.35, 0.35, axis = "y" } end
		table.insert(head, p)
	end
end

-- a dozen thin white stripes (six per side), dark spine crest, white chest crescent
local body = {
	{ "box", { 0.24, 3.0, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
}
for _, u in { -0.6, -0.36, -0.12, 0.12, 0.36, 0.6 } do
	table.insert(body, { "box", { 0.1, 1.15, 0.14 }, on = "body", face = "right", uv = { u, 0.2 }, sink = 0.07, color = "white", mirror = true })
end

-- banded lower legs: a white band below the knee and a black band above the hoof (wrap-around, on the shin)
local function bands(w, d)
	return {
		{ "box", { w + 0.1, 0.2, d + 0.1 }, { 0, 0.18, 0 }, "white", rel = "shin" },
		{ "box", { w * 0.84 + 0.08, 0.26, d * 0.84 + 0.08 }, { 0, -0.24, 0 }, "black", rel = "shin" },
	}
end

return {
	archetype = "Quadruped",
	name = "Bongo",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "7A2A12", dark = "3A1A10", white = "F2EEE6", inner = "D8B8A8", horn = "3A2C22", tip = "E0D4BC", black = "120E0B", hoof = "1E1612" },
	body = { len = 4.0, w = 1.9, h = 1.85, chest = true, tuck = 0.82 },
	leg = { len = 2.1, thick = 0.56, depth = 0.64, hoofH = 0.32, knee = true, kneeAt = 0.55, out = 0.1, inset = 0.35,
		shape = { taper = 0.55, flare = 1.45, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.78, hoofSlope = 0.65 },
		hind = { thick = 1.08, depth = 1.1, lean = 13, hock = 16 } },
	neck = { len = 1.5, w = 1.05, d = 1.2, angle = 34, at = 0.3, inset = 0.03, taper = 0.78 },
	head = { w = 1.2, h = 1.1, len = 1.3, pitch = 14, up = 0.18, fwd = 0.3,
		muzzle = { w = 0.88, h = 0.7, len = 0.72, v = -0.25, sink = 0.3, taper = { 0.8, { 1, 0.78 } } } },
	tail = { len = 1.1, thick = 0.26, angle = 24, at = 0.3, segments = 2, curve = -6, taper = 0.75, tuft = { thick = 0.36, len = 0.4, color = "dark" } },
	add = {
		Body = body,
		Neck = {
			-- white crescent across the throat
			{ "box", { 0.8, 0.22, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.09, color = "white" },
		},
		Head = head,
		ShinF = bands(0.5, 0.45),
		ShinB = bands(0.545, 0.5),
	},
}
