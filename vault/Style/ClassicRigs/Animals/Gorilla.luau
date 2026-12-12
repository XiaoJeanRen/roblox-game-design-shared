-- Gorilla (v1, 2026-11-27): Biped template. Silverback standing upright: heavy dark body, long thick arms with big
-- grey hands reaching near the ground, short legs, grey face and chest, heavy brow, crest on the head, silver back.
local add = { Head = {}, Body = {}, Leg = {} }

-- face: grey skin panel, heavy brow, eyes, dark smooth muzzle with nostrils
table.insert(add.Head, { "box", { 1.9, 1.6, 0.14 }, on = "skull", face = "front", uv = { 0, -0.18 }, sink = 0.07, color = "face", name = "face" })
table.insert(add.Head, { "box", { 2.1, 0.4, 0.4 }, on = "face", face = "front", uv = { 0, 0.72 }, sink = 0.05, color = "base", name = "brow" })
table.insert(add.Head, { "box", { 0.34, 0.3, 0.09 }, on = "face", face = "front", uv = { 0.42, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.5, 0.72, 0.45 }, on = "face", face = "front", uv = { 0, -0.45 }, sink = 0.05, color = "skin", mat = "smooth", name = "snout" })
table.insert(add.Head, { "box", { 0.24, 0.18, 0.09 }, on = "snout", face = "front", uv = { 0.35, 0.45 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.9, 0.09, 0.09 }, on = "snout", face = "front", uv = { 0, -0.45 }, color = "black", mat = "smooth" })
-- sagittal crest and small ears
table.insert(add.Head, { "box", { 1.1, 1.4, 0.5 }, on = "skull", face = "top", uv = { 0, -0.15 }, sink = 0.1, color = "base" })
table.insert(add.Head, { "box", { 0.5, 0.6, 0.2 }, on = "skull", face = "right", uv = { -0.1, 0.1 }, sink = 0.05, color = "face", mirror = true })

-- grey chest, silver back panel
table.insert(add.Body, { "box", { 2.2, 1.8, 0.14 }, on = "body", face = "front", uv = { 0, 0.4 }, sink = 0.07, color = "face" })
table.insert(add.Body, { "box", { 2.9, 2.6, 0.2 }, on = "body", face = "back", uv = { 0, 0.15 }, sink = 0.07, color = "silver" })

-- toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.22, 0.16, 0.18 }, on = "foot", face = "front", uv = { u, -0.25 }, sink = 0.04, color = "skin", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Gorilla",
	scale = 1,
	palette = { base = "262220", face = "5C5450", skin = "3A3432", silver = "7A726C", black = "100E0E", white = "FFFFFF" },
	body = { w = 3.4, h = 3.4, d = 2.6, lean = 15, hipAt = 0.1 },
	leg = { len = 1.6, thick = 1.1, depth = 1.2, footLen = 1.7, footH = 0.35, foot = "face" },
	neck = { len = 0.5, w = 1.6, d = 1.6, angle = 10 },
	head = { w = 2.4, h = 2.3, len = 2.1, fwd = 0.25, up = 0.0 },
	arm = { len = 3.6, thick = 1.1, depth = 1.2, at = 0.85, angle = 8, hand = { size = 1.15, color = "face" } },
	add = add,
}
