-- Pigeon (v1, 2026-11-27): Biped template. Plump grey rock pigeon: round low body with a puffed chest, small head on
-- a short darker neck with green and purple sheen patches, small dark beak with a white cere, orange eyes, paler grey
-- wings with two dark wing bars, dark-tipped tail, short pink-red legs.
local add = { Head = {}, Neck = {}, Leg = {}, Tail = {}, Arm = {}, Body = {} }

-- small beak + white cere on its base
table.insert(add.Head, { "box", { 0.4, 0.32, 0.6 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.46, 0.24, 0.18 }, on = "beak", face = "top", uv = { 0, -0.4 }, sink = 0.08, color = "cere", mat = "smooth" })
-- orange eyes with black pupils
table.insert(add.Head, { "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.25 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.18, 0.1 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- iridescent neck: green upper patch, purple lower patch on each side
table.insert(add.Neck, { "box", { 1.1, 0.45, 0.14 }, on = "neck", face = "right", uv = { 0, 0.3 }, sink = 0.07, color = "green", mirror = true })
table.insert(add.Neck, { "box", { 1.1, 0.45, 0.14 }, on = "neck", face = "right", uv = { 0, -0.3 }, sink = 0.04, color = "purple", mirror = true })

-- two dark wing bars
table.insert(add.Arm, { "box", { 1.4, 0.3, 0.14 }, on = "arm", face = "right", uv = { 0, -0.1 }, sink = 0.07, color = "bar" })
table.insert(add.Arm, { "box", { 1.4, 0.3, 0.14 }, on = "arm", face = "right", uv = { 0, -0.5 }, sink = 0.07, color = "bar" })

-- dark tail tip
table.insert(add.Tail, { "box", { 1.2, 0.5, 0.14 }, on = "tail", face = "back", uv = { 0, -0.7 }, sink = 0.07, color = "bar" })

-- toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Leg, { "box", { 0.16, 0.12, 0.22 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Pigeon",
	scale = 0.65,
	palette = { base = "565254", wing = "77727A", neck = "3C3A42", green = "3E8A5A", purple = "7A4A8C", bar = "24242A",
		beak = "2E2A2E", cere = "F2F0EA", eye = "E07A2A", black = "0E0E10", legs = "D2485E", claw = "3A2A2E" },
	body = { w = 2.5, h = 2.8, d = 2.5, lean = 40, hipAt = 0.25 },
	leg = { len = 2.0, thick = 0.4, x = 0.65, footLen = 0.9, footH = 0.2, color = "legs" },
	neck = { len = 1.7, w = 1.3, d = 1.3, angle = 12, rise = 0.35, color = "neck" },
	head = { w = 1.4, h = 1.2, len = 1.4, fwd = 0.2, up = 0.25, color = "neck" },
	arm = { len = 2.4, thick = 0.32, depth = 1.8, at = 0.72, angle = -45, color = "wing" },
	tail = { len = 1.7, w = 1.3, t = 0.3, angle = 112, rise = 0.4 },
	add = add,
}
