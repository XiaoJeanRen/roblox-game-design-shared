-- Oystercatcher (v1, 2026-11-27): Biped template. Stocky black-and-white shorebird: black head, neck, back and
-- wings, white belly, very long straight orange-red beak, red eye ring, pink legs, short black tail with white band.
local add = { Head = {}, Body = {}, Leg = {}, Tail = {}, Arm = {} }

-- long straight beak (smooth, no muzzle)
table.insert(add.Head, { "box", { 0.3, 0.26, 1.9 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
-- red eye: red ring, dark pupil
table.insert(add.Head, { "box", { 0.32, 0.32, 0.08 }, on = "skull", face = "right", uv = { 0.25, 0.25 }, color = "red", mat = "smooth", name = "eyering", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.16, 0.09 }, on = "eyering", face = "right", uv = { 0, 0 }, color = "pupil", mat = "smooth", mirror = true })

-- white belly
table.insert(add.Body, { "box", { 2.0, 1.6, 0.16 }, on = "body", face = "front", uv = { 0, -0.25 }, sink = 0.06, color = "white" })

-- white wing bar
table.insert(add.Arm, { "box", { 1.0, 0.3, 0.14 }, on = "arm", face = "right", uv = { 0, -0.1 }, sink = 0.07, color = "white" })

-- toes
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Leg, { "box", { 0.14, 0.12, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "toe", mat = "smooth" })
end

-- white tail band
for _, f in { "front", "back" } do
	table.insert(add.Tail, { "box", { 1.5, 0.3, 0.14 }, on = "tail", face = f, uv = { 0, 0.2 }, sink = 0.07, color = "white" })
end

return {
	archetype = "Biped",
	name = "Oystercatcher",
	scale = 0.7,
	palette = { base = "1A1A1C", white = "F4F4F2", beak = "D8401C", red = "C81E1E", pupil = "141210",
		feet = "D99A9A", toe = "A86E6E", wing = "222224" },
	body = { w = 2.6, h = 2.2, d = 2.7, lean = 15, hipAt = 0.3 },
	leg = { len = 2.4, thick = 0.4, x = 0.6, footLen = 0.9, footH = 0.2, color = "feet" },
	neck = { len = 1.2, w = 0.9, d = 0.95, angle = 15, rise = 0.25, color = "base" },
	head = { w = 1.1, h = 1.0, len = 1.1, up = 0.2, fwd = 0.2, color = "base" },
	arm = { len = 1.7, thick = 0.3, depth = 1.6, at = 0.6, angle = -30, color = "wing" },
	tail = { len = 1.2, w = 1.6, t = 0.25, angle = 150, rise = 0.6, color = "base" },
	add = add,
}
