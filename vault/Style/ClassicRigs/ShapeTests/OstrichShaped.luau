-- OstrichShaped (shape test, 2026-11-27): the library Ostrich with the shaping options (S-curved tapered neck in
-- four pieces, tapered thighs, bent bird legs). Original: Animals/Ostrich.luau. Biped template. Tall male ostrich: big black body plumage, white wing plumes and tail
-- fluff, long bare pink-grey legs with knees, long thin bare neck, small head with a flat smooth beak and big eyes.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {}, Tail = {} }

-- flat beak (smooth, no muzzle) + mouth line
table.insert(add.Head, { "box", { 0.62, 0.34, 0.7 }, on = "skull", face = "front", uv = { 0, -0.4 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.6 }, on = "skull", face = "right", uv = { 0.75, -0.55 }, sink = 0.05, color = "black", mat = "smooth", mirror = true })
-- big eyes with lashes line
table.insert(add.Head, { "box", { 0.4, 0.4, 0.08 }, on = "skull", face = "right", uv = { 0.2, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.13, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.09, 0.09 }, on = "skull", face = "right", uv = { 0.2, 0.72 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })

-- white plume tips on the folded wings
table.insert(add.Arm, { "box", { 2.5, 1.2, 0.14 }, on = "arm", face = "right", uv = { 0, -0.5 }, sink = 0.07, color = "white" })

-- big two-toed feet: claws
table.insert(add.Shin, { "box", { 0.2, 0.18, 0.2 }, on = "foot", face = "front", uv = { -0.4, -0.2 }, sink = 0.04, color = "claw", mat = "smooth" })
table.insert(add.Shin, { "box", { 0.16, 0.14, 0.14 }, on = "foot", face = "front", uv = { 0.55, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })

-- white tail fluff
table.insert(add.Tail, { "box", { 1.6, 0.8, 0.5 }, on = "tail", face = "back", uv = { 0, 0.5 }, sink = 0.25, color = "white" })

return {
	archetype = "Biped",
	name = "OstrichShaped",
	scale = 1,
	palette = { base = "1E1C1E", white = "F4F1EA", skin = "C48A82", head = "8E7C74", beak = "D9B07C", black = "14161C", claw = "3A302A" },
	body = { w = 3.0, h = 3.8, d = 3.4, lean = 76, hipAt = 0.42 },
	leg = { len = 5.0, thick = 0.8, depth = 0.9, knee = true, kneeAt = 0.52, shin = 0.55, footLen = 1.5, footH = 0.32, color = "skin",
		shape = { lean = 16, shinLean = 12, taper = 0.5, flare = 1.9, shinTaper = 0.8 } },
	neck = { len = 4.4, w = 0.8, d = 0.8, angle = 6, rise = 0.25, color = "skin", taper = 0.72, angles = { 30, 10, -8, 4 } },
	head = { w = 1.1, h = 0.95, len = 1.4, fwd = 0.25, up = 0.05, color = "head" },
	arm = { len = 2.6, thick = 0.4, depth = 2.4, at = 0.58, angle = -74, color = "base" },
	tail = { len = 1.4, w = 1.8, t = 0.6, angle = 120, rise = 0.5, color = "white" },
	add = add,
}
