-- GiantSloth (shaped, 2026-11-28 rollout): Animals/GiantSloth.luau with the shaping pass. Quadruped template.
-- Species notes: Megatherium - huge ground sloth, pear-shaped: a narrow chest and a massive wide, low-hanging
-- pelvis and rump; thick pillar legs, the hind thighs hidden under the hip mass; front feet with three enormous curved
-- claws reaching forward and hooking down (visible from front and side); small head on a short forward neck with a
-- blunt tapered dark snout; long shaggy locks on the shoulders and flanks; thick short tail held off the ground.
-- Reads as itself by: the pear body (hips far wider and heavier than the chest), the big curved front claws,
-- shaggy tapered locks, the small low head (sloth: small, face mask, thin limbs).
local body, shinF, shinB = {}, {}, {}

-- pear body: the core box is the narrow chest; a wide hip mass at the rear hangs lower than the chest and rounds
-- off on top, and a waist piece widens from the chest toward the hips
table.insert(body, { "box", { 3.4, 2.1, 2.6 }, { 0, -0.55, 1.0 }, "base", rel = "body", name = "hips", bevel = 0.14,
	taper = { 0.85, 0.85, axis = "z" } }) -- the rump rounds off toward the rear
table.insert(body, { "box", { 2.9, 1.6, 2.4 }, { 0, 0.95, 0.95 }, "base", rel = "body", bevel = 0.14,
	taper = { 0.72, 0.68, axis = "y" } })
table.insert(body, { "box", { 3.0, 3.3, 1.4 }, { 0, -0.05, -0.6 }, "base", rel = "body", bevel = 0.14,
	taper = { 0.78, 0.74, axis = "-z" } })

-- long shaggy locks, each narrowing to its tip: on the hip flanks, the long lower row hanging past the belly line...
-- (the hip side slopes inward toward the rear: sink grows with u to keep each lock on the surface)
local function hipSink(base, u) return base + 1.7 * 0.15 * (u + 1) / 2 end
-- lower layer: separate locks of uneven length (a closed row reads as a skirt)
for i, u in { -0.62, -0.2, 0.22, 0.62 } do
	local h = ({ 1.4, 1.65, 1.3, 1.5 })[i]
	table.insert(body, { "box", { 0.6, h, 0.3 }, on = "hips", face = "right", uv = { u, -0.7 + (i % 2) * 0.06 }, sink = hipSink(0.12, u), color = "shag", mirror = true,
		taper = { 1, 0.35, axis = "-y" } })
end
-- upper layer, staggered between the lower ones (0.01 deeper: no union-colour hit)
for i, u in { -0.42, 0.02, 0.44 } do
	local h = ({ 1.1, 0.95, 1.05 })[i]
	table.insert(body, { "box", { 0.55, h, 0.3 }, on = "hips", face = "right", uv = { u, 0.12 + (i % 2) * 0.08 }, sink = hipSink(0.13, u), color = "shag", mirror = true,
		taper = { 1, 0.35, axis = "-y" } })
end
-- ...on the waist (its side slopes, so placed by hand)...
for _, z in { -0.95, -0.4 } do
	local hw = 1.5 * (1 - 0.22 * (z + 1.3) / 1.4) -- waist half width at z (taper toward the front)
	table.insert(body, { "box", { 0.3, 1.3, 0.55 }, { hw + 0.02, -0.3, z }, "shag", rel = "body", mirror = true,
		taper = { 1, 0.35, axis = "-y" } })
end
-- ...and on the shoulders, above the front leg plate
for _, u in { -0.85, -0.55 } do
	table.insert(body, { "box", { 0.5, 1.0, 0.28 }, on = "body", face = "right", uv = { u, 0.45 }, sink = 0.1, color = "shag", mirror = true,
		taper = { 1, 0.35, axis = "-y" } })
end
-- shaggy shoulder mane over the withers
table.insert(body, { "box", { 2.1, 1.1, 0.3 }, on = "body", face = "top", uv = { 0, 0.72 }, sink = 0.1, color = "shag", bevel = 0.12,
	taper = { 0.85, 0.7, axis = "y" } })
