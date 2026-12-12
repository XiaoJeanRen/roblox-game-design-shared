-- Goat (shaped, 2026-11-28 rollout): Animals/Goat.luau with the shaping pass. Quadruped template.
-- Joints and ends: front legs nearly straight (carpus bends back), hind legs Z-shaped (stifle forward, hock back),
-- slim tan shins ending in small dark cloven hooves with a sloped front; light body, belly rising to the rear;
-- neck rising at a slant, tapering to a small head pitched nose-down; muzzle narrowing to a dark nose; floppy side
-- ears; short tail flicked up.
-- Reads as itself: slim smooth scimitar horns sweeping straight back (thin, no ridges, unlike the ibex), pointed
-- tan chin beard, tan saddle and tan lower legs on a white body, floppy ears.
local head = {
	{ "box", { 0.42, 0.26, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.06, color = "nose", mat = "smooth" },
	{ "box", { 0.34, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
	-- pointed chin beard hanging under the muzzle (muzzle bottom stays flat: taper bottom factor 1)
	{ "box", { 0.4, 0.4, 0.85 }, on = "muzzle", face = "bottom", uv = { 0, 0.3 }, sink = 0.12, color = "tan",
		taper = { 0.45, 0.6, axis = "-y" } },
	-- floppy ears out to the sides and a little down, narrowing to the tip, pink inside
	{ "box", { 0.75, 0.3, 0.5 }, on = "skull", face = "right", uv = { -0.25, 0.25 }, sink = 0.1, rot = { 0, 0, -22 }, color = "base", name = "ear", mirror = true,
		taper = { 1, 0.6, axis = "x" } },
	{ "box", { 0.4, 0.16, 0.12 }, on = "ear", face = "front", uv = { -0.1, 0 }, sink = 0.07, color = "ear", mirror = true },
}

-- scimitar horns: a short `rel` chain from the skull top, each piece turned further back, thinning to a point
local N, L = 5, 0.42
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	for i = 1, N do
		local t = 0.26 - 0.03 * (i - 1)
		local r = (i == N) and 0.35 or (t - 0.03) / t
		local p = { "box", { t, L + 0.06, t * 1.15 }, nil, "horn", mat = "smooth", name = "horn" .. tag .. i, taper = { r, r, axis = "y" } }
		if i == 1 then
			p[3], p.rel, p.rot = { 0.3 * side, 0.68, 0.15 }, "skull", { 30, 0, -6 * side }
		else
			p[3], p.rel, p.rot = { 0, L * 0.9, 0 }, "horn" .. tag .. (i - 1), { 19, 0, 0 }
		end
		table.insert(head, p)
	end
end

local hoof = { { "box", { 0.07, 0.26, 0.16 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.12, color = "black", mat = "smooth" } }

return {
	archetype = "Quadruped",
	name = "Goat",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "F2EEE6", tan = "B98A52", horn = "6E604C", nose = "2A201A", black = "120D0A", white = "FFFFFF", hoof = "3A3029", ear = "E8B9A8" },
	body = { len = 3.5, w = 1.8, h = 1.8, tuck = 0.82 },
	leg = { len = 2.1, thick = 0.6, depth = 0.66, hoofH = 0.34, knee = true, kneeAt = 0.55, out = 0.1, inset = 0.3, shinColor = "tan",
		shape = { taper = 0.55, flare = 1.4, shoulder = 0.42, lean = -3, shinLean = 2, shinTaper = 0.8, hoofSlope = 0.7 },
		hind = { thick = 1.05, depth = 1.1, lean = 14, hock = 16 } },
	neck = { len = 1.9, w = 0.95, d = 1.05, angle = 24, at = 0.3, inset = 0.02, taper = 0.78 },
	head = { w = 1.25, h = 1.15, len = 1.45, pitch = 14, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.9, h = 0.78, len = 0.75, v = -0.25, sink = 0.3, taper = { 0.8, { 1, 0.78 } } } },
	tail = { len = 0.7, thick = 0.36, angle = 150, at = 0.3, segments = 2, curve = -12, taper = 0.6, color = "tan" },
	add = {
		Body = {
			-- tan saddle along the back
			{ "box", { 0.85, 2.2, 0.14 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "tan" },
		},
		Head = head,
		ShinF = hoof,
		ShinB = hoof,
	},
}
