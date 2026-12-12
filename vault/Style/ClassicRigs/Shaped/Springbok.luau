-- Springbok (shaped, 2026-11-28 rollout): Animals/Springbok.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a white face with a dark brown stripe from the eye to the mouth corner; a broad dark
-- red-brown band along each side between the tan back and the white lower flank; short ringed horns that rise
-- and hook inward at the tips (a heart / lyre from the front); white rump and a dark tail.
-- Joints and ends: front leg nearly straight, hind leg Z (haunch forward, hock back), small dark sloped hooves;
-- neck rising at a slant, tapering; head nose-down, muzzle narrowing to a dark nose; ears out to the sides,
-- narrowing, white inside; short tail in two pieces.
local head = {
	-- white face plate on the skull front, white muzzle top
	{ "box", { 0.78, 0.6, 0.14 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "white", name = "face" },
	{ "box", { 0.5, 0.14, 0.48 }, on = "muzzle", face = "top", uv = { 0, 0.05 }, sink = 0.1, color = "white" },
	{ "box", { 0.3, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.06, color = "nose", mat = "smooth" },
	-- eye on a pale patch, glint
	{ "box", { 0.3, 0.34, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.2 }, sink = 0.06, color = "white", name = "ring", mirror = true },
	{ "box", { 0.2, 0.24, 0.1 }, on = "ring", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- dark brown stripe from the eye down to the mouth corner, continued on the muzzle side
	{ "box", { 0.62, 0.16, 0.14 }, on = "skull", face = "right", uv = { 0.15, -0.3 }, sink = 0.08, color = "band", mirror = true },
	{ "box", { 0.34, 0.14, 0.14 }, on = "muzzle", face = "right", uv = { 0.1, -0.22 }, sink = 0.1, color = "band", mirror = true },
	-- ears out to the sides, narrowing, white inside
	{ "box", { 0.28, 0.36, 0.64 }, on = "skull", face = "right", uv = { -0.5, 0.6 }, sink = 0.1, rot = { 0, 0, 40 }, color = "base", name = "ear", mirror = true,
		taper = { 0.5, 0.45, axis = "x" } },
	{ "box", { 0.16, 0.2, 0.12 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "white", mirror = true },
}
-- short horns: rise and lean back a little, then the upper rings turn inward toward each other, tapered tip
local prev
local N = 7
for i = 1, N do
	local ring = (i % 2 == 1)
	local f = 1 - 0.35 * (i - 1) / (N - 1)
	local t = (ring and 0.25 or 0.18) * f
	local p = { "box", { t, t, ring and 0.16 or 0.2 }, color = ring and "horn" or "ridge", mat = "smooth", name = "horn" .. i, mirror = true }
	if i == N then
		p[2] = { 0.15, 0.15, 0.32 }
		p.color, p.taper = "horn", { 0.3, 0.3, axis = "y" }
	end
	if prev then
		p.on, p.face, p.uv, p.sink = prev, "top", { 0, 0 }, 0.02
		if i == 4 then p.rot = { -8, 0, 22 } end
		if i == 6 then p.rot = { -10, 0, 26 } end
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.3, -0.25 }, 0.1, { 30, 0, -22 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

return {
	archetype = "Quadruped",
	name = "Springbok",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "9C6C3A", white = "F6F0E4", band = "4A2412", horn = "1E1814", ridge = "4A3C30", black = "100C0A", nose = "2A1E18", hoof = "2A221C" },
	body = { len = 3.2, w = 1.4, h = 1.5, tuck = 0.8 },
	leg = { len = 2.3, thick = 0.46, depth = 0.52, hoofH = 0.3, knee = true, kneeAt = 0.55, out = 0.1, inset = 0.3,
		shape = { taper = 0.5, flare = 1.4, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.72, hoofSlope = 0.65 },
		hind = { thick = 1.1, depth = 1.05, lean = 13, hock = 17 } },
	neck = { len = 1.5, w = 0.8, d = 0.9, angle = 26, at = 0.3, inset = 0.02, taper = 0.78 },
	head = { w = 0.95, h = 0.9, len = 1.1, pitch = 15, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.66, h = 0.54, len = 0.55, v = -0.22, sink = 0.3, taper = { 0.78, { 1, 0.78 } } } },
	tail = { len = 0.6, thick = 0.22, angle = 25, at = 0.3, segments = 2, curve = -6, taper = 0.7, color = "band" },
	add = {
		Body = {
			-- broad dark band, white lower flank (forward part), white belly, white rump
			{ "box", { 2.9, 0.44, 0.18 }, on = "body", face = "right", uv = { 0, -0.25 }, sink = 0.07, color = "band", mirror = true },
			{ "box", { 2.1, 0.26, 0.14 }, on = "body", face = "right", uv = { 0.2, -0.6 }, sink = 0.08, color = "white", mirror = true },
			{ "box", { 0.9, 1.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "white" },
			{ "box", { 0.85, 0.9, 0.14 }, on = "body", face = "back", uv = { 0, 0.15 }, sink = 0.07, color = "white" },
		},
		Neck = {
			{ "box", { 0.48, 0.5, 0.14 }, on = "neck", face = "front", uv = { 0, 0.5 }, sink = 0.1, color = "white" },
		},
		Head = head,
	},
}
