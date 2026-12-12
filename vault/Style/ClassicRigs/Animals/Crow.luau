-- Crow (v1, 2026-11-27): Biped template. All-black crow with a leaning body, short thick neck, flat-topped head,
-- thick straight smooth black beak, white-ringed eyes, folded wings with a blue-purple sheen panel, a wide fan tail
-- spread up and back, black legs and toes.
local add = { Head = {}, Leg = {}, Tail = {}, Arm = {}, Body = {} }

-- beak: thick straight wedge-like block, slightly narrower tip
table.insert(add.Head, { "box", { 0.7, 0.6, 1.1 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.46, 0.4, 0.5 }, on = "beak", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "beak", mat = "smooth" })
-- white-ringed eyes
table.insert(add.Head, { "box", { 0.44, 0.44, 0.1 }, on = "skull", face = "right", uv = { 0.4, 0.25 }, sink = 0.04, color = "white", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- sheen panel on each folded wing
table.insert(add.Arm, { "box", { 1.3, 0.8, 0.14 }, on = "arm", face = "right", uv = { 0, 0.25 }, sink = 0.07, color = "sheen" })
table.insert(add.Arm, { "box", { 1.1, 0.35, 0.14 }, on = "arm", face = "right", uv = { 0, -0.55 }, sink = 0.07, color = "sheen2" })

-- fan tail: two side feathers splayed out from the tail box
table.insert(add.Tail, { "box", { 0.55, 1.9, 0.3 }, on = "tail", face = "right", uv = { 0.0, -0.2 }, sink = 0.2, rot = { 0, 0, 0 }, color = "base" })
table.insert(add.Tail, { "box", { 0.55, 1.9, 0.3 }, on = "tail", face = "left", uv = { 0.0, -0.2 }, sink = 0.2, color = "base" })

-- toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Leg, { "box", { 0.16, 0.14, 0.26 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "beak", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Crow",
	scale = 0.7,
	palette = { base = "1C1C22", beak = "101014", white = "F4F4F0", black = "08080A", sheen = "3A2F70", sheen2 = "24386E" },
	body = { w = 2.2, h = 3.4, d = 2.1, lean = 50, hipAt = 0.2 },
	leg = { len = 2.3, thick = 0.36, x = 0.6, footLen = 1.1, footH = 0.2, color = "beak" },
	neck = { len = 1.0, w = 1.5, d = 1.5, angle = 25, rise = 0.2 },
	head = { w = 1.75, h = 1.45, len = 1.7, fwd = 0.2, up = 0.15 },
	arm = { len = 2.8, thick = 0.32, depth = 1.7, at = 0.75, angle = -40 },
	tail = { len = 2.6, w = 1.4, t = 0.3, angle = 118, rise = 0.5 },
	add = add,
}
