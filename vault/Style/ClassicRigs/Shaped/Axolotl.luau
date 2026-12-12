-- Axolotl (shaped, 2026-11-28 rollout): pale pink axolotl. Reads as itself by: a wide flat head wider than the
-- body with a broad upturned smile and small dot eyes, three feathery dark-pink gill stalks fanning out on each
-- side of the head, thin short sprawled legs with four slender fingers, and a tall thin fin running from the
-- back along the tail, narrowing with it.
-- Joints and ends: thin legs out sideways to an elbow / knee, short lower leg, small flat foot with thin fingers
-- (no claws); no neck; rounded wide snout; tail flattened sideways by its fin, ending in a soft point.
-- Gait: sprawl walk (QuadrupedS).
local head, tail, toes = {}, {}, {}

-- small black dot eyes near the front top corners, tiny glint
table.insert(head, { "box", { 0.22, 0.22, 0.12 }, on = "skull", face = "front", uv = { 0.62, 0.45 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "front", uv = { -0.3, 0.35 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- wide smile across the snout front, turned up at the ends
table.insert(head, { "box", { 1.15, 0.07, 0.12 }, on = "muzzle", face = "front", uv = { 0, -0.25 }, sink = 0.07, color = "mouth", mat = "smooth" })
table.insert(head, { "box", { 0.07, 0.16, 0.12 }, on = "muzzle", face = "front", uv = { 0.66, -0.05 }, sink = 0.07, color = "mouth", mat = "smooth", mirror = true })
-- pink cheeks
table.insert(head, { "box", { 0.3, 0.16, 0.08 }, on = "skull", face = "front", uv = { 0.75, 0.05 }, sink = 0.035, color = "cheek", mirror = true })

-- gill stalks: three flat blades fanning out from the back of each head side, each with a feathery fringe tip
local gills = { { 0.55, 38 }, { 0.0, 8 }, { -0.55, -24 } }
for i, g in gills do
	local nm = "gill" .. i
	table.insert(head, { "box", { 0.26, 0.14, 0.95 }, on = "skull", face = "right", uv = { -0.62, g[1] }, sink = 0.1, rot = { 0, 0, -g[2] }, color = "gill", name = nm, mirror = true })
	table.insert(head, { "box", { 0.44, 0.22, 0.32 }, { 0, 0, 0.36 }, "fringe", rel = nm, mirror = true })
end

-- body fin ridge rising toward the tail (top face: v + = forward), pale belly
local body = {
	{ "box", { 0.1, 1.7, 0.36 }, on = "body", face = "top", uv = { 0, -0.4 }, sink = 0.05, color = "fin",
		taper = { 1, { 1, 0.3 }, axis = "y" } },
	{ "box", { 0.9, 2.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "fin" },
}

-- tail fin: one thin plate through each tail piece, standing above and below it (local z of a level tail = up),
-- shrinking with the tail; piece length = 2.7 / 3 + 0.2 = 1.1
for _, r in { { "tail", 1.25 }, { "tail2", 1.0 }, { "tail3", 0.72 } } do
	table.insert(tail, { "box", { 0.1, 1.04, r[2] }, { 0, 0, 0.04 }, "fin", rel = r[1], taper = { 1, 0.75, axis = "-y" } })
end

-- four slender fingers, the middle two longest
for _, c in { { -0.72, 0.2 }, { -0.24, 0.27 }, { 0.24, 0.27 }, { 0.72, 0.2 } } do
	table.insert(toes, { "box", { 0.09, 0.09, c[2] }, on = "hoof", face = "front", uv = { c[1], -0.35 }, sink = 0.05, color = "hoof",
		taper = { 0.7, { 1, 0.7 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Axolotl",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "EDA0B4", fin = "F6CCD7", gill = "C23A68", fringe = "D9507E", cheek = "E8899F", mouth = "8A2C48", black = "120A0D", white = "FFFFFF", hoof = "E39BAE" },
	body = { len = 3.2, w = 1.4, h = 0.85, tuck = 0.9 },
	-- out 0.1 (was 0.3): the thin splayed legs' tops now overlap the body side instead of floating beside it
	leg = { len = 0.45, thick = 0.3, depth = 0.34, hoofH = 0.18, out = 0.1, inset = 0.4, knee = true, kneeAt = 0.72,
		shape = { taper = 0.8, flare = 1.15, shoulder = 0.4, splay = 36, shinTaper = 1.0, hoofSlope = 0.7 },
		hind = { thick = 1.08, depth = 1.1, lean = 0, hock = 0 } },
	neck = { len = 0.6, w = 1.1, d = 0.66, angle = 92, at = 0.0, taper = 0.95 },
	head = { w = 1.95, h = 0.75, len = 1.05, pitch = 0, up = 0.15, fwd = 0.3,
		muzzle = { w = 1.6, h = 0.5, len = 0.32, v = -0.2, sink = 0.3, taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 2.7, thick = 0.42, angle = 95, at = 0.15, segments = 3, curve = 2, taper = 0.45 },
	add = { Body = body, Head = head, Tail = tail, ShinF = toes, ShinB = toes },
}
