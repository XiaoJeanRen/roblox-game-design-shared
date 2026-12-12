-- Compsognathus (v1, 2026-11-27): Biped template. Tiny chicken-sized green dinosaur: slender level body, long thin
-- neck, very long thin tail, small head with big eyes, two-fingered little hands, darker green stripes down the back,
-- pale belly. Kept under 5 studs long.
local add = { Body = {}, Neck = {}, Head = {}, Arm = {}, Shin = {}, Tail = {}, Tail2 = {} }

-- pale belly
table.insert(add.Body, { "box", { 0.8, 1.6, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- darker stripes across the back (body, tail)
for _, v in { -0.6, -0.1, 0.4 } do
	table.insert(add.Body, { "box", { 0.9, 0.28, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07, color = "stripe" })
end
for _, v in { -0.5, 0.2 } do
	table.insert(add.Tail, { "box", { 0.5, 0.3, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07, color = "stripe" })
end
table.insert(add.Tail2, { "box", { 0.3, 0.4, 0.12 }, on = "tail2", face = "back", uv = { 0, 0 }, sink = 0.06, color = "stripe" })
table.insert(add.Neck, { "box", { 0.3, 0.3, 0.12 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.06, color = "stripe" })

-- big eyes: pale ring, dark pupil, glint
table.insert(add.Head, { "box", { 0.5, 0.48, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.1 }, on = "eye", face = "right", uv = { 0.15, -0.05 }, sink = 0.04, color = "black", mat = "smooth", name = "pupil", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.09 }, on = "pupil", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
-- nostrils
table.insert(add.Head, { "box", { 0.08, 0.08, 0.08 }, on = "muzzle", face = "front", uv = { 0.5, 0.5 }, color = "black", mat = "smooth", mirror = true })

-- two little fingers on each hand
for _, u in { -0.45, 0.45 } do
	table.insert(add.Arm, { "box", { 0.07, 0.18, 0.07 }, on = "hand", face = "bottom", uv = { u, 0.2 }, sink = 0.02, color = "claw", mat = "smooth" })
end
-- toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Shin, { "box", { 0.09, 0.08, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.03, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Compsognathus",
	scale = 0.5,
	palette = { base = "2C5016", stripe = "12260A", belly = "B4C488", eye = "E8D860", black = "121214", white = "FBFBF4",
		claw = "2A2418" },
	body = { w = 1.0, h = 2.2, d = 1.1, lean = 82, hipAt = 0.3 },
	leg = { len = 2.2, thick = 0.38, depth = 0.5, out = 0.1, knee = true, kneeAt = 0.55, shin = 0.72, footLen = 0.8, footH = 0.18 },
	neck = { len = 1.8, w = 0.5, d = 0.55, angle = 38, rise = 0.3 },
	head = { w = 0.85, h = 0.8, len = 0.9, pitch = 5, up = 0.2, fwd = 0.25,
		muzzle = { w = 0.6, h = 0.45, len = 0.6, v = -0.1, sink = 0.2 } },
	arm = { len = 0.7, thick = 0.16, depth = 0.18, at = 0.85, angle = 30, hand = { size = 0.22 } },
	tail = { len = 2.4, w = 0.7, t = 0.7, angle = 82, rise = 0.25, seg2 = { len = 2.8, w = 0.4, t = 0.4, angle = 90 } },
	add = add,
}
