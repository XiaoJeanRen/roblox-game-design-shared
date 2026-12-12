-- Therizinosaurus (v1, 2026-11-27): Biped template. Upright pot-bellied feathered dinosaur: brown body with a big
-- pale belly bulge and green feather tufts on the back and shoulders, long thin neck with a small head and a smooth
-- beak, long arms each ending in three enormous straight pale claws, strong legs with knees, short tail.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {} }

-- pot belly: a proud pale bulge on the belly face
table.insert(add.Body, { "box", { 2.2, 2.4, 0.6 }, on = "body", face = "front", uv = { 0, -0.15 }, sink = 0.1, color = "belly", name = "pot" })
-- green feather tufts down the back (staggered triangles) and a green back panel
table.insert(add.Body, { "box", { 1.8, 2.6, 0.14 }, on = "body", face = "back", uv = { 0, 0.05 }, sink = 0.07, color = "green", name = "mantle" })
for i, v in { 0.7, 0.2, -0.3 } do
	table.insert(add.Body, { "box", { 0.5, 0.5, 0.5 }, on = "mantle", face = "front", uv = { (i % 2 == 0) and 0.45 or -0.45, v }, sink = 0.25, rot = { 45, 0, 0 }, color = "green" })
end
for _, v in { 0.4, -0.3 } do
	table.insert(add.Neck, { "box", { 0.4, 0.4, 0.4 }, on = "neck", face = "back", uv = { 0, v }, sink = 0.2, rot = { 45, 0, 0 }, color = "green" })
end
table.insert(add.Neck, { "box", { 0.6, 1.6, 0.14 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" })

-- small head: smooth beak, eyes
table.insert(add.Head, { "box", { 0.5, 0.36, 0.6 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.05, color = "beak", mat = "smooth" })
table.insert(add.Head, { "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.2, 0.25 }, sink = 0.04, color = "pale", name = "patch", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "patch", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", mirror = true })
-- little crest of feathers on the head
table.insert(add.Head, { "box", { 0.4, 0.4, 0.4 }, on = "skull", face = "top", uv = { 0, -0.4 }, sink = 0.2, rot = { 45, 0, 0 }, color = "green" })

-- arms: green feather fringe on the outer side, three enormous straight claws under each hand
table.insert(add.Arm, { "box", { 0.9, 1.6, 0.14 }, on = "arm", face = "right", uv = { 0, 0.1 }, sink = 0.07, color = "green" })
for _, u in { -0.72, 0, 0.72 } do
	table.insert(add.Arm, { "box", { 0.15, 0.2, 1.7 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.1, color = "claw", mat = "smooth" })
end

-- toe claws
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Shin, { "box", { 0.18, 0.16, 0.2 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

-- green band on the tail
table.insert(add.Tail, { "box", { 1.08, 0.4, 1.08 }, { 0, -0.4, 0 }, "green", rel = "tail" })

return {
	archetype = "Biped",
	name = "Therizinosaurus",
	scale = 0.75,
	palette = { base = "6A4E2C", green = "3E4E1E", belly = "C4AE84", beak = "A8946A", pale = "E8DFC8", black = "0E0E10", claw = "EDE6D2" },
	body = { w = 2.6, h = 3.6, d = 2.8, lean = 30, hipAt = 0.2 },
	leg = { len = 2.6, thick = 0.9, depth = 1.0, out = 0.15, knee = true, kneeAt = 0.5, shin = 0.75, footLen = 1.4, footH = 0.35 },
	neck = { len = 3.0, w = 0.8, d = 0.85, angle = 15, rise = 0.1 },
	head = { w = 1.0, h = 0.85, len = 1.2, fwd = 0.25, up = 0.2 },
	arm = { len = 2.2, thick = 0.5, depth = 0.6, at = 0.85, angle = 50, hand = { size = 0.85, color = "green" } },
	tail = { len = 2.4, w = 1.0, t = 1.0, angle = 75, rise = 0.1 },
	add = add,
}
