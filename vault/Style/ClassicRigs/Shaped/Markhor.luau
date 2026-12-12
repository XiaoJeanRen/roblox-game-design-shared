-- Markhor (shaped, 2026-11-28 rollout): Animals/Markhor.luau with the shaping pass. Quadruped template.
-- Joints and ends: strong legs, front nearly straight, hind bent (haunch forward, hock back), dark brown legs from
-- the thigh down ending in black hooves; deep chest with a hanging mane, belly rising to the rear; thick neck with a
-- mane down its front; head pitched down, tapered muzzle with a dark nose; sideways ears; short dark tail.
-- Reads as itself: two tall tight corkscrew horns rising in a V (twisted chain, not an arc like the ibex or a curl
-- like the ram); long grey-white beard running into the chest mane; tan body on dark brown legs.
local head = {
	{ "box", { 0.34, 0.22, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.06, color = "black", mat = "smooth" },
	{ "box", { 0.3, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- long shaggy beard hanging from the chin, narrowing down
	{ "box", { 0.66, 0.6, 1.15 }, on = "muzzle", face = "bottom", uv = { 0, -0.1 }, sink = 0.12, color = "mane", taper = { 0.6, 0.75, axis = "-y" } },
	-- ears sticking out sideways
	{ "box", { 0.5, 0.22, 0.36 }, on = "skull", face = "right", uv = { -0.4, 0.3 }, sink = 0.08, rot = { 0, 0, -15 }, color = "base", mirror = true,
		taper = { 1, 0.6, axis = "x" } },
}

-- corkscrew horns flaring out in a V: each piece offset sideways and turned about its own axis; thinning to a point
local N, L = 11, 0.38
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	for i = 1, N do
		local t = 0.36 - 0.018 * (i - 1)
		local r = (i == N) and 0.35 or (t - 0.018) / t
		local p = { "box", { t, L + 0.05, t }, nil, "horn", mat = "smooth", name = "horn" .. tag .. i, taper = { r, r, axis = "y" } }
		if i == 1 then
			p[3], p.rel, p.rot = { 0.3 * side, 0.62, 0.1 }, "skull", { 12, 0, -24 * side }
		else
			p[3], p.rel, p.rot = { 0.2 * side, L * 0.85, 0 }, "horn" .. tag .. (i - 1), { 0, 50 * side, 0 }
		end
		table.insert(head, p)
	end
end

local hoof = { { "box", { 0.07, 0.24, 0.16 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.12, color = "mane", mat = "smooth" } }

return {
	archetype = "Quadruped",
	name = "Markhor",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "B08A58", mane = "BDB7AA", legs = "4E3C2A", horn = "3C342C", black = "120E0B", white = "FFFFFF", hoof = "1E1812" },
	body = { len = 3.6, w = 1.9, h = 1.85, chest = true, tuck = 0.85 },
	leg = { len = 1.9, thick = 0.62, depth = 0.68, hoofH = 0.32, knee = true, kneeAt = 0.52, out = 0.1, inset = 0.3, color = "legs",
		shape = { taper = 0.58, flare = 1.4, shoulder = 0.36, lean = -3, shinLean = 2, shinTaper = 0.8, hoofSlope = 0.72 },
		hind = { thick = 1.05, depth = 1.1, lean = 13, hock = 15 } },
	neck = { len = 1.4, w = 1.1, d = 1.25, angle = 28, at = 0.3, inset = 0.04, taper = 0.82 },
	head = { w = 1.2, h = 1.1, len = 1.25, pitch = 15, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.8, h = 0.66, len = 0.58, v = -0.3, sink = 0.3, taper = { 0.82, { 1, 0.8 } } } },
	tail = { len = 0.55, thick = 0.3, angle = 140, at = 0.3, segments = 2, curve = 10, taper = 0.7, color = "legs" },
	add = {
		Body = {
			-- shaggy chest mane hanging below the chest, narrowing down
			{ "box", { 1.4, 1.2, 0.3 }, on = "body", face = "front", uv = { 0, -0.4 }, sink = 0.1, color = "mane" },
			{ "box", { 1.0, 1.1, 0.55 }, on = "body", face = "bottom", uv = { 0, 0.68 }, sink = 0.12, color = "mane", taper = { 0.7, 0.7, axis = "-y" } },
		},
		Neck = {
			-- mane down the front of the neck
			{ "box", { 0.9, 1.1, 0.3 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.14, color = "mane" },
		},
		Head = head,
		ShinF = hoof,
		ShinB = hoof,
	},
}
