-- Deinocheirus (shaped, 2026-11-28 rollout): Animals/Deinocheirus.luau with the shaping pass. Biped template.
-- Joints and ends: huge near-level body narrower at the shoulders; long bird-like legs (tapered thigh plate with the
-- knee back, fitted shin angled forward to a wedge foot with three blunt claws); long S-neck reaching forward and low;
-- small head tipped nose-down ending in a long flat dark duck bill; very long arms held forward and down with three
-- big pale hooked claws; long level tail tapering to a point.
-- Reads as itself: the tall red sail hump on the back, the long low S-neck with the dark duck bill, the giant arms
-- with pale hooked claws, the long level tail.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- the sail hump: a tall red plate on the back narrowing to its top (taper toward its outer end)
table.insert(add.Body, { "box", { 0.62, 3.6, 2.6 }, on = "body", face = "back", uv = { 0, -0.05 }, sink = 0.35, color = "hump", name = "sail",
	taper = { 0.7, 0.45, axis = "z" } })
-- darker band along the sail's top edge
table.insert(add.Body, { "box", { 0.52, 1.8, 0.6 }, on = "body", face = "back", uv = { 0, -0.05 }, sink = 0.35 - 2.15, color = "hump2",
	taper = { 0.85, 0.8, axis = "z" } })
-- pale belly, pale throat
table.insert(add.Body, { "box", { 1.7, 2.8, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })

-- long flat dark duck bill, wide at the tip (sized to the tip, narrowed at the base), eyes high on the skull
table.insert(add.Head, { "box", { 0.82, 0.34, 1.8 }, on = "skull", face = "front", uv = { 0, -0.4 }, sink = 0.2, color = "bill", mat = "smooth", name = "snout",
	taper = { 0.8, 1, axis = "z" } })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.15, 0.4 }, sink = 0.04, color = "pale", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.16, 0.09 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- three big pale claws under each hand, hooking forward (flat front, tip at the front edge)
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Arm, { "box", { 0.22, 0.36, 1.1 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.1, color = "claw", mat = "smooth",
		taper = { 0.55, { 1, 0.3 }, axis = "-y" } })
end

-- three blunt toe claws
for _, c in { { -0.55, 0.3 }, { 0, 0.36 }, { 0.55, 0.3 } } do
	table.insert(add.Shin, { "box", { 0.22, 0.2, c[2] }, on = "foot", face = "front", uv = { c[1], -0.2 }, sink = 0.07, color = "toe", mat = "smooth",
		taper = { 0.55, { 1, 0.5 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Deinocheirus",
	scale = 0.95,
	bevel = 0.14,
	palette = { base = "6A5A48", hump = "A63A26", hump2 = "6E2418", belly = "B4A486", bill = "4A3C2E", pale = "E8DFC8",
		black = "0E0E10", claw = "E6DCC4", toe = "3A322A", fan = "B85A30" },
	body = { w = 2.4, h = 4.0, d = 2.3, lean = 76, hipAt = 0.38, taper = { 0.8, { 1, 0.75 } } },
	leg = { len = 3.4, thick = 0.95, depth = 1.1, out = 0.18, knee = true, kneeAt = 0.5, shin = 0.7, footLen = 1.5, footH = 0.5,
		shape = { lean = 16, shinLean = 12, taper = 0.55, flare = 1.55, shinTaper = 0.72, shinFit = true, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 3.8, w = 0.95, d = 1.0, angle = 70, rise = 0.15, taper = 0.72, angles = { 82, 58, 98 } },
	head = { w = 0.9, h = 0.75, len = 1.1, fwd = 0.25, up = 0.1, pitch = 30 },
	arm = { len = 1.4, thick = 0.5, depth = 0.55, at = 0.85, angle = 72, sink = 0.35, taper = 0.85, elbow = { len = 1.2, angle = 38, thick = 0.9, taper = 0.85 },
		hand = { size = 0.56 } },
	tail = { len = 3.2, w = 1.2, t = 1.2, angle = 84, rise = 0.1, taper = 0.7, seg2 = { len = 3.2, w = 0.85, t = 0.85, angle = 88, taper = 0.3 } },
	add = add,
}
