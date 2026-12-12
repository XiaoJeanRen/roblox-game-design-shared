-- Woodpecker (v1, 2026-11-27): Biped template. Black-and-white woodpecker: small upright black body with a white
-- belly, white bars across the back and folded wings (loops), black head with white cheek and brow stripes, a bright
-- red crest standing on the crown, a long straight smooth chisel bill, a stiff black tail pointing straight down,
-- short grey legs.
local add = { Head = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- white belly and barred back
table.insert(add.Body, { "box", { 1.5, 2.0, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "white" })
for _, v in { -0.55, -0.15, 0.25, 0.65 } do
	table.insert(add.Body, { "box", { 1.56, 0.2, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07, color = "white" })
end
-- barred wings
for _, v in { -0.7, -0.3, 0.1, 0.5 } do
	table.insert(add.Arm, { "box", { 1.2, 0.18, 0.14 }, on = "arm", face = "right", uv = { 0, v }, sink = 0.07, color = "white" })
end
-- white tail edge bars
table.insert(add.Tail, { "box", { 0.7, 0.4, 0.12 }, on = "tail", face = "back", uv = { 0, -0.6 }, sink = 0.06, color = "white" })

-- chisel bill
table.insert(add.Head, { "box", { 0.34, 0.32, 1.7 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.26, 0.14, 0.3 }, on = "bill", face = "front", uv = { 0, 0 }, sink = 0.05, color = "bill", mat = "smooth" })
-- red crest: block on the rear crown plus a raised tuft
table.insert(add.Head, { "box", { 1.2, 1.2, 0.3 }, on = "skull", face = "top", uv = { 0, -0.15 }, sink = 0.05, color = "red", name = "crest" })
table.insert(add.Head, { "box", { 0.7, 0.6, 0.45 }, on = "crest", face = "top", uv = { 0, -0.45 }, sink = 0.08, color = "red" })
-- white cheek stripe and brow stripe, eye on the brow stripe
table.insert(add.Head, { "box", { 1.2, 0.32, 0.14 }, on = "skull", face = "right", uv = { 0.05, -0.4 }, sink = 0.07, color = "white", mirror = true })
table.insert(add.Head, { "box", { 1.1, 0.4, 0.12 }, on = "skull", face = "right", uv = { 0.0, 0.3 }, sink = 0.06, color = "white", name = "brow", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.1 }, on = "brow", face = "right", uv = { 0.45, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- claws
for _, u in { -0.5, 0.5 } do
	table.insert(add.Leg, { "box", { 0.14, 0.14, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Woodpecker",
	scale = 0.6,
	palette = { base = "18181C", white = "F4F2EC", red = "D8201E", bill = "74747C", black = "0C0C0E", legs = "6E6862" },
	body = { w = 1.9, h = 2.8, d = 1.8, lean = 20, hipAt = 0.15 },
	leg = { len = 1.2, thick = 0.42, x = 0.5, footLen = 0.9, footH = 0.22, color = "legs", foot = "legs" },
	neck = { len = 0.9, w = 1.3, d = 1.3, angle = 12 },
	head = { w = 1.5, h = 1.4, len = 1.5, fwd = 0.15, up = 0.2 },
	arm = { len = 2.3, thick = 0.3, depth = 1.4, at = 0.82, angle = -8 },
	tail = { len = 1.6, w = 0.95, t = 0.3, angle = 18, rise = 0.6 },
	add = add,
}
