-- Cardinal (v1, 2026-11-27): Biped template. Northern cardinal: small bright red songbird, tall pointed crest,
-- black face mask around a short orange cone beak, darker red wings and tail.
local add = { Head = {}, Neck = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- pointed crest: stacked boxes on the skull top, leaning back
table.insert(add.Head, { "box", { 0.5, 1.1, 0.7 }, on = "skull", face = "top", uv = { 0, -0.15 }, sink = 0.1, color = "base", name = "crest" })
table.insert(add.Head, { "box", { 0.36, 0.6, 0.55 }, on = "crest", face = "top", uv = { 0, -0.35 }, sink = 0.08, color = "base" })

-- black mask on the skull front, orange cone beak on it
table.insert(add.Head, { "box", { 1.4, 1.0, 0.16 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "black", name = "mask" })
table.insert(add.Head, { "box", { 0.55, 0.45, 0.4 }, on = "mask", face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.3, 0.24, 0.3 }, on = "beak", face = "front", uv = { 0, -0.1 }, sink = 0.04, color = "beak", mat = "smooth" })
-- eyes: black with glint on the side
table.insert(add.Head, { "box", { 0.32, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.1 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- darker red wing tips
table.insert(add.Arm, { "box", { 1.2, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = 0.07, color = "dark" })

-- toes
for _, u in { -0.5, 0.5 } do
	table.insert(add.Leg, { "box", { 0.12, 0.12, 0.18 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "legs", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Cardinal",
	scale = 0.6,
	palette = { base = "B81420", dark = "6E0E16", black = "0C0C0E", beak = "D8641C", white = "F4F0E8", legs = "8A5A4E" },
	body = { w = 2.3, h = 2.5, d = 2.4, lean = 18, hipAt = 0.15 },
	leg = { len = 1.5, thick = 0.24, x = 0.5, footLen = 0.7, footH = 0.18, color = "legs", foot = "legs" },
	neck = { len = 0.6, w = 1.6, d = 1.6, angle = 0 },
	head = { w = 1.8, h = 1.7, len = 1.7, fwd = 0.12, up = 0.2 },
	arm = { len = 2.1, thick = 0.3, depth = 1.6, at = 0.8, angle = -14 },
	tail = { len = 2.6, w = 0.9, t = 0.3, angle = 125, rise = 0.8, color = "dark" },
	add = add,
}
