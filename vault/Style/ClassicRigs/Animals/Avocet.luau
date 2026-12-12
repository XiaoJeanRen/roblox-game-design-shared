-- Avocet (v1, 2026-11-27): Biped template. Pied avocet: slim white body leaning forward, black cap and nape,
-- black stripes on the folded wings, very long blue-grey legs, and a very thin long black beak curving upward
-- (two angled boxes).
local add = { Head = {}, Body = {}, Leg = {}, Tail = {} }

-- black wing stripes on both sides and a black bar on the back
table.insert(add.Body, { "box", { 1.4, 0.3, 0.12 }, on = "body", face = "right", uv = { 0, 0.45 }, sink = 0.05, color = "black", mirror = true })
table.insert(add.Body, { "box", { 1.0, 0.25, 0.12 }, on = "body", face = "right", uv = { 0.1, -0.1 }, sink = 0.05, color = "black", mirror = true })
table.insert(add.Body, { "box", { 0.9, 1.2, 0.12 }, on = "body", face = "back", uv = { 0, 0.1 }, sink = 0.05, color = "black" })

-- head: black cap, eyes, thin upturned beak
table.insert(add.Head, { "box", { 0.8, 0.8, 0.14 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "black" })
table.insert(add.Head, { "box", { 0.8, 0.35, 0.12 }, on = "skull", face = "back", uv = { 0, 0.3 }, sink = 0.05, color = "black" })
table.insert(add.Head, { "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "right", uv = { 0.25, 0.05 }, sink = 0.04, color = "eye", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.1, 0.9 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "black", mat = "smooth", name = "beak1" })
table.insert(add.Head, { "box", { 0.1, 0.09, 0.8 }, { 0, 0.12, -0.78 }, "black", rel = "beak1", rot = { 18, 0, 0 }, mat = "smooth" })

-- toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.12, 0.11, 0.24 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "legs", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Avocet",
	scale = 0.55,
	palette = { base = "F2F2EE", black = "121214", eye = "6A2A20", head = "F2F2EE", legs = "56708C", foot = "48607A" },
	body = { w = 1.6, h = 1.6, d = 2.6, lean = 50, hipAt = 0.1 },
	leg = { len = 3.2, thick = 0.24, x = 0.4, footLen = 0.7, footH = 0.16, color = "legs", foot = "foot" },
	neck = { len = 1.2, w = 0.6, d = 0.6, angle = 20, rise = 0.2, color = "base" },
	head = { w = 0.9, h = 0.85, len = 0.95, fwd = 0.3, up = 0.25, color = "head" },
	tail = { len = 0.8, w = 0.8, t = 0.2, angle = 100, rise = 0.3, color = "base" },
	add = add,
}
