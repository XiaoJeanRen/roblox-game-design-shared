-- Glyptodon (shaped, 2026-11-28 rollout): Animals/Glyptodon.luau with the shaping pass. Quadruped template.
-- Joints and ends: short thick column legs mostly hidden under the shell skirt, front straight, hind slightly bent;
-- blunt feet with pale claws; head small, low at the shell front with an armoured cap; tail a thick tapering chain
-- held level and off the ground, wrapped in bony rings to the tip.
-- Reads as itself by: a huge high rounded dome (tapered steps) reaching down the flanks as deep skirts, all covered
-- in raised pale bony tiles in staggered rows; the armoured ringed tail; the tiny capped head (Tortoise: dark
-- shell with brown scutes, long neck, bare tail; Ankylosaurus: flat shell with spikes and a club).
local body, tail, claws = {}, {}, {}

-- dome: wide rim, then smaller tapered steps stacked on top
local steps = {
	{ "shell1", 4.2, 5.0, 0.9, { 0.92, 0.94 } },
	{ "shell2", 3.4, 4.2, 0.8, { 0.88, 0.9 } },
	{ "shell3", 2.4, 3.0, 0.65, { 0.82, 0.85 } },
	{ "shell4", 1.2, 1.8, 0.45, nil },
}
for i, s in steps do
	table.insert(body, { "box", { s[2], s[3], s[4] }, on = (i == 1) and "body" or steps[i - 1][1], face = "top", uv = { 0, 0 }, sink = 0.1,
		color = "shell", name = s[1], bevel = 0.14, taper = s[5] and { s[5][1], s[5][2], axis = "y" } or nil })
end
-- deep side skirts down the flanks
table.insert(body, { "box", { 4.8, 2.0, 0.3 }, on = "body", face = "right", uv = { 0, 0.1 }, sink = 0.1, color = "shell", name = "skirt", mirror = true, bevel = 0.1 })
-- front and back skirts so the armour wraps round
table.insert(body, { "box", { 3.4, 1.3, 0.3 }, on = "body", face = "back", uv = { 0, 0.3 }, sink = 0.1, color = "shell", name = "skirtB", bevel = 0.1 })

-- bony tiles: staggered grids on the skirts, the back skirt and the step tops
for r, v in { -0.55, 0.05, 0.6 } do
	local off = (r % 2 == 0) and 0.15 or 0
	for _, u in { -0.75, -0.45, -0.15, 0.15, 0.45, 0.75 } do
		local uu = u + off
		if math.abs(uu) <= 0.8 then
			table.insert(body, { "box", { 0.45, 0.42, 0.14 }, on = "skirt", face = "right", uv = { uu, v }, sink = 0.05, color = "tile", mirror = true })
		end
	end
end
for r, v in { -0.4, 0.4 } do
	for _, u in { -0.6, -0.2, 0.2, 0.6 } do
		local uu = (r % 2 == 0) and u * 0.85 or u
		table.insert(body, { "box", { 0.45, 0.42, 0.14 }, on = "skirtB", face = "back", uv = { uu, v }, sink = 0.05, color = "tile" })
	end
end
-- step tops (flat: the taper only shrinks the top face, so tiles stay inside |u|, |v| <= the factor)
for _, st in { { "shell2", { -0.75, 0.75 }, { -0.6, 0, 0.6 } }, { "shell3", { -0.68, 0.68 }, { -0.5, 0.5 } }, { "shell4", { -0.4, 0.4 }, { -0.4, 0.4 } } } do
	for _, v in st[2] do
		for _, u in st[3] do
			table.insert(body, { "box", { 0.42, 0.42, 0.14 }, on = st[1], face = "top", uv = { u, v }, sink = 0.05, color = "tile" })
		end
	end
end
-- a row of tiles low on the rim step sides (flat enough at the bottom of a lightly tapered step)
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(body, { "box", { 0.5, 0.36, 0.16 }, on = "shell1", face = "right", uv = { u, -0.35 }, sink = 0.13, color = "tile", mirror = true })
end

-- armoured tail: two bony rings per chain piece (rel tailN, +y = base end), width = thickness there + 0.08
local segs, L, t0, tp = 3, 2.4, 0.95, 0.55
local r = tp ^ (1 / segs)
local pl = L / segs
for i = 1, segs do
	local tb = t0 * r ^ (i - 1)
	for _, y in { 0.2, -0.22 } do
		local th = tb * (1 - (1 - r) * (0.5 - y / pl))
		table.insert(tail, { "box", { th + 0.08, 0.2, th + 0.08 }, { 0, y, 0 }, "band", rel = (i == 1) and "tail" or ("tail" .. i) })
	end
end
-- bony tip cap
table.insert(tail, { "box", { 0.5, 0.3, 0.5 }, { 0, -pl / 2 + 0.05, 0 }, "tile", rel = "tail3", bevel = 0.08 })

for _, u in { -0.5, 0, 0.5 } do
	table.insert(claws, { "box", { 0.2, 0.18, 0.22 }, on = "hoof", face = "front", uv = { u, 0.3 }, sink = 0.09, color = "claw", mat = "smooth",
		taper = { 0.6, { 1, 0.45 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Glyptodon",
	scale = 1.3,
	bevel = 0.14,
	palette = { base = "4A3A2E", shell = "86613C", tile = "B9925F", band = "4E3420", hoof = "2C221A", black = "0E0B09", white = "FFFFFF", claw = "EDE2CA" },
	body = { len = 4.6, w = 3.6, h = 2.4 },
	-- graviportal pillar legs (owner rule 2026-11-28): thick 0.46 x body w, near-straight one-piece columns (as Hippo),
	-- vertical. No knee: a kneed leg sizes the foot from the shin's widest side, and a 1.65-wide foot that long
	-- dips 0.58 under the ground in the walk; a one-piece leg keeps the foot as deep as the leg (depth 0.95: 0.29)
	leg = { len = 0.9, thick = 1.65, depth = 0.95, hoofH = 0.35, out = 0.15, inset = 0.3,
		shape = { taper = 0.9, flare = 1.1, shoulder = 0.3, lean = 0, shinLean = 0, shinTaper = 0.97, hoofSlope = 0.85 },
		hind = { thick = 1.03, depth = 1.03, lean = 2, hock = 1 } },
	neck = { len = 0.8, w = 1.2, d = 1.1, angle = 85, at = -0.15, inset = 0.02, taper = 0.92 },
	head = { w = 1.6, h = 1.3, len = 1.3, pitch = 8, up = 0.15, fwd = 0.35,
		muzzle = { w = 1.15, h = 0.8, len = 0.5, v = -0.3, sink = 0.2, taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = L, thick = t0, angle = 97, at = 0.2, segments = segs, curve = 3, taper = tp, color = "shell" },
	add = {
		Body = body,
		Head = {
			-- armoured skull cap with two tiles
			{ "box", { 1.4, 1.0, 0.16 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.06, color = "shell", name = "cap" },
			{ "box", { 0.42, 0.36, 0.14 }, on = "cap", face = "top", uv = { -0.5, 0 }, sink = 0.05, color = "tile" },
			{ "box", { 0.42, 0.36, 0.14 }, on = "cap", face = "top", uv = { 0.5, 0 }, sink = 0.05, color = "tile" },
			{ "box", { 0.4, 0.24, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.26, 0.28, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
		},
		Tail = tail,
		LegF = claws,
		LegB = claws,
	},
}
