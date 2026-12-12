-- Therizinosaurus (shaped, 2026-11-28 rollout): Animals/Therizinosaurus.luau with the shaping pass. Biped template.
-- Joints and ends: near-upright pear-shaped body, narrow at the shoulders and wide at the pot belly; thigh plate with
-- the knee back, fitted shin angled forward to a wedge foot with three claws; long thin neck as a gentle S-chain to a
-- small head with a smooth beak; long arms held forward (upper arm down-forward, forearm reaching) ending in three
-- enormous straight pale scythe claws; short tail ending in a green feather tuft.
-- Reads as itself: the scythe claws, the pot belly, the long thin neck with a tiny head, green feather spikes on the
-- back, neck and arms.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {} }

-- pot belly: a proud pale bulge low on the belly face, narrowing outward (the belly face tapers 0.85 toward the chest)
table.insert(add.Body, { "box", { 2.2, 2.2, 0.7 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.2, color = "belly", name = "pot",
	taper = { 0.8, 0.7, axis = "-z" }, bevel = 0.12 })
-- green back panels in pieces (the back slopes in toward the shoulders: taper 0.8 on d = 2.8) and feather spikes
for _, v in { -0.5, 0.05, 0.6 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 1.9 - 0.35 * k, 1.0, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07 + 0.28 * k, color = "green" })
end
for i, v in { 0.7, 0.3, -0.1, -0.5 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 0.5, 0.5, 0.55 }, on = "body", face = "back", uv = { (i % 2 == 0) and 0.35 or -0.35, v }, sink = 0.12 + 0.28 * k, color = "green",
		taper = { 0.2, 0.5, axis = "z" } })
end
-- feather spikes up the back of the neck, pale throat
for _, n in { "neck", "neck2" } do
	table.insert(add.Neck, { "box", { 0.32, 0.4, 0.4 }, on = n, face = "back", uv = { 0, 0 }, sink = 0.14, color = "green", taper = { 0.2, 0.5, axis = "z" } })
end
table.insert(add.Neck, { "box", { 0.5, 0.9, 0.14 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.09, color = "belly" })

-- small head: smooth beak tapering to the tip, pale eye patch with a dark eye, little feather crest
table.insert(add.Head, { "box", { 0.55, 0.42, 0.55 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "beak", mat = "smooth",
	taper = { 0.6, { 1, 0.4 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.2, 0.25 }, sink = 0.04, color = "pale", name = "patch", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.08 }, on = "patch", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.5, 0.45 }, on = "skull", face = "top", uv = { 0, -0.4 }, sink = 0.08, color = "green", taper = { 0.3, 0.4, axis = "y" } })

-- arms: green feather panel on the outer side, a feather flap trailing behind the upper arm
table.insert(add.Arm, { "box", { 0.55, 0.9, 0.14 }, on = "arm", face = "right", uv = { 0, 0.15 }, sink = 0.09, color = "green" })
table.insert(add.Arm, { "box", { 0.2, 0.95, 0.5 }, on = "arm", face = "back", uv = { 0, -0.1 }, sink = 0.08, color = "green", taper = { 1, 0.5, axis = "z" } })
-- three enormous straight pale claws hanging from each hand, flat front, thinning to the tip
for _, u in { -0.7, 0, 0.7 } do
	table.insert(add.Arm, { "box", { 0.16, 0.24, 1.7 }, on = "hand", face = "bottom", uv = { u, 0.2 }, sink = 0.1, color = "claw", mat = "smooth",
		taper = { 0.45, { 1, 0.25 }, axis = "-y" } })
end

-- three toe claws
for _, c in { { -0.5, 0.3 }, { 0, 0.36 }, { 0.5, 0.3 } } do
	table.insert(add.Shin, { "box", { 0.18, 0.18, c[2] }, on = "foot", face = "front", uv = { c[1], -0.2 }, sink = 0.07, color = "toe", mat = "smooth",
		taper = { 0.4, { 1, 0.35 }, axis = "-z" } })
end

-- green feather tuft wrapping the tail tip, narrowing to a point
table.insert(add.Tail, { "box", { 0.78, 0.8, 0.78 }, { 0, -1.05, 0 }, "green", rel = "tail", taper = { 0.35, 0.35, axis = "-y" } })

return {
	archetype = "Biped",
	name = "Therizinosaurus",
	scale = 0.75,
	bevel = 0.14,
	palette = { base = "6A4E2C", green = "3E4E1E", belly = "C4AE84", beak = "A8946A", pale = "E8DFC8", black = "0E0E10", claw = "EDE6D2", toe = "2A2420" },
	body = { w = 2.6, h = 3.6, d = 2.8, lean = 30, hipAt = 0.2, taper = { 0.72, { 0.85, 0.8 } } },
	leg = { len = 2.6, thick = 0.9, depth = 1.0, out = 0.15, knee = true, kneeAt = 0.5, shin = 0.75, footLen = 1.4, footH = 0.45,
		shape = { lean = 12, shinLean = 8, taper = 0.55, flare = 1.55, shinTaper = 0.72, shinFit = true, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 3.0, w = 0.8, d = 0.85, angle = 15, rise = 0.1, taper = 0.78, angles = { 30, 12, -6 } },
	head = { w = 0.95, h = 0.8, len = 1.1, pitch = 6, fwd = 0.25, up = 0.2 },
	arm = { len = 1.4, thick = 0.5, depth = 0.6, at = 0.85, angle = 38, sink = 0.45, taper = 0.85, elbow = { len = 1.1, angle = 48, thick = 0.9, taper = 0.85 },
		hand = { size = 0.6, color = "green" } },
	tail = { len = 2.2, w = 1.0, t = 1.0, angle = 72, rise = 0.1, taper = 0.6 },
	add = add,
}
