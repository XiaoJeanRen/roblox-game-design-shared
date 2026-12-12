-- Chalicotherium (shaped, 2026-11-28 rollout): Animals/Chalicotherium.luau with the shaping pass. Quadruped template.
-- Joints and ends: long heavy forelimbs, nearly straight, walking on the knuckles with big curved claws pointing
-- forward and hooking down; short crouched hind legs (strong Z: stifle well forward, hock back) on small hooves;
-- neck set high on the shoulders, tapering to a long horse-like head; short tail.
-- Reads as itself: back sloping steeply from a tall shoulder hump down to low hips (stacked tapered blocks);
-- thick front legs much heavier than the hind ones; big pale smooth claws; horse-like head with upright ears;
-- faint dark stripes on the rump.
-- Template gap: front and hind legs share one length, so the long-forelimb look comes from the shoulder hump,
-- thicker front legs and strongly bent hind legs.
local body = {
	-- shoulder hump falling to the rump: stacked tapered blocks on the front of the back
	{ "box", { 1.9, 1.7, 0.95 }, on = "body", face = "top", uv = { 0, 0.42 }, sink = 0.12, color = "base", name = "hump", bevel = 0.14,
		taper = { 0.85, 0.7, axis = "y" } },
	{ "box", { 1.45, 1.0, 0.6 }, on = "hump", face = "top", uv = { 0, 0.05 }, sink = 0.12, color = "base", name = "hump2", bevel = 0.12,
		taper = { 0.8, 0.6, axis = "y" } },
	{ "box", { 1.8, 1.3, 0.4 }, on = "body", face = "top", uv = { 0, -0.15 }, sink = 0.12, color = "base", bevel = 0.12,
		taper = { 0.9, 0.6, axis = "y" } },
	-- dark crest along the hump top
	{ "box", { 0.3, 0.55, 0.22 }, on = "hump2", face = "top", uv = { 0, 0 }, sink = 0.1, color = "dark", taper = { 0.7, 0.7, axis = "y" } },
}
-- faint dark vertical stripes on the rump (rear part of the body side)
for _, u in { -0.85, -0.65, -0.45 } do
	table.insert(body, { "box", { 0.14, 0.9, 0.14 }, on = "body", face = "right", uv = { u, 0.3 }, sink = 0.07, color = "dark", mirror = true })
end

-- big curved claws on the front feet: a flat-bottomed claw forward from the foot, the tip hanging down from its
-- front edge (unrotated, tapered), set high enough to stay off the ground in the stride
local claws = {}
for i, u in { -0.5, 0.5 } do
	table.insert(claws, { "box", { 0.22, 0.24, 0.55 }, on = "hoof", face = "front", uv = { u, 0.45 }, sink = 0.08, color = "claw", mat = "smooth", name = "claw" .. i,
		taper = { 0.75, { 1, 0.55 }, axis = "-z" } })
	table.insert(claws, { "box", { 0.15, 0.12, 0.16 }, on = "claw" .. i, face = "bottom", uv = { 0, 0.75 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.5, 0.5, axis = "-y" } })
end
local hindToe = {
	{ "box", { 0.08, 0.26, 0.14 }, on = "hoof", face = "front", uv = { 0, 0.05 }, sink = 0.1, color = "black", mat = "smooth" },
}

return {
	archetype = "Quadruped",
	name = "Chalicotherium",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "5A4A3A", dark = "362A20", claw = "C4B89C", black = "120E0A", white = "FFFFFF", hoof = "3A3028", nose = "2A221B" },
	body = { len = 3.9, w = 2.0, h = 1.6, tuck = 0.85 },
	leg = { len = 2.0, thick = 0.85, depth = 0.9, knee = true, kneeAt = 0.5, hoofH = 0.5, out = 0.1, inset = 0.25,
		shape = { taper = 0.68, flare = 1.4, shoulder = 0.5, lean = -2, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 0.85, depth = 1.0, lean = 26, hock = 22 } },
	neck = { len = 1.6, w = 1.15, d = 1.3, angle = 45, at = 0.65, inset = 0.03, taper = 0.78 },
	head = { w = 1.25, h = 1.25, len = 1.9, pitch = 25, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.0, h = 0.95, len = 1.0, v = -0.25, sink = 0.3, taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 0.8, thick = 0.3, angle = 25, at = 0.3, segments = 2, curve = -5, taper = 0.6 },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.2, 0.22, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.3 }, color = "nose", mat = "smooth", mirror = true },
			{ "box", { 0.6, 0.08, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.03, color = "nose", mat = "smooth" },
			{ "box", { 0.32, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.08 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- horse-like upright ears tapering to a point
			{ "box", { 0.32, 0.28, 0.6 }, on = "skull", face = "top", uv = { 0.58, -0.65 }, sink = 0.1, color = "base", mirror = true, taper = { 0.4, 0.5, axis = "y" } },
		},
		ShinF = claws,
		ShinB = hindToe,
	},
}
