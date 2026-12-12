-- Parasaurolophus (v1, 2026-11-27): Biped template. Duck-billed dinosaur: leaning green body with tan stripes across
-- the back, pale belly, long hollow crest sweeping back from the head, flat wide duck bill, thick two-segment tail,
-- strong legs with knees, small arms.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly and tan stripes across the back and down the sides
table.insert(add.Body, { "box", { 1.4, 3.0, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
for _, v in { -0.5, -0.12, 0.26, 0.62 } do
	table.insert(add.Body, { "box", { 1.4, 0.36, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07, color = "stripe" })
	table.insert(add.Body, { "box", { 1.2, 0.36, 0.14 }, on = "body", face = "right", uv = { -0.3, v }, sink = 0.06, color = "stripe", mirror = true })
end
for _, v in { -0.55, 0.0, 0.5 } do
	table.insert(add.Tail, { "box", { 1.0, 0.34, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07, color = "stripe" })
end
for _, v in { -0.4, 0.3 } do
	table.insert(add.Tail2, { "box", { 0.6, 0.3, 0.14 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.07, color = "stripe" })
end
table.insert(add.Neck, { "box", { 0.7, 0.32, 0.14 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.07, color = "stripe" })

-- long hollow crest sweeping back and up from the skull top, with a tip block
table.insert(add.Head, { "box", { 0.42, 0.5, 2.8 }, { 0, 0.95, 1.3 }, "crest", rel = "skull", rot = { -25, 0, 0 }, name = "crest" })
table.insert(add.Head, { "box", { 0.5, 0.58, 0.5 }, { 0, 0, 1.3 }, "crest", rel = "crest" })

-- eyes on the skull sides
table.insert(add.Head, { "box", { 0.36, 0.34, 0.08 }, on = "skull", face = "right", uv = { 0.0, 0.3 }, color = "white", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.3, 0 }, color = "black", mat = "smooth", mirror = true })
-- bill: nostrils and mouth line
table.insert(add.Head, { "box", { 0.14, 0.1, 0.08 }, on = "muzzle", face = "front", uv = { 0.5, 0.4 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.6, 0.09, 0.09 }, on = "muzzle", face = "right", uv = { 0.35, -0.5 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- toe claws
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Shin, { "box", { 0.18, 0.16, 0.18 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end
-- small hands
table.insert(add.Arm, { "box", { 0.09, 0.09, 0.22 }, on = "hand", face = "bottom", uv = { 0, 0.3 }, sink = 0.04, color = "claw", mat = "smooth" })

return {
	archetype = "Biped",
	name = "Parasaurolophus",
	scale = 0.85,
	palette = { base = "2E4A1E", stripe = "C2A870", belly = "D8CCA0", crest = "8A4A26", bill = "A8916A", white = "F4F0E0", black = "14161C", claw = "2A261E" },
	body = { w = 2.2, h = 4.0, d = 2.4, lean = 70, hipAt = 0.28 },
	leg = { len = 3.0, thick = 0.95, depth = 1.1, out = 0.15, knee = true, kneeAt = 0.5, shin = 0.75, footLen = 1.5, footH = 0.38 },
	neck = { len = 1.8, w = 1.1, d = 1.2, angle = 38, rise = 0.25 },
	head = { w = 1.3, h = 1.15, len = 1.8, pitch = 8, fwd = 0.3, up = 0.2,
		muzzle = { w = 1.2, h = 0.55, len = 1.2, v = -0.35, sink = 0.3, color = "bill" } },
	arm = { len = 1.3, thick = 0.4, at = 0.88, angle = 30, hand = { size = 0.46 } },
	tail = { len = 3.2, w = 1.5, t = 1.5, angle = 82, rise = 0.2, seg2 = { len = 3.0, w = 0.9, t = 0.9, angle = 90 } },
	add = add,
}
