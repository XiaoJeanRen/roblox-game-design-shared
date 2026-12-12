-- Quetzal (v1, 2026-11-27): Biped template. Resplendent quetzal: small upright bird, shimmering green head, back and
-- wings, a short spiky green crest, bright red belly, small yellow beak, big dark eyes, and two extremely long green
-- tail streamers (a short tail base + a short second segment carrying two long thin strips).
local add = { Head = {}, Body = {}, Leg = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- short spiky crest: staggered triangles standing on the crown
for i, c in { { 0.55, 0 }, { 0.1, 0.32 }, { 0.1, -0.32 }, { -0.35, 0 } } do
	table.insert(add.Head, { "box", { 0.18, 0.55, 0.55 }, on = "skull", face = "top", uv = { c[2], c[1] }, sink = 0.27 + i * 0.01, rot = { 45, 0, 0 }, color = "base" })
end
-- small yellow beak
table.insert(add.Head, { "box", { 0.5, 0.4, 0.45 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "yellow", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.3, 0.22, 0.25 }, on = "beak", face = "front", uv = { 0, -0.2 }, sink = 0.04, color = "yellow", mat = "smooth" })
-- big dark eyes with a glint
table.insert(add.Head, { "box", { 0.42, 0.42, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.15 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- bright red belly
table.insert(add.Body, { "box", { 1.5, 1.6, 0.14 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "red" })
table.insert(add.Body, { "box", { 1.2, 1.0, 0.14 }, on = "body", face = "right", uv = { 0.2, -0.45 }, sink = 0.07, color = "red", mirror = true })

-- dark wing ends
table.insert(add.Arm, { "box", { 1.1, 0.7, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = 0.07, color = "dark" })

-- two very long streamers on the tail tip segment (thin strips, gap > 2x their width)
for _, x in { -0.32, 0.32 } do
	table.insert(add.Tail2, { "box", { 0.34, 9.0, 0.1 }, { x * 1.4, -4.6, 0 }, "base", rel = "tail2" })
end

-- toes
for _, u in { -0.5, 0.5 } do
	table.insert(add.Leg, { "box", { 0.16, 0.14, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Quetzal",
	scale = 0.6,
	palette = { base = "1C8C44", dark = "0F5A2A", red = "D8202A", yellow = "F2C81E", black = "0C0C0E", white = "FFFFFF", legs = "5A4A3A" },
	body = { w = 1.9, h = 2.4, d = 1.8, lean = 15, hipAt = 0.12 },
	leg = { len = 1.2, thick = 0.38, x = 0.5, footLen = 0.8, footH = 0.2, color = "legs", foot = "legs" },
	neck = { len = 0.6, w = 1.4, d = 1.3, angle = 0 },
	head = { w = 1.6, h = 1.5, len = 1.5, fwd = 0.1, up = 0.25 },
	arm = { len = 2.2, thick = 0.32, depth = 1.4, at = 0.85, angle = -15, color = "base" },
	tail = { len = 1.4, w = 0.9, t = 0.3, angle = 100, rise = 0.5,
		seg2 = { len = 0.6, w = 0.6, t = 0.22, angle = 95 } },
	add = add,
}
