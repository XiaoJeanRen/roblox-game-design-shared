-- Magpie (v1, 2026-11-27): Biped template. Black-and-white magpie: black head, chest and back, white belly panel and
-- white shoulder patches on the folded wings, a glossy blue-green wing panel, a very long stepped dark tail in two
-- segments with a narrower tip, short dark legs, short thick smooth black beak.
local add = { Head = {}, Body = {}, Leg = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- white belly (rear half of the belly face; the chest end stays black)
table.insert(add.Body, { "box", { 1.5, 1.5, 0.14 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "white" })
-- white flank patch under each wing
table.insert(add.Body, { "box", { 0.14, 1.0, 0.9 }, on = "body", face = "right", uv = { 0.35, -0.2 }, sink = 0.07, color = "white", mirror = true })

-- wings: white shoulder patch at the top, glossy blue-green panel below, black tips stay
table.insert(add.Arm, { "box", { 1.2, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, 0.6 }, sink = 0.07, color = "white" })
table.insert(add.Arm, { "box", { 1.2, 0.9, 0.14 }, on = "arm", face = "right", uv = { 0, -0.1 }, sink = 0.07, color = "sheen" })

-- tail gloss on the upper face and a narrower stepped tip on the second segment
table.insert(add.Tail, { "box", { 0.6, 1.6, 0.12 }, on = "tail", face = "back", uv = { 0, -0.1 }, sink = 0.06, color = "gloss" })
table.insert(add.Tail2, { "box", { 0.46, 2.0, 0.12 }, on = "tail2", face = "back", uv = { 0, 0 }, sink = 0.06, color = "gloss" })
table.insert(add.Tail2, { "box", { 0.48, 0.8, 0.24 }, on = "tail2", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "base" })

-- short thick beak
table.insert(add.Head, { "box", { 0.46, 0.4, 0.75 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.3, 0.24, 0.3 }, on = "beak", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "beak", mat = "smooth" })
-- eyes: grey ring so the dark eye reads on the black head, black pupil, white glint
table.insert(add.Head, { "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "right", uv = { 0.4, 0.25 }, sink = 0.04, color = "ring", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.14, 0.13, 0.24 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Magpie",
	scale = 0.62,
	palette = { base = "17171B", white = "F4F4F0", sheen = "1F7A80", gloss = "24504A", beak = "0E0E10", black = "060608",
		ring = "6A6660", legs = "3A3A3E" },
	body = { w = 1.9, h = 2.8, d = 1.8, lean = 45, hipAt = 0.2 },
	leg = { len = 2.1, thick = 0.34, x = 0.5, footLen = 0.9, footH = 0.2, color = "legs", foot = "legs" },
	neck = { len = 0.95, w = 1.2, d = 1.2, angle = 20, rise = 0.2 },
	head = { w = 1.55, h = 1.4, len = 1.55, fwd = 0.2, up = 0.15 },
	arm = { len = 2.6, thick = 0.3, depth = 1.5, at = 0.75, angle = -45 },
	tail = { len = 2.4, w = 0.9, t = 0.36, angle = 116, rise = 0.4, seg2 = { len = 3.0, w = 0.7, t = 0.3, angle = 112 } },
	add = add,
}
