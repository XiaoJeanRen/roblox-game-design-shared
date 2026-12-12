-- Gibbon (v1, 2026-11-27): Biped template. White-handed / lar gibbon walking upright with its very long arms raised
-- overhead for balance (hanging down they vanished against the black body): small slim black ape, white hands and feet, a white ring framing a dark bare face, amber eyes,
-- small round head, no tail.
local add = { Head = {}, Body = {}, Leg = {}, Arm = {} }

-- face: white ring (frame) with the dark bare face on it, eyes, nostrils, mouth
table.insert(add.Head, { "box", { 1.24, 1.2, 0.12 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "white", name = "ring" })
table.insert(add.Head, { "box", { 0.86, 0.82, 0.12 }, on = "ring", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "face", name = "face" })
table.insert(add.Head, { "box", { 0.24, 0.22, 0.09 }, on = "face", face = "front", uv = { 0.48, 0.4 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.08 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.4, 0.28, 0.25 }, on = "face", face = "front", uv = { 0, -0.45 }, sink = 0.05, color = "face", name = "snout" })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.06 }, on = "snout", face = "front", uv = { 0.4, 0.35 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
-- small round ears
table.insert(add.Head, { "box", { 0.4, 0.4, 0.14 }, on = "skull", face = "right", uv = { 0.1, 0.05 }, sink = 0.05, color = "face", mirror = true })

-- white hands and feet
table.insert(add.Leg, { "box", { 0.62, 0.24, 0.6 }, on = "foot", face = "top", uv = { 0, 0.3 }, sink = 0.12, color = "white" })

return {
	archetype = "Biped",
	name = "Gibbon",
	scale = 0.75,
	palette = { base = "1A1816", face = "3A302A", white = "F0ECE2", eye = "B0702A", black = "0A0A0A" },
	body = { w = 1.7, h = 2.1, d = 1.2, lean = 8, hipAt = 0.12 },
	leg = { len = 1.4, thick = 0.45, depth = 0.5, footLen = 0.9, footH = 0.24 },
	neck = { len = 0.5, w = 0.7, d = 0.7, angle = 0 },
	head = { w = 1.42, h = 1.4, len = 1.3, fwd = 0.15, up = 0.2 },
	arm = { len = 3.0, thick = 0.36, depth = 0.4, at = 0.9, angle = 155, hand = { size = 0.5, color = "white" } },
	add = add,
}
