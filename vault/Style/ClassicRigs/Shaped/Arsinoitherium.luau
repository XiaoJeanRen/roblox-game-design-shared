-- Arsinoitherium (shaped, 2026-11-28 rollout): Animals/Arsinoitherium.luau with the shaping pass. Quadruped template.
-- Reads as itself by: two huge dark cone horns side by side on the snout, rising up and forward and spreading a
-- little apart; two small knob horns behind them; a deep rhino-sized body with a raised shoulder; brown-grey skin.
-- Not the Rhino: twin horns side by side (not one behind the other), no armour folds.
-- Joints and ends: thick pillar legs, front nearly straight, hind with a slight Z, wide feet with pale nails; short
-- neck, the head carried forward and a little down; small upright ears; short tail in two pieces.
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	-- broad blunt nails (elephant-like) on the round pillar foot
	table.insert(nails, { "box", { 0.32, 0.26, 0.14 }, on = "hoof", face = "front", uv = { u, 0.1 }, sink = 0.08, color = "nail", mat = "smooth",
		taper = { 0.85, 0.85, axis = "-z" } })
end

local head = {
	-- twin horns, written left and right separately: the tip leans forward and a little outward
	{ "box", { 0.8, 1.0, 2.0 }, on = "skull", face = "top", uv = { 0.33, 0.45 }, sink = 0.15, color = "horn", mat = "smooth", bevel = 0.08,
		taper = { { -0.1, 0.5 }, { 1.0, -0.2 }, axis = "y" } },
	{ "box", { 0.8, 1.0, 2.0 }, on = "skull", face = "top", uv = { -0.33, 0.45 }, sink = 0.15, color = "horn", mat = "smooth", bevel = 0.08,
		taper = { { 0.5, -0.1 }, { 1.0, -0.2 }, axis = "y" } },
	-- small knob horns behind
	{ "box", { 0.42, 0.42, 0.4 }, on = "skull", face = "top", uv = { 0.3, -0.4 }, sink = 0.1, color = "horn", mat = "smooth", mirror = true,
		taper = { 0.45, 0.45, axis = "y" } },
	-- nostrils and mouth line
	{ "box", { 0.2, 0.2, 0.08 }, on = "muzzle", face = "front", uv = { 0.5, 0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	{ "box", { 1.0, 0.1, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.5 }, sink = 0.04, color = "dark", mat = "smooth" },
	-- eyes on the skull sides
	{ "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.1, 0.1 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
	-- small upright ears
	{ "box", { 0.42, 0.28, 0.55 }, on = "skull", face = "top", uv = { 0.8, -0.8 }, sink = 0.1, color = "base", mirror = true,
		taper = { 0.4, 0.5, axis = "y" } },
}

return {
	archetype = "Quadruped",
	name = "Arsinoitherium",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "5E5044", dark = "3A3029", horn = "2C2420", nail = "B0A288", black = "120E0A", white = "FFFFFF", hoof = "443A32" },
	body = { len = 4.8, w = 2.7, h = 2.3, tuck = 0.88 },
	-- graviportal pillars (owner rule 2026-11-28): thick ~0.48 x body width, near-straight columns, vertical
	leg = { len = 1.7, thick = 1.3, depth = 1.25, hoofH = 0.4, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.35,
		shape = { taper = 0.9, flare = 1.12, shoulder = 0.45, lean = 0, shinLean = 0, shinTaper = 0.96, hoofSlope = 0.85 },
		hind = { thick = 1.0, depth = 1.0, lean = 2, hock = 2 } },
	neck = { len = 1.2, w = 1.9, d = 1.8, angle = 68, at = 0.15, inset = 0.03, taper = 0.92 },
	head = { w = 2.2, h = 1.8, len = 2.1, pitch = 12, up = 0.15, fwd = 0.3,
		muzzle = { w = 1.5, h = 1.0, len = 0.7, v = -0.3, sink = 0.3, taper = { 0.9, { 1, 0.85 } } } },
	tail = { len = 0.9, thick = 0.3, angle = 20, at = 0.3, segments = 2, curve = -6, taper = 0.6 },
	add = {
		Body = {
			-- raised shoulder, sloping back
			{ "box", { 2.3, 1.6, 0.9 }, on = "body", face = "top", uv = { 0, 0.42 }, sink = 0.1, color = "base", bevel = 0.12,
				taper = { 0.85, { 0.9, 0.35 }, axis = "y" } },
		},
		Head = head,
		ShinF = nails,
		ShinB = nails,
	},
}
