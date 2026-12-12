-- Gallimimus (v1, 2026-11-27): Biped template. Ostrich-like dinosaur: small toothless beak head on a long upright
-- neck, long legs with knees, long thin arms, long level tail, tan with dark stripes across the back.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly, dark stripes across the back, neck back and tail
table.insert(add.Body, { "box", { 0.9, 2.5, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
for _, v in { -0.55, -0.2, 0.15, 0.5 } do
	table.insert(add.Body, { "box", { 1.0, 0.24, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07, color = "stripe" })
	table.insert(add.Body, { "box", { 0.7, 0.24, 0.14 }, on = "body", face = "right", uv = { -0.45, v }, sink = 0.06, color = "stripe", mirror = true })
end
for _, v in { -0.45, 0.0, 0.45 } do
	table.insert(add.Neck, { "box", { 0.4, 0.2, 0.14 }, on = "neck", face = "back", uv = { 0, v }, sink = 0.07, color = "stripe" })
end
for _, v in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(add.Tail, { "box", { 0.65, 0.22, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07, color = "stripe" })
end
for _, v in { -0.5, 0.0, 0.5 } do
	table.insert(add.Tail2, { "box", { 0.4, 0.2, 0.14 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.07, color = "stripe" })
end

-- small head: smooth toothless beak, big eyes, nostril
table.insert(add.Head, { "box", { 0.5, 0.34, 0.65 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.32, 0.32, 0.08 }, on = "skull", face = "right", uv = { 0.05, 0.25 }, color = "white", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0.3, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.4, 0.07, 0.09 }, on = "beak", face = "right", uv = { 0, -0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- toe claws, long hand claws
for _, u in { -0.45, 0, 0.45 } do
	table.insert(add.Shin, { "box", { 0.13, 0.13, 0.2 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end
for _, u in { -0.5, 0.5 } do
	table.insert(add.Arm, { "box", { 0.08, 0.08, 0.36 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Gallimimus",
	scale = 0.85,
	palette = { base = "C09660", stripe = "6A4424", belly = "ECDCB6", beak = "6A5C4A", white = "F6F2E4", black = "14161C", claw = "2A261E" },
	body = { w = 1.4, h = 3.0, d = 1.6, lean = 76, hipAt = 0.22 },
	leg = { len = 3.6, thick = 0.6, depth = 0.75, out = 0.15, knee = true, kneeAt = 0.55, shin = 0.68, footLen = 1.3, footH = 0.32 },
	neck = { len = 2.7, w = 0.6, d = 0.7, angle = 18, rise = 0.3 },
	head = { w = 0.76, h = 0.7, len = 1.1, pitch = 0, fwd = 0.3, up = 0.15 },
	arm = { len = 1.8, thick = 0.3, at = 0.86, angle = 30, hand = { size = 0.36 } },
	tail = { len = 3.0, w = 0.9, t = 0.9, angle = 90, rise = 0.2, seg2 = { len = 2.8, w = 0.55, t = 0.56, angle = 90 } },
	add = add,
}
