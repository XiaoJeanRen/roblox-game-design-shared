-- Gazelle (shaped, 2026-11-28 rollout): Animals/Gazelle.luau with the shaping pass. Quadruped template.
-- Thomson's gazelle. Reads as itself by: smallest and slightest of the row; a bold black band along each side
-- between the sandy back and a white lower flank; white rump framed by black edges and a black tail; white eye
-- ring with a dark cheek stripe; short ridged horns that sweep back and tip forward (an S).
-- Joints and ends: front leg nearly straight, hind leg Z (haunch forward, hock back), small dark pointed hooves;
-- slim neck rising at a slant; head nose-down, muzzle narrowing to a black nose; ears angled out, narrowing,
-- white inside; short black tail in two pieces, hanging.
local head = {
	{ "box", { 0.32, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.06, color = "black", mat = "smooth" },
	{ "box", { 0.48, 0.26, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "white" },
	-- white eye patch, black eye on it, glint
	{ "box", { 0.34, 0.4, 0.12 }, on = "skull", face = "front", uv = { 0.58, 0.25 }, sink = 0.06, color = "white", name = "ring", mirror = true },
	{ "box", { 0.24, 0.28, 0.1 }, on = "ring", face = "front", uv = { 0, -0.05 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- dark cheek stripe running from the eye toward the mouth, with a pale stripe above it
	{ "box", { 0.75, 0.16, 0.12 }, on = "skull", face = "right", uv = { 0.1, -0.2 }, sink = 0.06, color = "stripe", mirror = true },
	{ "box", { 0.75, 0.14, 0.12 }, on = "skull", face = "right", uv = { 0.1, 0.12 }, sink = 0.06, color = "white", mirror = true },
	-- ears angled out and up, narrowing, white inside
	{ "box", { 0.28, 0.36, 0.62 }, on = "skull", face = "right", uv = { -0.5, 0.6 }, sink = 0.1, rot = { 0, 0, 35 }, color = "base", name = "ear", mirror = true,
		taper = { 0.5, 0.45, axis = "x" } },
	{ "box", { 0.16, 0.2, 0.12 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "white", mirror = true },
}
-- short ridged horns: rings chained upward and raked back, the last two tipped forward, a tapered tip
local prev
local N = 7
for i = 1, N do
	local ring = (i % 2 == 1)
	local f = 1 - 0.35 * (i - 1) / (N - 1)
	local t = (ring and 0.26 or 0.19) * f
	local p = { "box", { t, t, ring and 0.16 or 0.2 }, color = ring and "horn" or "ridge", mat = "smooth", name = "horn" .. i, mirror = true }
	if i == N then
		p[2] = { 0.16, 0.16, 0.34 }
		p.color, p.taper = "horn", { 0.3, 0.3, axis = "y" }
	end
	if prev then
		p.on, p.face, p.uv, p.sink = prev, "top", { 0, 0 }, 0.02
		if i >= 5 then p.rot = { -24, 0, 0 } end
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.35, -0.2 }, 0.1, { 55, 0, -6 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

return {
	archetype = "Quadruped",
	name = "Gazelle",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "BD8746", white = "F6F0E4", stripe = "1A120C", horn = "2E2620", ridge = "5A4A3A", black = "100C0A", hoof = "2A221C" },
	body = { len = 3.0, w = 1.3, h = 1.4, tuck = 0.8 },
	leg = { len = 2.4, thick = 0.44, depth = 0.5, hoofH = 0.3, knee = true, kneeAt = 0.55, out = 0.1, inset = 0.3,
		shape = { taper = 0.5, flare = 1.4, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.72, hoofSlope = 0.65 },
		hind = { thick = 1.1, depth = 1.05, lean = 14, hock = 18 } },
	neck = { len = 1.6, w = 0.75, d = 0.85, angle = 24, at = 0.3, inset = 0.02, taper = 0.75 },
	head = { w = 1.0, h = 0.9, len = 1.15, pitch = 15, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.7, h = 0.54, len = 0.55, v = -0.22, sink = 0.3, taper = { 0.75, { 1, 0.75 } } } },
	tail = { len = 0.7, thick = 0.22, angle = 30, at = 0.3, segments = 2, curve = -8, taper = 0.75, color = "black" },
	add = {
		Body = {
			-- bold black band, white lower flank (forward part: the belly rises toward the rear), white belly
			{ "box", { 2.7, 0.36, 0.18 }, on = "body", face = "right", uv = { 0, -0.18 }, sink = 0.07, color = "stripe", mirror = true },
			{ "box", { 2.0, 0.3, 0.14 }, on = "body", face = "right", uv = { 0.22, -0.55 }, sink = 0.08, color = "white", mirror = true },
			{ "box", { 0.8, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "white" },
			-- white rump with black edges
			{ "box", { 0.76, 0.85, 0.14 }, on = "body", face = "back", uv = { 0, 0.15 }, sink = 0.07, color = "white" },
			{ "box", { 0.12, 0.85, 0.2 }, on = "body", face = "back", uv = { 0.68, 0.15 }, sink = 0.08, color = "stripe", mirror = true },
		},
		Neck = {
			{ "box", { 0.44, 0.5, 0.14 }, on = "neck", face = "front", uv = { 0, 0.55 }, sink = 0.1, color = "white" },
		},
		Head = head,
	},
}
