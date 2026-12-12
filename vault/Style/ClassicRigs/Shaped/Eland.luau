-- Eland (shaped, 2026-11-28 rollout): Animals/Eland.luau with the shaping pass. Quadruped template.
-- Reads as itself by: the biggest, heaviest antelope (deep body, thick legs); a shoulder hump; a big hanging dewlap
-- under the throat ending in a dark tuft; short thick STRAIGHT horns with a spiral ridge, set in a V and raked back.
-- Joints and ends: front leg nearly straight (carpus), hind leg Z (stifle forward, hock back), small dark sloped
-- hooves; thick neck rising at a slant; head nose-down, muzzle narrowing to a black nose; small ears out to the
-- sides; tail hanging in two pieces to a dark tuft; thin pale stripes down the sides.
local head = {
	{ "box", { 0.44, 0.28, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.06, color = "black", mat = "smooth" },
	{ "box", { 0.32, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.11, 0.11, 0.08 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- dark forehead tuft between the horns
	{ "box", { 0.5, 0.36, 0.14 }, on = "skull", face = "front", uv = { 0, 0.72 }, sink = 0.07, color = "dark" },
	-- small ears out to the sides, narrowing to the tip, pale inside
	{ "box", { 0.34, 0.4, 0.62 }, on = "skull", face = "right", uv = { -0.4, 0.5 }, sink = 0.1, rot = { 0, 0, 22 }, color = "base", name = "ear", mirror = true,
		taper = { 0.55, 0.5, axis = "x" } },
	{ "box", { 0.2, 0.22, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.08, color = "inner", mirror = true },
}

-- short thick straight horns: ring / gap pieces stacked on each other's top, each turned 30 degrees about the horn
-- axis (the spiral ridge), thinning to a tapered point; raked back and a little out (a V seen from the front)
local prev
local N = 6
for i = 1, N do
	local f = 1 - 0.35 * (i - 1) / (N - 1)
	local ring = (i % 2 == 1)
	local t = (ring and 0.4 or 0.32) * f
	local p = { "box", { t, t, ring and 0.22 or 0.2 }, color = ring and "horn" or "ridge", mat = "smooth", name = "horn" .. i, mirror = true }
	if i == N then
		p[2] = { 0.26, 0.26, 0.42 }
		p.color, p.taper = "horn", { 0.3, 0.3, axis = "y" }
	end
	if prev then
		p.on, p.face, p.uv, p.sink, p.rot = prev, "top", { 0, 0 }, 0.02, { 0, 30, 0 }
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.38, -0.2 }, 0.12, { 42, 0, -12 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

local body = {
	-- pale belly (forward part: the belly rises toward the rear)
	{ "box", { 1.2, 2.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.07, color = "pale" },
	-- shoulder hump: a mound narrowing upward, over the front legs
	{ "box", { 1.6, 1.6, 0.75 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.12, color = "hump", taper = { 0.75, 0.55, axis = "y" }, bevel = 0.14 },
}
for _, u in { -0.4, -0.15, 0.1, 0.35 } do
	table.insert(body, { "box", { 0.1, 1.2, 0.14 }, on = "body", face = "right", uv = { u, 0.25 }, sink = 0.07, color = "white", mirror = true })
end

return {
	archetype = "Quadruped",
	name = "Eland",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "8C6A44", hump = "7A5B3A", dark = "4A3828", pale = "C8B494", white = "EDE6D6", inner = "D0B89C", horn = "3A2E24", ridge = "54463A", black = "120E0B", hoof = "2A221C" },
	body = { len = 4.6, w = 2.1, h = 2.2, chest = true, tuck = 0.85 },
	leg = { len = 2.3, thick = 0.64, depth = 0.7, hoofH = 0.34, knee = true, kneeAt = 0.55, out = 0.1, inset = 0.35,
		shape = { taper = 0.55, flare = 1.45, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.78, hoofSlope = 0.68 },
		hind = { thick = 1.08, depth = 1.12, lean = 12, hock = 14 } },
	neck = { len = 1.7, w = 1.15, d = 1.4, angle = 34, at = 0.3, inset = 0.03, taper = 0.78 },
	head = { w = 1.2, h = 1.1, len = 1.4, pitch = 14, up = 0.18, fwd = 0.3,
		muzzle = { w = 0.9, h = 0.72, len = 0.75, v = -0.25, sink = 0.3, taper = { 0.8, { 1, 0.78 } } } },
	tail = { len = 1.3, thick = 0.26, angle = 14, at = 0.3, segments = 2, curve = -5, taper = 0.75, tuft = { thick = 0.38, len = 0.45, color = "dark" } },
	add = {
		Body = body,
		Neck = {
			-- big hanging dewlap: a deep flap under the throat, hanging lowest toward the chest, dark tuft at its foot
			{ "box", { 0.32, 1.3, 0.75 }, on = "neck", face = "front", uv = { 0, -0.35 }, sink = 0.12, color = "base", name = "dewlap", taper = { 1, 0.55, axis = "z" } },
			{ "box", { 0.36, 0.4, 0.3 }, on = "dewlap", face = "bottom", uv = { 0, -0.2 }, sink = 0.12, color = "dark" },
		},
		Head = head,
	},
}
