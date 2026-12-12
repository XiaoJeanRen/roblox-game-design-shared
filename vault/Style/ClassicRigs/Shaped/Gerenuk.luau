-- Gerenuk (shaped, 2026-11-28 rollout): Animals/Gerenuk.luau with the shaping pass. Quadruped template.
-- Reads as itself by: an extremely long, thin neck held almost upright with a small wedge head on top; very long
-- thin legs under a small light body; big ears out to the sides; thick short horns curving back and hooking
-- forward at the tip; a red-brown saddle over paler sides, white eye ring.
-- Joints and ends: front leg nearly straight, hind leg Z (haunch forward, hock back), small dark sloped hooves;
-- neck wide at the base and thinning a lot toward the head; head pitched nose-down, long narrow muzzle with a
-- black nose; thin tail in two pieces ending in a black tuft.
local head = {
	{ "box", { 0.3, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.06, color = "black", mat = "smooth" },
	{ "box", { 0.4, 0.24, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "white" },
	-- eyes: white ring then pupil, glint
	{ "box", { 0.28, 0.3, 0.1 }, on = "skull", face = "right", uv = { 0.22, 0.25 }, sink = 0.05, color = "white", name = "ring", mirror = true },
	{ "box", { 0.18, 0.2, 0.1 }, on = "ring", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.07, 0.07, 0.08 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- big ears out to the sides, narrowing, pale inside with a dark rim
	{ "box", { 0.24, 0.6, 0.9 }, on = "skull", face = "right", uv = { -0.4, 0.55 }, sink = 0.1, rot = { 0, 0, 32 }, color = "base", name = "ear", mirror = true,
		taper = { 0.6, 0.55, axis = "x" } },
	{ "box", { 0.4, 0.34, 0.12 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "pale", mirror = true },
}
-- thick short horns: back from the brow, then hooking forward at the tip (ringed)
local prev
local N = 6
for i = 1, N do
	local ring = (i % 2 == 1)
	local f = 1 - 0.35 * (i - 1) / (N - 1)
	local t = (ring and 0.24 or 0.18) * f
	local p = { "box", { t, t, ring and 0.14 or 0.18 }, color = ring and "horn" or "ridge", mat = "smooth", name = "horn" .. i, mirror = true }
	if i == N then
		p[2] = { 0.15, 0.15, 0.3 }
		p.color, p.taper = "horn", { 0.3, 0.3, axis = "y" }
	end
	if prev then
		p.on, p.face, p.uv, p.sink = prev, "top", { 0, 0 }, 0.02
		if i == 3 then p.rot = { 20, 0, 0 } end
		if i >= 5 then p.rot = { -40, 0, 0 } end
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.3, 0 }, 0.1, { 35, 0, -6 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

return {
	archetype = "Quadruped",
	name = "Gerenuk",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "6E3A20", side = "B98A5A", pale = "D8C4A0", black = "120D0A", white = "F2ECE0", hoof = "2A2018", horn = "2E2620", ridge = "4A3C30" },
	body = { len = 3.2, w = 1.2, h = 1.3, tuck = 0.75 },
	leg = { len = 2.9, thick = 0.4, depth = 0.46, hoofH = 0.28, knee = true, kneeAt = 0.55, color = "side", out = 0.08, inset = 0.3,
		shape = { taper = 0.5, flare = 1.4, shoulder = 0.45, lean = -2, shinLean = 2, shinTaper = 0.72, hoofSlope = 0.65 },
		hind = { thick = 1.1, depth = 1.05, lean = 14, hock = 18 } },
	neck = { len = 3.0, w = 0.62, d = 0.72, angle = 14, at = 0.32, inset = 0.03, taper = 0.62 },
	head = { w = 0.8, h = 0.75, len = 1.15, pitch = 32, up = 0.2, fwd = 0.25,
		muzzle = { w = 0.55, h = 0.45, len = 0.55, v = -0.2, sink = 0.25, taper = { 0.75, { 1, 0.75 } } } },
	tail = { len = 0.8, thick = 0.16, angle = 22, at = 0.3, segments = 2, curve = -6, taper = 0.8, tuft = { thick = 0.24, len = 0.26, color = "black" } },
	add = {
		Body = {
			-- paler sides below the red-brown saddle (kept forward of the rising belly), pale belly
			{ "box", { 2.3, 0.38, 0.14 }, on = "body", face = "right", uv = { 0.15, -0.38 }, sink = 0.07, color = "side", mirror = true },
			{ "box", { 0.7, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "pale" },
			{ "box", { 0.7, 0.7, 0.14 }, on = "body", face = "back", uv = { 0, 0.2 }, sink = 0.07, color = "pale" },
		},
		Neck = {
			-- pale throat high on the front of the neck (sink grows with the taper: 0.07 + inset at that height)
			{ "box", { 0.32, 0.7, 0.14 }, on = "neck", face = "front", uv = { 0, 0.45 }, sink = 0.17, color = "pale" },
		},
		Head = head,
	},
}
