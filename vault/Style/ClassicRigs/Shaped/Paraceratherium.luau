-- Paraceratherium (shaped, 2026-11-28 rollout, round 2): Animals/Paraceratherium.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a massive deep barrel body on tall thick pillar legs (much heavier than a horse), with a
-- tapered chest and a slight shoulder hump; a thick neck carried low and forward, wide at the base, faked into a
-- curve by a root piece and a bend piece; a long heavy hornless head with a deep tapered snout and a hanging
-- prehensile upper lip; small ears; short tail. Grey-brown giant rhino relative, darker saddle on the back.
-- Joints and ends: pillar legs, front straight, hind with a slight Z, three-toed feet with three pale nails;
-- small round ears; short thin tail in two pieces with a dark tuft.
-- Template gap: no neck chain; the curve is two fixed tapered boxes in add.Neck (rel = "neck").
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	-- broad blunt nails (elephant-like) on the round pillar foot
	table.insert(nails, { "box", { 0.34, 0.26, 0.14 }, on = "hoof", face = "front", uv = { u, 0.12 }, sink = 0.08, color = "nail", mat = "smooth",
		taper = { 0.85, 0.85, axis = "-z" } })
end

local BL, BW, BH = 6.4, 3.0, 3.1
local NL = 3.2

return {
	archetype = "Quadruped",
	name = "Paraceratherium",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "4E443A", dark = "2E2822", pale = "7A6E60", nail = "A89A84", black = "120D0A", white = "F2ECE0", hoof = "2A2018" },
	body = { len = BL, w = BW, h = BH, tuck = 0.74 },
	-- graviportal pillars (owner rule 2026-11-28): thick ~0.47 x body width, near-straight columns, vertical
	leg = { len = 3.3, thick = 1.4, depth = 1.35, hoofH = 0.42, knee = true, kneeAt = 0.5, out = 0.05, inset = 0.35,
		shape = { taper = 0.9, flare = 1.12, shoulder = 0.42, lean = 0, shinLean = 0, shinTaper = 0.96, hoofSlope = 0.85 },
		hind = { thick = 1.0, depth = 1.0, lean = 2, hock = 2 } },
	neck = { len = NL, w = 1.9, d = 2.3, angle = 58, at = 0.22, inset = 0.02, taper = 0.62 },
	head = { w = 1.45, h = 1.5, len = 2.8, pitch = 14, up = 0.12, fwd = 0.32,
		muzzle = { w = 1.15, h = 1.25, len = 1.1, v = -0.2, sink = 0.3, taper = { 0.88, { 1, 0.7 } } } },
	tail = { len = 0.9, thick = 0.24, angle = 30, at = 0.4, segments = 2, curve = -6, taper = 0.75, tuft = { thick = 0.34, len = 0.3, color = "dark" } },
	add = {
		Body = {
			-- rounded chest: a prow on the body front narrowing forward
			{ "box", { BW - 0.2, BH - 0.3, 1.2 }, { 0, 0.05, -BL / 2 - 0.35 }, "base", rel = "body", bevel = 0.14,
				taper = { 0.72, 0.78, axis = "-z" } },
			-- barrel: the flanks bulge out past the body and round in toward the belly
			{ "box", { BW + 0.24, 1.7, BL - 2.0 }, { 0, -0.3, -0.1 }, "base", rel = "body", bevel = 0.14,
				taper = { 0.78, 1, axis = "-y" } },
			-- rounded haunches: a cap on the body rear narrowing backward, under the tail root
			{ "box", { BW - 0.3, 2.0, 0.7 }, { 0, -0.3, BL / 2 + 0.2 }, "base", rel = "body", bevel = 0.14,
				taper = { 0.75, 0.7, axis = "z" } },
			-- deep chest and belly sagging below the body line in front, rounding off underneath
			{ "box", { BW - 0.6, 0.8, BL * 0.5 }, { 0, -BH / 2 - 0.1, -0.7 }, "base", rel = "body", bevel = 0.14,
				taper = { 0.75, 0.6, axis = "-y" } },
			-- slight shoulder hump: stacked tapered boxes over the withers
			{ "box", { BW - 0.4, 2.6, 0.8 }, on = "body", face = "top", uv = { 0, 0.42 }, sink = 0.12, color = "base", bevel = 0.12, name = "hump",
				taper = { 0.8, 0.4, axis = "y" } },
			-- darker saddle across the back behind the hump
			{ "box", { 2.3, 3.0, 0.14 }, on = "body", face = "top", uv = { 0, -0.3 }, sink = 0.07, color = "dark" },
		},
		Neck = {
			-- thick root blending the neck into the chest, angled further forward than the neck
			{ "box", { 2.0, 1.5, 2.3 }, { 0, -0.95, -0.2 }, "base", rel = "neck", rot = { -16, 0, 0 }, bevel = 0.14,
				taper = { 0.9, 0.88, axis = "y" } },
			-- bend near the head end, turned further forward: fakes the curve so the head is carried forward
			{ "box", { 1.38, 1.5, 1.6 }, { 0, 1.2, -0.24 }, "base", rel = "neck", rot = { -20, 0, 0 }, bevel = 0.12,
				taper = { 0.88, 0.88, axis = "y" } },
		},
		Head = {
			-- prehensile upper lip hanging over the mouth front, narrowing at the bottom
			{ "box", { 0.8, 0.7, 0.3 }, on = "muzzle", face = "front", uv = { 0, -0.25 }, sink = 0.08, color = "dark", mat = "smooth", name = "lip",
				taper = { 0.75, { 0.6, 1 }, axis = "-y" } },
			{ "box", { 0.12, 0.14, 0.06 }, on = "lip", face = "front", uv = { 0.5, 0.55 }, sink = 0.02, color = "black", mat = "smooth", mirror = true },
			-- mouth line
			{ "box", { 0.8, 0.07, 0.08 }, on = "muzzle", face = "right", uv = { 0, -0.6 }, sink = 0.07, color = "black", mat = "smooth", mirror = true },
			-- eyes: pale ring then pupil
			{ "box", { 0.32, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.2, 0.25 }, color = "pale", name = "patch", mirror = true },
			{ "box", { 0.18, 0.2, 0.06 }, on = "patch", face = "right", uv = { 0.1, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true },
			-- small round ears at the back of the skull
			{ "box", { 0.3, 0.24, 0.38 }, on = "skull", face = "top", uv = { 0.45, -0.6 }, sink = 0.1, color = "dark", mirror = true,
				taper = { 0.6, 0.6, axis = "y" } },
		},
		ShinF = nails,
		ShinB = nails,
	},
}
