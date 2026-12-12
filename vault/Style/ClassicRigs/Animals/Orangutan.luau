-- Orangutan (v1, 2026-11-27): Biped template. Flanged male orangutan standing upright: shaggy orange-red hair as
-- stepped fringes on the body sides and arms, very long arms with knuckles on the ground, short legs, round pale belly,
-- wide dark cheek pads framing a small bare face, hair crown.
local add = { Head = {}, Body = {}, Leg = {}, Arm = {} }

-- cheek pads: one wide dark plate on the skull front, the small bare face on it
table.insert(add.Head, { "box", { 2.7, 1.7, 0.3 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "pad", name = "pads" })
table.insert(add.Head, { "box", { 1.2, 1.3, 0.14 }, on = "pads", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "skin", name = "face" })
table.insert(add.Head, { "box", { 1.0, 0.18, 0.18 }, on = "face", face = "front", uv = { 0, 0.62 }, sink = 0.04, color = "pad", name = "brow" })
table.insert(add.Head, { "box", { 0.22, 0.22, 0.09 }, on = "face", face = "front", uv = { 0.4, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.8, 0.55, 0.3 }, on = "face", face = "front", uv = { 0, -0.5 }, sink = 0.05, color = "lip", mat = "smooth", name = "snout" })
table.insert(add.Head, { "box", { 0.12, 0.1, 0.09 }, on = "snout", face = "front", uv = { 0.3, 0.5 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.09, 0.09 }, on = "snout", face = "front", uv = { 0, -0.4 }, color = "black", mat = "smooth" })
-- shaggy hair crown and side tufts
table.insert(add.Head, { "box", { 1.6, 1.4, 0.35 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.1, color = "hair2" })
table.insert(add.Head, { "box", { 0.4, 0.4, 0.4 }, on = "skull", face = "top", uv = { 0, 0.3 }, sink = 0.2, rot = { 45, 0, 0 }, color = "hair2" })

-- round belly: two stepped boxes
table.insert(add.Body, { "box", { 1.9, 1.8, 0.46 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "belly", name = "belly" })
table.insert(add.Body, { "box", { 1.4, 1.2, 0.3 }, on = "belly", face = "front", uv = { 0, 0 }, sink = 0.05, color = "belly" })
-- stepped hair fringes hanging down the body sides and back
for i, s in { { 2.0, 0.3, -0.45 }, { 1.6, 0.3, -0.85 } } do
	table.insert(add.Body, { "box", { s[1], 0.7, s[2] }, on = "body", face = "right", uv = { 0.1, s[3] }, sink = 0.05 + 0.03 * i, color = "hair2", mirror = true })
end
table.insert(add.Body, { "box", { 2.4, 1.0, 0.3 }, on = "body", face = "back", uv = { 0, -0.7 }, sink = 0.05, color = "hair2" })

-- stepped shaggy cuffs and a long hair fringe behind each arm
table.insert(add.Arm, { "box", { 0.98, 0.7, 1.08 }, { 0, 0.4, 0 }, "hair2", rel = "arm" })
table.insert(add.Arm, { "box", { 0.98, 0.6, 1.08 }, { 0, -0.6, 0 }, "hair2", rel = "arm" })
table.insert(add.Arm, { "box", { 0.7, 1.6, 0.3 }, { 0, -0.1, 0.55 }, "hair2", rel = "arm" })
-- dark knuckles
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Arm, { "box", { 0.2, 0.16, 0.12 }, on = "hand", face = "front", uv = { u, -0.5 }, sink = 0.04, color = "skin", mat = "smooth" })
end

-- toes
for _, u in { -0.5, 0.5 } do
	table.insert(add.Leg, { "box", { 0.24, 0.14, 0.16 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "skin" })
end

return {
	archetype = "Biped",
	name = "Orangutan",
	scale = 0.95,
	palette = { base = "B4441A", hair2 = "862E10", belly = "D27A44", pad = "4E3E34", skin = "6E5444", lip = "8A6A58", black = "100C0A", white = "FFFFFF" },
	body = { w = 3.0, h = 2.8, d = 2.4, lean = 8, hipAt = 0.1 },
	leg = { len = 1.1, thick = 0.9, depth = 0.95, footLen = 1.4, footH = 0.32, foot = "skin" },
	neck = { len = 0.5, w = 1.4, d = 1.4, angle = 8 },
	head = { w = 2.0, h = 1.8, len = 1.7, fwd = 0.25, up = 0.1 },
	arm = { len = 3.3, thick = 0.8, depth = 0.9, at = 0.85, angle = 25, sink = 0.0, hand = { size = 0.85, color = "skin" } },
	add = add,
}
