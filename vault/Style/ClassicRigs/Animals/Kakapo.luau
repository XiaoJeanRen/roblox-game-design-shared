-- Kakapo (v1, 2026-11-27): Biped template. Fat round flightless parrot: wide moss-green body leaning forward on short
-- thick legs, big grey feet, fine dark barring on the back, wings and crown, a flat pale owl-like face disc on the
-- front of the head, dark eyes on it, a short grey hooked beak, a short tail.
local add = { Body = {}, Head = {}, Leg = {}, Arm = {}, Tail = {} }

-- flat pale face disc with eyes and the hooked beak on it
table.insert(add.Head, { "box", { 1.9, 1.4, 0.16 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.06, color = "face", name = "disc" })
table.insert(add.Head, { "box", { 0.32, 0.32, 0.12 }, on = "disc", face = "front", uv = { 0.55, 0.35 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.45, 0.5, 0.4 }, on = "disc", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.3, 0.28, 0.25 }, on = "beak", face = "bottom", uv = { 0, 0.4 }, sink = 0.05, color = "beak", mat = "smooth" })
-- face whisker feathers: short pale bristles fanning out beside the beak
for _, u in { 0.35, 0.55 } do
	table.insert(add.Head, { "box", { 0.08, 0.3, 0.12 }, on = "disc", face = "front", uv = { u, -0.45 }, sink = 0.04, rot = { 0, 0, u * 40 }, color = "whisk", mirror = true })
end

-- fine dark barring: thin staggered bars on the crown, the back and the wings
for i, v in { -0.6, -0.2, 0.2 } do
	table.insert(add.Head, { "box", { 1.2, 0.09, 0.12 }, on = "skull", face = "top", uv = { (i % 2 == 0) and 0.1 or -0.1, v - 0.2 }, sink = 0.06, color = "bar" })
end
for i, v in { -0.7, -0.4, -0.1, 0.2, 0.5, 0.8 } do
	table.insert(add.Body, { "box", { 1.3, 0.1, 0.12 }, on = "body", face = "back", uv = { (i % 2 == 0) and 0.12 or -0.12, v }, sink = 0.06, color = "bar" })
end
for i, v in { -0.6, -0.25, 0.1, 0.45 } do
	table.insert(add.Arm, { "box", { 1.0, 0.1, 0.12 }, on = "arm", face = "right", uv = { (i % 2 == 0) and 0.1 or -0.1, v }, sink = 0.06, color = "bar" })
end
table.insert(add.Tail, { "box", { 0.8, 0.1, 0.12 }, on = "tail", face = "back", uv = { 0, 0 }, sink = 0.06, color = "bar" })

-- pale yellow-green belly
table.insert(add.Body, { "box", { 1.6, 1.5, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" })

-- big grey toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Leg, { "box", { 0.22, 0.2, 0.35 }, on = "foot", face = "front", uv = { u, -0.15 }, sink = 0.05, color = "grey", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Kakapo",
	scale = 0.7,
	palette = { base = "344C18", bar = "202C10", belly = "A6A848", face = "D6CC92", whisk = "A89C6A", beak = "5E5850",
		grey = "6A625A", black = "0E0E0C", white = "FFFFFF" },
	body = { w = 2.7, h = 2.6, d = 2.5, lean = 35, hipAt = 0.15 },
	leg = { len = 1.5, thick = 0.6, depth = 0.65, x = 0.7, footLen = 1.3, footH = 0.3, color = "grey", foot = "grey" },
	neck = { len = 0.6, w = 2.0, d = 1.9, angle = 15 },
	head = { w = 2.3, h = 1.8, len = 1.8, fwd = 0.15, up = 0.2 },
	arm = { len = 1.6, thick = 0.32, depth = 1.3, at = 0.85, angle = -25 },
	tail = { len = 1.1, w = 1.2, t = 0.3, angle = 120, rise = 0.4 },
	add = add,
}
