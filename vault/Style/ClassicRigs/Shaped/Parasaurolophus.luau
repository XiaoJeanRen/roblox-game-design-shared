-- Parasaurolophus (shaped, 2026-11-28 rollout): Animals/Parasaurolophus.luau with the shaping pass. Biped template.
-- Joints and ends: leaning body narrower at the shoulders; strong legs (tapered thigh plate, knee back, fitted shin
-- angled forward, wedge foot with three blunt hoof-like toes); neck curving forward; small arms bent at the elbow
-- with blunt fingers; thick tail in two pieces thinning to a point.
-- Reads as itself: the long rust tube crest sweeping back from the skull and thinning to its end, the flat duck bill
-- that WIDENS toward its tip, tan stripes across a dark green back and down the sides.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly (flat side)
table.insert(add.Body, { "box", { 1.4, 3.0, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- tan stripes across the back and down the sides; back slopes in (taper 0.75 on d = 2.4), sides in (0.82 on w = 2.2)
for _, v in { -0.55, -0.18, 0.2, 0.56 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 1.45 - 0.25 * k, 0.36, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07 + 0.3 * k, color = "stripe" })
	table.insert(add.Body, { "box", { 1.0, 0.36, 0.14 }, on = "body", face = "right", uv = { -0.2, v }, sink = 0.07 + 0.198 * k, color = "stripe", mirror = true })
end
for _, v in { -0.5, 0.05, 0.6 } do
	table.insert(add.Tail, { "box", { 1.1 - 0.25 * (1 - v) / 2, 0.34, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07 + 0.21 * (1 - v) / 2, color = "stripe" })
end
for _, v in { -0.35, 0.35 } do
	table.insert(add.Tail2, { "box", { 0.8 - 0.35 * (1 - v) / 2, 0.3, 0.14 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.07 + 0.324 * (1 - v) / 2, color = "stripe" })
end
table.insert(add.Neck, { "box", { 0.75, 0.32, 0.14 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.1, color = "stripe" })

-- long hollow crest sweeping back and up from the skull top, thinning toward its rounded end (taper on its own +z)
table.insert(add.Head, { "box", { 0.44, 0.56, 3.0 }, { 0, 0.92, 1.3 }, "crest", rel = "skull", rot = { -24, 0, 0 }, name = "crest",
	taper = { 0.75, 0.8, axis = "z" }, bevel = 0.1 })
-- darker ridge along the crest's top edge
table.insert(add.Head, { "box", { 0.3, 0.16, 1.8 }, { 0, 0.27, -0.3 }, "crest2", rel = "crest" })

-- eyes on the skull sides
table.insert(add.Head, { "box", { 0.34, 0.32, 0.08 }, on = "skull", face = "right", uv = { 0.1, 0.25 }, color = "white", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.3, 0 }, color = "black", mat = "smooth", mirror = true })
-- bill: nostrils on its front, a smooth dark lip along the front edge
table.insert(add.Head, { "box", { 0.14, 0.1, 0.08 }, on = "muzzle", face = "front", uv = { 0.45, 0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.2, 0.14, 0.14 }, on = "muzzle", face = "front", uv = { 0, -0.6 }, sink = 0.06, color = "lip", mat = "smooth" })

-- three blunt hoof-like toes
for _, c in { { -0.55, 0.28 }, { 0, 0.34 }, { 0.55, 0.28 } } do
	table.insert(add.Shin, { "box", { 0.22, 0.2, c[2] }, on = "foot", face = "front", uv = { c[1], -0.2 }, sink = 0.07, color = "claw", mat = "smooth",
		taper = { 0.55, { 1, 0.45 }, axis = "-z" } })
end
-- blunt fingers under the small hands
for _, u in { -0.45, 0.45 } do
	table.insert(add.Arm, { "box", { 0.12, 0.14, 0.22 }, on = "hand", face = "bottom", uv = { u, 0.2 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.6, { 1, 0.5 }, axis = "-y" } })
end

return {
	archetype = "Biped",
	name = "Parasaurolophus",
	scale = 0.85,
	bevel = 0.14,
	palette = { base = "2E4A1E", stripe = "C2A870", belly = "D8CCA0", crest = "8A4A26", crest2 = "6A3418", bill = "A8916A", lip = "4A3A28",
		white = "F4F0E0", black = "14161C", claw = "2A261E" },
	body = { w = 2.2, h = 4.0, d = 2.4, lean = 70, hipAt = 0.28, taper = { 0.82, { 1, 0.75 } } },
	leg = { len = 3.0, thick = 0.95, depth = 1.1, out = 0.18, knee = true, kneeAt = 0.5, shin = 0.75, footLen = 1.5, footH = 0.48,
		shape = { lean = 14, shinLean = 10, taper = 0.52, flare = 1.55, shinTaper = 0.72, shinFit = true, footTaper = { 0.82, { 1, 0.5 } } } },
	neck = { len = 1.8, w = 1.05, d = 1.15, angle = 38, rise = 0.25, taper = 0.82, angles = { 50, 22 } },
	head = { w = 1.25, h = 1.15, len = 1.6, pitch = 10, fwd = 0.3, up = 0.2,
		muzzle = { w = 1.0, h = 0.55, len = 1.3, v = -0.35, sink = 0.3, color = "bill", taper = { 1.25, { 1, 0.75 } } } },
	arm = { len = 0.95, thick = 0.4, depth = 0.44, at = 0.87, angle = 30, sink = 0.30, taper = 0.85, elbow = { len = 0.85, angle = 55, thick = 0.9, taper = 0.85 },
		hand = { size = 0.42 } },
	tail = { len = 3.2, w = 1.5, t = 1.5, angle = 82, rise = 0.2, taper = 0.72, seg2 = { len = 3.2, w = 1.08, t = 1.08, angle = 90, taper = 0.4 } },
	add = add,
}
