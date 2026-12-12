-- Stork (v1, 2026-11-27): Biped template. White stork: level white body on very long red legs with backward knees,
-- long straight white neck, small head with a long straight smooth red bill, black eyes, folded white wings whose
-- rear half (flight feathers) is black and runs past the short white tail.
local add = { Head = {}, Leg = {}, Shin = {}, Tail = {}, Arm = {} }

-- long straight bill, slightly thinner tip
table.insert(add.Head, { "box", { 0.42, 0.4, 2.2 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "red", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.3, 0.28, 0.6 }, on = "bill", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "red", mat = "smooth" })
-- eyes with a dark mask patch
table.insert(add.Head, { "box", { 0.42, 0.36, 0.1 }, on = "skull", face = "right", uv = { 0.4, 0.15 }, sink = 0.04, color = "mask", mat = "smooth", name = "mask", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "mask", face = "right", uv = { 0, 0.1 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- black flight feathers: rear half of the folded wing plus a tip past the tail
table.insert(add.Arm, { "box", { 1.4, 1.5, 0.14 }, on = "arm", face = "right", uv = { 0, -0.5 }, sink = 0.07, color = "black" })
table.insert(add.Arm, { "box", { 0.5, 1.0, 0.3 }, on = "arm", face = "bottom", uv = { 0, 0 }, sink = 0.08, color = "black" })

-- toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.14, 0.12, 0.28 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Stork",
	scale = 0.7,
	palette = { base = "F6F5F0", red = "D8382A", dark = "8A2016", black = "16161A", mask = "2A2A2E" },
	body = { w = 2.2, h = 3.2, d = 2.0, lean = 72, hipAt = 0.45 },
	leg = { len = 4.6, thick = 0.4, x = 0.6, knee = true, kneeAt = 0.5, shin = 0.8, color = "red", foot = "red", footLen = 1.2, footH = 0.2 },
	neck = { len = 2.8, w = 0.9, d = 0.95, angle = 12, rise = 0.4 },
	head = { w = 1.05, h = 0.95, len = 1.25, fwd = 0.2, up = 0.1 },
	arm = { len = 3.2, thick = 0.32, depth = 1.6, at = 0.7, angle = -78, color = "base" },
	tail = { len = 1.2, w = 1.2, t = 0.32, angle = 105, rise = 0.5 },
	add = add,
}
