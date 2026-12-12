-- Jacana (v1, 2026-11-27): Biped template. Small chestnut water bird with a glossy black head and neck, a yellow
-- bill with a blue shield plate on the forehead, yellow flight-feather patch on the wings, long greenish legs and
-- enormously long thin toes spread wide on each foot (the signature).
local add = { Head = {}, Body = {}, Arm = {}, Shin = {} }

-- yellow bill and the blue frontal shield above it
table.insert(add.Head, { "box", { 0.34, 0.3, 0.7 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.06, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.2, 0.18, 0.3 }, on = "bill", face = "front", uv = { 0, -0.2 }, sink = 0.04, color = "bill", mat = "smooth" })
table.insert(add.Head, { "box", { 0.42, 0.5, 0.16 }, on = "skull", face = "front", uv = { 0, 0.45 }, sink = 0.04, color = "shield", mat = "smooth" })

-- eyes
table.insert(add.Head, { "box", { 0.24, 0.24, 0.12 }, on = "skull", face = "right", uv = { 0.4, 0.2 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- yellow flight feathers on the wing ends
table.insert(add.Arm, { "box", { 0.7, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.55 }, sink = 0.07, color = "yellow" })

-- the enormous toes: three long forward toes fanned out and one long back toe
table.insert(add.Shin, { "box", { 0.09, 0.08, 1.8 }, on = "foot", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "legs", mat = "smooth" })
table.insert(add.Shin, { "box", { 0.09, 0.08, 1.35 }, on = "foot", face = "front", uv = { 0.7, -0.3 }, sink = 0.05, rot = { 0, 30, 0 }, color = "legs", mat = "smooth" })
table.insert(add.Shin, { "box", { 0.09, 0.08, 1.35 }, on = "foot", face = "front", uv = { -0.7, -0.3 }, sink = 0.05, rot = { 0, -30, 0 }, color = "legs", mat = "smooth" })
table.insert(add.Shin, { "box", { 0.09, 0.08, 1.5 }, on = "foot", face = "back", uv = { 0, -0.3 }, sink = 0.05, color = "legs", mat = "smooth" })

return {
	archetype = "Biped",
	name = "Jacana",
	scale = 0.75,
	palette = { base = "7A3418", black = "141416", bill = "F2C81E", shield = "3A6EE0", eye = "E8D8A0",
		yellow = "D8C830", legs = "7C9440" },
	body = { w = 1.6, h = 2.2, d = 1.5, lean = 65, hipAt = 0.35 },
	leg = { len = 2.6, thick = 0.26, x = 0.7, knee = true, kneeAt = 0.5, shin = 0.85, color = "legs", foot = "legs", footLen = 0.5, footH = 0.14 },
	neck = { len = 1.2, w = 0.6, d = 0.6, angle = 20, rise = 0.15, color = "black" },
	head = { w = 0.9, h = 0.85, len = 0.95, fwd = 0.25, up = 0.15, color = "black" },
	arm = { len = 1.8, thick = 0.22, depth = 1.0, at = 0.7, angle = -50, color = "base" },
	tail = { len = 0.7, w = 0.8, t = 0.25, angle = 70, rise = 0.3, color = "base" },
	add = add,
}
