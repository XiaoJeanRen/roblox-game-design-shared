-- Saiga (shaped, 2026-11-28 rollout): Animals/Saiga.luau with the shaping pass. Quadruped template.
-- Reads as itself by: an oversized, bulbous nose that swells over the muzzle and droops over the mouth, nostrils
-- facing down; pale waxy amber horns, ringed, rising almost straight with a slight lyre; a stocky barrel body on
-- shorter legs than the gazelles; pale sandy coat with a white belly.
-- Joints and ends: front leg nearly straight, hind leg Z (haunch forward, hock back), small dark sloped hooves;
-- short thick neck, head carried low over the chest; short rounded ears; short tail in two pieces.
local head = {
	-- bulbous drooping nose: a swelling over the front of the muzzle, then a lip hanging below it
	{ "box", { 0.86, 0.72, 0.5 }, on = "muzzle", face = "front", uv = { 0, -0.05 }, sink = 0.12, color = "nose", name = "bulb", bevel = 0.12 },
	{ "box", { 0.7, 0.42, 0.55 }, on = "bulb", face = "bottom", uv = { 0, 0.3 }, sink = 0.1, color = "nose", name = "droop", bevel = 0.08 },
	{ "box", { 0.18, 0.14, 0.1 }, on = "droop", face = "front", uv = { 0.45, -0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- a crease across the top of the bulb
	{ "box", { 0.8, 0.14, 0.1 }, on = "bulb", face = "top", uv = { 0, 0.1 }, sink = 0.05, color = "crease" },
	-- eyes: dark eye on a pale patch, glint
	{ "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.42, 0.35 }, sink = 0.05, color = "white", name = "ring", mirror = true },
	{ "box", { 0.22, 0.24, 0.09 }, on = "ring", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.08 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- short rounded ears out to the sides, pale inside
	{ "box", { 0.28, 0.32, 0.45 }, on = "skull", face = "right", uv = { -0.55, 0.6 }, sink = 0.1, rot = { 0, 0, 30 }, color = "base", name = "ear", mirror = true,
		taper = { 0.75, 0.7, axis = "x" } },
	{ "box", { 0.16, 0.2, 0.1 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "white", mirror = true },
}
-- pale amber horns: rings chained upward, a slight lean back and out, the upper rings turning in, tapered tip
local prev
local N = 9
for i = 1, N do
	local ring = (i % 2 == 1)
	local f = 1 - 0.35 * (i - 1) / (N - 1)
	local t = (ring and 0.23 or 0.17) * f
	local p = { "box", { t, t, ring and 0.14 or 0.18 }, color = ring and "ridge" or "horn", mat = "smooth", name = "horn" .. i, mirror = true }
	if i == N then
		p[2] = { 0.14, 0.14, 0.32 }
		p.color, p.taper = "horn", { 0.35, 0.35, axis = "y" }
	end
	if prev then
		p.on, p.face, p.uv, p.sink = prev, "top", { 0, 0 }, 0.02
		if i == 6 then p.rot = { 0, 0, 14 } end
		if i == 8 then p.rot = { -8, 0, 10 } end
	else
		p.on, p.face, p.uv, p.sink, p.rot = "skull", "top", { 0.35, 0.05 }, 0.08, { 24, 0, -12 }
	end
	table.insert(head, p)
	prev = "horn" .. i
end

return {
	archetype = "Quadruped",
	name = "Saiga",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "D2B07C", nose = "B48A54", crease = "9C7642", white = "F4EEE0", horn = "F0CC78", ridge = "C08A34", black = "120E0A", hoof = "3A2E22" },
	body = { len = 3.1, w = 1.55, h = 1.55, tuck = 0.85 },
	leg = { len = 1.95, thick = 0.48, depth = 0.52, hoofH = 0.3, knee = true, kneeAt = 0.55, out = 0.08, inset = 0.28,
		shape = { taper = 0.52, flare = 1.4, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.75, hoofSlope = 0.65 },
		hind = { thick = 1.1, depth = 1.05, lean = 12, hock = 16 } },
	neck = { len = 1.2, w = 0.9, d = 1.0, angle = 40, at = 0.25, inset = 0.04, taper = 0.85 },
	head = { w = 1.1, h = 1.0, len = 1.1, pitch = 22, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.9, h = 0.85, len = 0.6, v = -0.1, sink = 0.3 } },
	tail = { len = 0.6, thick = 0.24, angle = 25, at = 0.3, segments = 2, curve = -6, taper = 0.75 },
	add = {
		Body = {
			{ "box", { 0.7, 1.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "white" },
			{ "box", { 2.0, 0.3, 0.14 }, on = "body", face = "right", uv = { 0.2, -0.55 }, sink = 0.07, color = "white", mirror = true },
			{ "box", { 0.8, 0.8, 0.14 }, on = "body", face = "back", uv = { 0, 0.2 }, sink = 0.07, color = "white" },
		},
		Head = head,
	},
}
