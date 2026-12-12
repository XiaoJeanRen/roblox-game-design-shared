-- Pachycephalosaurus (v1, 2026-11-27): Biped template. Leaning dome-headed dinosaur: thick high pale bone dome on
-- the head ringed by small knobs, short snout, small arms, stiff tail, sandy body with a darker back.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly, dark back panel down body, neck and tail
table.insert(add.Body, { "box", { 1.3, 2.8, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
table.insert(add.Body, { "box", { 1.5, 3.0, 0.14 }, on = "body", face = "back", uv = { 0, 0 }, sink = 0.07, color = "dark" })
table.insert(add.Neck, { "box", { 0.7, 1.0, 0.14 }, on = "neck", face = "back", uv = { 0, 0 }, sink = 0.07, color = "dark" })
table.insert(add.Tail, { "box", { 0.9, 2.4, 0.14 }, on = "tail", face = "back", uv = { 0, 0 }, sink = 0.07, color = "dark" })
table.insert(add.Tail2, { "box", { 0.5, 2.0, 0.14 }, on = "tail2", face = "back", uv = { 0, 0.05 }, sink = 0.07, color = "dark" })

-- the bone dome: a high block on the skull top with a narrower cap, ringed by small knobs
table.insert(add.Head, { "box", { 1.5, 1.4, 0.9 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.1, color = "dome", name = "dome" })
table.insert(add.Head, { "box", { 1.1, 1.0, 0.35 }, on = "dome", face = "top", uv = { 0, 0 }, sink = 0.05, color = "dome" })
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Head, { "box", { 0.22, 0.22, 0.2 }, on = "dome", face = "right", uv = { u, -0.45 }, sink = 0.06, color = "knob", mat = "smooth", mirror = true })
end
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Head, { "box", { 0.22, 0.22, 0.2 }, on = "dome", face = "back", uv = { u, -0.45 }, sink = 0.06, color = "knob", mat = "smooth" })
end
for _, u in { -0.6, 0.6 } do
	table.insert(add.Head, { "box", { 0.22, 0.22, 0.2 }, on = "dome", face = "front", uv = { u, -0.45 }, sink = 0.06, color = "knob", mat = "smooth" })
end
-- knobs on the snout top
for _, u in { -0.5, 0.5 } do
	table.insert(add.Head, { "box", { 0.16, 0.16, 0.16 }, on = "muzzle", face = "top", uv = { u, 0.2 }, sink = 0.05, color = "knob", mat = "smooth" })
end

-- eyes on the skull sides, nostrils, mouth line
table.insert(add.Head, { "box", { 0.36, 0.34, 0.08 }, on = "skull", face = "right", uv = { -0.05, 0.25 }, color = "white", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.3, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.1, 0.08 }, on = "muzzle", face = "front", uv = { 0.5, 0.35 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.08, 0.09 }, on = "muzzle", face = "right", uv = { 0.2, -0.5 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- toe claws, small hands
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Shin, { "box", { 0.16, 0.14, 0.18 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end
table.insert(add.Arm, { "box", { 0.09, 0.09, 0.2 }, on = "hand", face = "bottom", uv = { 0, 0.3 }, sink = 0.04, color = "claw", mat = "smooth" })

return {
	archetype = "Biped",
	name = "Pachycephalosaurus",
	scale = 0.8,
	palette = { base = "B8904E", dark = "6A4826", belly = "E6D6AC", dome = "E0CC9C", knob = "7A5A34", white = "F4F0E0", black = "14161C", claw = "2A261E" },
	body = { w = 2.0, h = 3.4, d = 2.0, lean = 72, hipAt = 0.22 },
	leg = { len = 2.4, thick = 0.85, depth = 1.0, out = 0.15, knee = true, kneeAt = 0.5, shin = 0.75, footLen = 1.4, footH = 0.36 },
	neck = { len = 1.4, w = 1.0, d = 1.1, angle = 28, rise = 0.25 },
	head = { w = 1.3, h = 1.2, len = 1.4, pitch = 10, fwd = 0.3, up = 0.2,
		muzzle = { w = 0.9, h = 0.6, len = 0.7, v = -0.3, sink = 0.3 } },
	arm = { len = 1.0, thick = 0.36, at = 0.88, angle = 35, hand = { size = 0.42 } },
	tail = { len = 3.0, w = 1.3, t = 1.3, angle = 84, rise = 0.2, seg2 = { len = 2.6, w = 0.8, t = 0.8, angle = 88 } },
	add = add,
}
