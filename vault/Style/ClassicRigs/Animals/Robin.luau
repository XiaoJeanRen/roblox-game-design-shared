-- Robin (v1, 2026-11-27): Biped template. European robin: tiny round brown bird, big orange-red breast and face,
-- white lower belly, white eye ring around a black eye, small thin dark beak, thin legs, short tail cocked up.
local add = { Head = {}, Neck = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- orange breast and white belly (separate, not overlapping)
table.insert(add.Body, { "box", { 1.9, 1.3, 0.16 }, on = "body", face = "front", uv = { 0, 0.3 }, sink = 0.07, color = "orange" })
table.insert(add.Body, { "box", { 1.5, 0.66, 0.14 }, on = "body", face = "front", uv = { 0, -0.58 }, sink = 0.07, color = "white" })

table.insert(add.Neck, { "box", { 1.5, 0.5, 0.16 }, on = "neck", face = "front", uv = { 0, 0.2 }, sink = 0.07, color = "orange" })

-- orange face mask on the skull front, thin smooth beak on it
table.insert(add.Head, { "box", { 1.5, 1.1, 0.16 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "orange", name = "mask" })
table.insert(add.Head, { "box", { 0.3, 0.24, 0.55 }, on = "mask", face = "front", uv = { 0, 0.15 }, sink = 0.04, color = "beak", mat = "smooth" })
table.insert(add.Head, { "box", { 0.45, 0.8, 0.14 }, on = "skull", face = "right", uv = { 0.85, -0.35 }, sink = 0.07, color = "orange", mirror = true })
-- eyes: white ring, black pupil, glint
table.insert(add.Head, { "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.2 }, sink = 0.05, color = "white", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.28, 0.28, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- darker wing tips
table.insert(add.Arm, { "box", { 1.2, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = 0.07, color = "dark" })

-- toes
for _, u in { -0.5, 0.5 } do
	table.insert(add.Leg, { "box", { 0.12, 0.12, 0.18 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "beak", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Robin",
	scale = 0.6,
	palette = { base = "7A5634", dark = "4E3420", orange = "E8561C", white = "F4F0E8", beak = "2A2420", black = "0C0C0E", legs = "9A6E5A" },
	body = { w = 2.4, h = 2.4, d = 2.3, lean = 15, hipAt = 0.15 },
	leg = { len = 1.55, thick = 0.26, x = 0.5, footLen = 0.75, footH = 0.18, color = "legs", foot = "legs" },
	neck = { len = 0.6, w = 1.7, d = 1.7, angle = 0 },
	head = { w = 1.9, h = 1.75, len = 1.75, fwd = 0.12, up = 0.2 },
	arm = { len = 2.0, thick = 0.3, depth = 1.5, at = 0.8, angle = -14 },
	tail = { len = 2.2, w = 1.0, t = 0.3, angle = 135, rise = 0.8, color = "dark" },
	add = add,
}
