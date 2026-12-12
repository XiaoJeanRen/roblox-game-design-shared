-- ThornyDevil (shaped, 2026-11-28 rollout): small squat Australian desert lizard. Reads as itself by: a wide flat
-- sand body covered in staggered two-tone cone spikes (rust base, pale point), the spiny "false head" knob on the
-- nape, two big horn cones over the eyes, and a short thick spiked tail held up; rust blotches between spikes.
-- Joints and ends: short sprawled legs, elbow / knee beside the body, small feet with three short claws; almost no
-- neck (the knob sits there); short blunt snout; tail short, thick at the base, ending in a point.
-- Gait: sprawl walk (QuadrupedS).
local body, neck, head, tail, claws = {}, {}, {}, {}, {}

-- cone spike: a rust base tapered outward, then a pale point on its end (axis = the face's outward direction)
local n = 0
local function cone(list, host, face, uv, s, h, axis)
	n += 1
	local nm = "cone" .. n
	table.insert(list, { "box", { s, s, h }, on = host, face = face, uv = uv, sink = 0.05, color = "spike", mat = "smooth", name = nm,
		taper = { 0.6, 0.6, axis = axis } })
	table.insert(list, { "box", { s * 0.6, s * 0.6, h * 0.9 }, on = nm, face = face, uv = { 0, 0 }, sink = 0.04, color = "tip", mat = "smooth",
		taper = { 0.15, 0.15, axis = axis } })
end

-- back spikes: staggered rows (v = forward on a top face)
local rows = { { 0.72, { -0.6, 0, 0.6 } }, { 0.25, { -0.3, 0.3 } }, { -0.22, { -0.6, 0, 0.6 } }, { -0.7, { -0.3, 0.3 } } }
for _, r in rows do
	for _, u in r[2] do cone(body, "body", "top", { u, r[1] }, 0.34, 0.26, "y") end
end
-- rust blotches on the back in the gaps between the cones
for _, p in { { 0.68, 0.48 }, { -0.68, 0.48 }, { 0, 0.02 }, { 0.68, -0.48 }, { -0.68, -0.48 } } do
	table.insert(body, { "box", { 0.34, 0.36, 0.14 }, on = "body", face = "top", uv = p, sink = 0.07, color = "rust" })
end
-- spikes along each flank, pointing out (side face: u = forward); written per side, a tapered side piece is not
-- mirrored
for _, u in { -0.6, 0, 0.6 } do
	cone(body, "body", "right", { u, 0.35 }, 0.24, 0.24, "x")
	cone(body, "body", "left", { u, 0.35 }, 0.24, 0.24, "-x")
end
-- rust blotches low on the flanks, between the spikes
for _, u in { -0.3, 0.3 } do
	table.insert(body, { "box", { 0.42, 0.26, 0.14 }, on = "body", face = "right", uv = { u, -0.15 }, sink = 0.07, color = "rust", mirror = true })
end
table.insert(body, { "box", { 1.3, 1.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" })

-- the spiny nape knob ("false head"): a hump on the neck top with two spikes (face "back" = up)
table.insert(neck, { "box", { 0.62, 0.5, 0.36 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.1, color = "base", name = "knob" })
table.insert(neck, { "box", { 0.4, 0.3, 0.14 }, on = "knob", face = "back", uv = { 0, 0 }, sink = 0.07, color = "rust" })
cone(neck, "knob", "back", { 0.5, 0 }, 0.24, 0.28, "z")
cone(neck, "knob", "back", { -0.5, 0 }, 0.24, 0.28, "z")

-- head: eyes on a pale patch, big horn cones over the eyes, rust stripe down the face
table.insert(head, { "box", { 0.32, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.3 }, sink = 0.04, color = "pale", name = "eyepatch", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.1 }, on = "eyepatch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.06, 0.06, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.5, 0.06, 0.12 }, on = "muzzle", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "black", mat = "smooth" })
table.insert(head, { "box", { 0.2, 0.42, 0.14 }, on = "skull", face = "front", uv = { 0, 0.3 }, sink = 0.07, color = "rust" })
cone(head, "skull", "top", { 0.58, 0.45 }, 0.32, 0.46, "y")
cone(head, "skull", "top", { -0.58, 0.45 }, 0.32, 0.46, "y")
cone(head, "skull", "top", { 0, -0.35 }, 0.24, 0.2, "y")

-- short thick spiked tail (face "back" = up, v + = toward the body); piece base thickness 0.55 / 0.35
cone(tail, "tail", "back", { 0, 0.35 }, 0.24, 0.24, "z")
cone(tail, "tail2", "back", { 0, 0.35 }, 0.2, 0.2, "z")
table.insert(tail, { "box", { 0.52, 0.2, 0.52 }, { 0, 0.05, 0 }, "rust", rel = "tail" })

for _, c in { { -0.6, 0.18 }, { 0, 0.22 }, { 0.6, 0.18 } } do
	table.insert(claws, { "box", { 0.1, 0.1, c[2] }, on = "hoof", face = "front", uv = { c[1], -0.4 }, sink = 0.06, color = "rust", mat = "smooth",
		taper = { 0.35, { 1, 0.35 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "ThornyDevil",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "C48F4C", rust = "6E2E14", spike = "8E4824", tip = "E8CC96", pale = "F2E2C0", black = "140D08", white = "FFFFFF", hoof = "A87440" },
	body = { len = 2.4, w = 1.8, h = 0.85, tuck = 0.88 },
	leg = { len = 0.45, thick = 0.4, depth = 0.44, hoofH = 0.2, out = 0.25, inset = 0.3, knee = true, kneeAt = 0.72,
		shape = { taper = 0.8, flare = 1.2, shoulder = 0.45, splay = 36, shinTaper = 1.1, hoofSlope = 0.6 },
		hind = { thick = 1.1, depth = 1.12, lean = 0, hock = 0 } },
	neck = { len = 0.55, w = 0.95, d = 0.7, angle = 86, at = 0.08, taper = 0.95 },
	head = { w = 1.15, h = 0.78, len = 0.85, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.8, h = 0.45, len = 0.3, v = -0.25, sink = 0.3, taper = { 0.8, { 1, 0.75 } } } },
	tail = { len = 1.1, thick = 0.55, angle = 80, at = 0.2, segments = 2, curve = -8, taper = 0.4 },
	add = { Body = body, Neck = neck, Head = head, Tail = tail, ShinF = claws, ShinB = claws },
}