-- pale belly under the chest
table.insert(body, { "box", { 1.3, 1.3, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.5 }, sink = 0.07, color = "belly" })

-- huge curved front claws (owner fixes 2026-11-28: folded along the inner side they vanished into the leg; then
-- they sprouted from the shin and floated ahead of the foot): three per front foot, rooted in the foot's toe end
-- (sunk into its front face), reaching forward and hooking down in front of the toes, tips about 0.2-0.3 above the
-- ground. rel = "hoof": hoof centre (foot 0.6 tall, front face about z -0.6), local +y up, -z forward;
-- rot = { a, 0, 0 } points the piece's +y along (0, cos a, sin a).
do
	local function at(p, a, d) return { p[1], p[2] + math.cos(math.rad(a)) * d, p[3] + math.sin(math.rad(a)) * d } end
	local a1, l1, a2, l2 = -95, 0.42, -145, 0.25 -- longer ones (0.5 / 0.3) dipped 0.5 in the walk
	for _, x in { -0.42, 0, 0.42 } do
		local p0 = { x, 0.22, -0.45 } -- inside the foot's toe end, just behind its front face
		local e1 = at(p0, a1, l1)
		table.insert(shinF, { "box", { 0.28, l1, 0.3 }, at(p0, a1, l1 / 2), "claw", rel = "hoof", rot = { a1, 0, 0 }, mat = "smooth",
			taper = { 0.85, 0.8, axis = "y" } })
		table.insert(shinF, { "box", { 0.22, l2, 0.22 }, at(e1, a2, l2 / 2 - 0.04), "claw", rel = "hoof", rot = { a2, 0, 0 }, mat = "smooth",
			taper = { 0.45, 0.35, axis = "y" } })
	end
end
for _, u in { -0.45, 0.45 } do
	table.insert(shinB, { "box", { 0.22, 0.22, 0.32 }, on = "hoof", face = "front", uv = { u, 0.25 }, sink = 0.08, color = "claw", mat = "smooth",
		taper = { 0.5, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "GiantSloth",
	scale = 1.42,
	bevel = 0.14,
	palette = { base = "8C6238", shag = "5A3B20", belly = "B08A5E", snout = "3A281A", black = "100C0A", white = "FFFFFF", claw = "EFE3C8", hoof = "4A3220" },
	body = { len = 4.0, w = 2.4, h = 2.5 },
	-- graviportal pillar legs (owner rule 2026-11-28): thick 0.48 x body w, near-straight columns, vertical
	leg = { len = 1.8, thick = 1.15, depth = 1.3, hoofH = 0.6, knee = true, kneeAt = 0.5, out = 0.35, inset = 0.2,
		shape = { taper = 0.9, flare = 1.1, shoulder = 0.45, lean = 0, shinLean = 1, shinTaper = 0.97, hoofSlope = 0.85 },
		hind = { thick = 1.1, depth = 1.1, lean = 2, hock = -2 } },
	neck = { len = 1.2, w = 1.35, d = 1.4, angle = 72, at = 0.0, inset = 0.03, taper = 0.8 },
	head = { w = 1.1, h = 1.05, len = 1.6, pitch = 12, up = 0.1, fwd = 0.3,
		muzzle = { w = 0.8, h = 0.72, len = 1.0, v = -0.35, sink = 0.25, color = "snout", taper = { 0.7, { 1, 0.65 } } } },
	tail = { len = 1.8, thick = 1.15, angle = 78, at = -0.1, segments = 2, curve = 10, taper = 0.6 },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.42, 0.26, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "black", mat = "smooth" },
			-- small eyes on the sides of the head (a forward-facing pair read as a bear)
			{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "right", uv = { 0.55, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.34, 0.26, 0.28 }, on = "skull", face = "top", uv = { 0.66, -0.4 }, sink = 0.08, color = "shag", mirror = true,
				taper = { 0.75, 0.8, axis = "y" } },
			-- fur cap on the crown
			{ "box", { 0.9, 0.8, 0.2 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.08, color = "shag" },
		},
		ShinF = shinF,
		ShinB = shinB,
	},
}
