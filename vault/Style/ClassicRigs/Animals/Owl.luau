-- Owl (v1, 2026-11-27): Biped template. Upright barrel body, big head with a flat pale face disc, huge yellow eyes,
-- small hooked beak, ear tufts (wedges), wings folded at the sides, short feathered legs with dark claws.
local add = { Body = {}, Head = {}, Leg = {} }

-- belly panel with small chevron flecks
table.insert(add.Body, { "box", { 2.1, 2.3, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly", name = "belly" })
for _, row in { { 0.45, { -0.45, 0, 0.45 } }, { 0.05, { -0.22, 0.22 } }, { -0.35, { -0.45, 0, 0.45 } } } do
	for _, u in row[2] do
		table.insert(add.Body, { "box", { 0.32, 0.12, 0.06 }, on = "belly", face = "front", uv = { u, row[1] }, sink = 0.02, color = "dark" })
	end
end

-- face disc, eyes, beak
table.insert(add.Head, { "box", { 2.9, 2.1, 0.12 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "face", name = "face" })
table.insert(add.Head, { "box", { 1.0, 1.0, 0.08 }, on = "face", face = "front", uv = { 0.5, 0.22 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.5, 0.06 }, on = "eye", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.13, 0.09 }, on = "pupil", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.36, 0.5, 0.4 }, on = "face", face = "front", uv = { 0, -0.3 }, sink = 0.04, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.24, 0.28, 0.2 }, on = "beak", face = "front", uv = { 0, -0.55 }, sink = 0.04, color = "beak", mat = "smooth" })
-- brow line between the eyes and ear tufts
table.insert(add.Head, { "box", { 0.9, 0.2, 0.1 }, on = "face", face = "front", uv = { 0, 0.72 }, sink = 0.03, color = "dark" })
table.insert(add.Head, { "wedge", { 0.6, 0.7, 0.85 }, on = "skull", face = "top", uv = { 0.68, -0.25 }, sink = 0.05, color = "dark", mirror = true })

-- talons
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.14, 0.18, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Owl",
	scale = 0.8,
	palette = { base = "7A4E2C", dark = "4E301C", face = "E6CFA6", belly = "D4B68C", eye = "F5C531", black = "14161C", white = "FFFFFF", beak = "2E2A26", feet = "D8B24E", claw = "1E1E24" },
	body = { w = 2.8, h = 3.0, d = 2.6, lean = 0, hipAt = 0.1 },
	leg = { len = 0.7, thick = 0.6, x = 0.7, footLen = 1.5, footH = 0.25, color = "feet" },
	neck = { len = 0.6, w = 2.5, d = 2.3, angle = 0 },
	head = { w = 3.45, h = 2.5, len = 2.5, up = 0.3, fwd = 0 },
	arm = { len = 2.6, thick = 0.35, depth = 2.0, at = 0.9, angle = 0, color = "dark" },
	tail = { len = 1.0, w = 1.6, t = 0.35, angle = 35, color = "dark" },
	add = add,
}
