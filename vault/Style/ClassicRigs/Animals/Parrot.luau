-- Parrot (v1, 2026-11-27): Biped template. Small scarlet macaw standing upright: red body and head, white face
-- patches, big smooth ivory hooked beak with a black lower beak, blue wings with a yellow band, long red / blue
-- two-part tail, short dark legs.
local add = { Head = {}, Body = {}, Arm = {}, Leg = {}, Tail2 = {} }

-- beak: ivory upper beak with a hook, black lower beak (all smooth, no muzzle)
table.insert(add.Head, { "box", { 0.95, 1.0, 0.9 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.66, 0.42, 0.62 }, on = "beak", face = "bottom", uv = { 0, 0.55 }, sink = 0.05, color = "beak", mat = "smooth" })
table.insert(add.Head, { "box", { 0.72, 0.4, 0.42 }, on = "skull", face = "front", uv = { 0, -0.72 }, sink = 0.1, color = "black", mat = "smooth" })
-- white face patches with eyes
table.insert(add.Head, { "box", { 1.1, 1.0, 0.12 }, on = "skull", face = "right", uv = { 0.35, -0.05 }, sink = 0.06, color = "white", mat = "smooth", name = "cheek", mirror = true })
table.insert(add.Head, { "box", { 0.4, 0.4, 0.09 }, on = "cheek", face = "right", uv = { 0.05, 0.3 }, color = "iris", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", mirror = true })

-- yellow band across each wing, green-free (scarlet macaw)
table.insert(add.Arm, { "box", { 1.7, 0.8, 0.14 }, on = "arm", face = "right", uv = { 0, 0.4 }, sink = 0.07, color = "yellow" })

-- zygodactyl toes
for _, u in { -0.55, 0.55 } do
	table.insert(add.Leg, { "box", { 0.18, 0.14, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

-- red tip on the blue tail end
table.insert(add.Tail2, { "box", { 0.6, 0.6, 0.12 }, on = "tail2", face = "back", uv = { 0, -0.6 }, sink = 0.06, color = "base" })

return {
	archetype = "Biped",
	name = "Parrot",
	scale = 0.6,
	palette = { base = "D62828", blue = "1E5BD6", yellow = "F7C823", beak = "D6C6A2", white = "FAF7F0", iris = "F2E28A", black = "14161C", feet = "4A4038" },
	body = { w = 2.2, h = 2.8, d = 2.0, lean = 15, hipAt = 0.1 },
	leg = { len = 1.5, thick = 0.45, x = 0.6, footLen = 1.0, footH = 0.25, color = "feet" },
	neck = { len = 0.6, w = 1.8, d = 1.7, angle = 0 },
	head = { w = 2.0, h = 1.9, len = 1.9, up = 0.25, fwd = 0.05 },
	arm = { len = 2.6, thick = 0.35, depth = 1.6, at = 0.88, angle = -15, color = "blue" },
	tail = { len = 2.0, w = 1.1, t = 0.42, angle = 70, color = "base", seg2 = { len = 2.4, w = 0.85, t = 0.36, angle = 78, color = "blue" } },
	add = add,
}
