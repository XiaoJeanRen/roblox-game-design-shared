-- Ibex (shaped, 2026-11-28 rollout): Animals/Ibex.luau with the shaping pass. Quadruped template.
-- Joints and ends: short stocky climbing legs, front nearly straight, hind bent (haunch forward, hock back), dark
-- shins ending in compact dark hooves; deep chest, belly rising a little to the rear; thick short neck; head pitched
-- down, short tapered muzzle with a dark nose; short dark beard; small sideways ears; short dark tail.
-- Reads as itself: enormous thick horns sweeping up and back in one long arc with raised dark ridge rings (bigger
-- and ridged, unlike the goat's slim scimitar); stocky grey-brown body on short legs; pale belly; dark lower legs.
local head = {
	{ "box", { 0.38, 0.24, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.06, color = "black", mat = "smooth" },
	{ "box", { 0.32, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- short dark beard under the chin, narrowing down
	{ "box", { 0.42, 0.4, 0.5 }, on = "muzzle", face = "bottom", uv = { 0, 0.25 }, sink = 0.12, color = "dark", taper = { 0.6, 0.6, axis = "-y" } },
	-- small ears sticking out sideways
	{ "box", { 0.5, 0.24, 0.38 }, on = "skull", face = "right", uv = { -0.45, 0.35 }, sink = 0.08, rot = { 0, 0, -15 }, color = "base", mirror = true,
		taper = { 1, 0.6, axis = "x" } },
}

-- horns: segment 1 sits on the skull top (rel skull, local +Z = back), each next one rel the previous, turned back;
-- each piece tapers to the next one's size, the last to a blunt point; ridge rings stand proud
local N, L = 9, 0.46
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	for i = 1, N do
		local t = 0.5 - 0.034 * (i - 1)
		local r = (i == N) and 0.5 or (t - 0.034) / t
		local p = { "box", { t, L + 0.06, t }, nil, "horn", mat = "smooth", name = "horn" .. tag .. i, taper = { r, r, axis = "y" } }
		if i == 1 then
			p[3], p.rel, p.rot = { 0.36 * side, 0.72, 0.2 }, "skull", { 38, 0, -9 * side }
		else
			p[3], p.rel, p.rot = { 0, L * 0.92, 0 }, "horn" .. tag .. (i - 1), { 10.5, 0, 0 }
		end
		table.insert(head, p)
		-- ridge ring around the lower part of each piece (front and sides of the horn)
		if i < N then
			table.insert(head, { "box", { t + 0.07, 0.1, t + 0.07 }, { 0, -0.04, 0 }, "ridge", mat = "smooth", rel = "horn" .. tag .. i })
		end
	end
end

local hoof = { { "box", { 0.07, 0.24, 0.16 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.12, color = "black", mat = "smooth" } }

return {
	archetype = "Quadruped",
	name = "Ibex",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "5E4A36", pale = "D8CCB4", dark = "2A2018", horn = "8C7B60", ridge = "6A5A44", black = "120E0B", white = "FFFFFF", hoof = "241C16" },
	body = { len = 3.4, w = 1.9, h = 1.85, chest = true, tuck = 0.88 },
	leg = { len = 1.75, thick = 0.64, depth = 0.7, hoofH = 0.34, knee = true, kneeAt = 0.52, out = 0.1, inset = 0.3, shinColor = "dark",
		shape = { taper = 0.6, flare = 1.45, shoulder = 0.42, lean = -3, shinLean = 2, shinTaper = 0.82, hoofSlope = 0.72 },
		hind = { thick = 1.05, depth = 1.1, lean = 12, hock = 14 } },
	neck = { len = 1.35, w = 1.15, d = 1.3, angle = 32, at = 0.3, inset = 0.04, taper = 0.82 },
	head = { w = 1.25, h = 1.15, len = 1.3, pitch = 16, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.85, h = 0.72, len = 0.6, v = -0.3, sink = 0.3, taper = { 0.82, { 1, 0.8 } } } },
	tail = { len = 0.55, thick = 0.32, angle = 140, at = 0.3, segments = 2, curve = 10, taper = 0.7, color = "dark" },
	add = {
		Body = {
			-- pale belly on the front part of the underside (the rear rises with the tuck)
			{ "box", { 1.0, 2.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.15 }, sink = 0.07, color = "pale" },
			-- dark line along the lower flank, kept forward of the rising belly
			{ "box", { 1.8, 0.2, 0.12 }, on = "body", face = "right", uv = { 0.15, -0.45 }, sink = 0.06, color = "dark", mirror = true },
		},
		Head = head,
		ShinF = hoof,
		ShinB = hoof,
	},
}
