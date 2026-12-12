-- Ram (shaped, 2026-11-28 rollout): Animals/Ram.luau with the shaping pass. Quadruped template.
-- Bighorn ram. Joints and ends: short sturdy legs, front nearly straight, hind bent (haunch forward, hock back),
-- dark lower legs ending in dark cloven hooves; barrel body with a deep chest, belly rising a little to the rear;
-- thick short neck carrying the heavy head over the chest; head pitched down, white tapered muzzle; short dark tail.
-- Reads as itself: massive smooth horns that curl up, back, down behind the cheek and forward again (a curl, not
-- an arc or a corkscrew); white rump patch and muzzle on a tan-brown short-haired body (no wool, unlike the sheep);
-- thick neck.
local head = {
	{ "box", { 0.3, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.06, color = "nose", mat = "smooth" },
	{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.66, 0.5 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
}

-- curl horns (follow-up 2026-11-28): a rel arc chain in a vertical plane beside the skull (rel skull, local +Z =
-- back). Piece 1 leaves the skull's upper side corner pointing back (75 degrees), each next piece turns STEP
-- degrees further, so the horn sweeps back, down behind the eye and forward to the cheek: the coil sits beside the
-- head with its centre near eye height, behind and outside the eye (not above the head). Each piece tapers to the
-- next one's size, the last to a blunt point; darker growth rings on the middle pieces.
local N, L, STEP = 7, 0.34, 38
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	for i = 1, N do
		local t = 0.56 - 0.045 * (i - 1)
		local r = (i == N) and 0.4 or (t - 0.045) / t
		local p = { "box", { t, L + 0.06, t }, nil, "horn", mat = "smooth", name = "horn" .. tag .. i, taper = { r, r, axis = "y" } }
		if i == 1 then
			p[3], p.rel, p.rot = { 0.86 * side, 0.3, 0.15 }, "skull", { 75, 0, 0 }
		else
			p[3], p.rel, p.rot = { 0, L * 0.92, 0 }, "horn" .. tag .. (i - 1), { STEP, 0, 0 }
		end
		table.insert(head, p)
		if i >= 2 and i <= 5 then
			table.insert(head, { "box", { t + 0.07, 0.1, t + 0.07 }, { 0, -0.04, 0 }, "ridge", mat = "smooth", rel = "horn" .. tag .. i })
		end
	end
end

local hoof = { { "box", { 0.07, 0.24, 0.16 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.12, color = "pale", mat = "smooth" } }

return {
	archetype = "Quadruped",
	name = "Ram",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "8A6038", white = "F2ECE0", pale = "D9C6A6", dark = "3E2A1C", horn = "CDB68C", ridge = "86704A",
		black = "141010", nose = "3A2C26", hoof = "1E1612" },
	body = { len = 3.5, w = 2.1, h = 1.95, chest = true, tuck = 0.88 },
	leg = { len = 1.5, thick = 0.64, depth = 0.7, hoofH = 0.34, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.3, shinColor = "dark",
		shape = { taper = 0.6, flare = 1.4, shoulder = 0.4, lean = -3, shinLean = 2, shinTaper = 0.82, hoofSlope = 0.72 },
		hind = { thick = 1.05, depth = 1.1, lean = 12, hock = 14 } },
	neck = { len = 1.25, w = 1.35, d = 1.5, angle = 40, at = 0.3, inset = 0.05, taper = 0.85 },
	head = { w = 1.45, h = 1.3, len = 1.4, pitch = 15, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.95, h = 0.75, len = 0.7, v = -0.3, sink = 0.3, color = "white", taper = { 0.82, { 1, 0.8 } } } },
	tail = { len = 0.6, thick = 0.34, angle = 25, at = 0.3, segments = 2, curve = -8, taper = 0.7, color = "dark" },
	add = {
		Body = {
			-- white rump patch on the back end, pale belly on the front part of the underside
			{ "box", { 1.8, 1.4, 0.14 }, on = "body", face = "back", uv = { 0, 0.05 }, sink = 0.07, color = "white" },
			{ "box", { 0.9, 1.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "pale" },
		},
		Head = head,
		ShinF = hoof,
		ShinB = hoof,
	},
}
