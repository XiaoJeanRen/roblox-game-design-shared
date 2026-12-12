-- Hornbill (v1, 2026-11-27): Biped template. Great hornbill standing upright: black body and wings, white belly
-- and a white band across the long black tail, pale neck, huge smooth yellow bill curving down at the tip, with a
-- big flat-topped casque block riding on top of the bill (the trait that sets it apart from the Toucan), red eye.
local add = { Head = {}, Neck = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- bill: base block, a second block tilted down for the curve, dark tip, casque on top (all smooth)
table.insert(add.Head, { "box", { 0.8, 0.8, 1.5 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.66, 0.62, 1.1 }, { 0, -0.3, -1.0 }, "bill", rel = "bill", rot = { -30, 0, 0 }, mat = "smooth", name = "bill2" })
table.insert(add.Head, { "box", { 0.5, 0.42, 0.34 }, { 0, -0.05, -0.55 }, "tip", rel = "bill2", mat = "smooth" })
table.insert(add.Head, { "box", { 0.9, 1.7, 0.65 }, on = "bill", face = "top", uv = { 0, 0.08 }, sink = 0.1, color = "casque", mat = "smooth", name = "casque" })
table.insert(add.Head, { "box", { 0.7, 0.3, 0.34 }, on = "casque", face = "front", uv = { 0, 0.2 }, sink = 0.08, color = "casque", mat = "smooth" })
table.insert(add.Head, { "box", { 1.3, 0.14, 0.1 }, on = "casque", face = "right", uv = { 0, -0.55 }, sink = 0.05, color = "black", mat = "smooth", mirror = true })
-- eyes: pale patch, red eye, pupil
table.insert(add.Head, { "box", { 0.5, 0.46, 0.1 }, on = "skull", face = "right", uv = { 0.3, 0.25 }, sink = 0.04, color = "pale", name = "patch", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.1 }, on = "patch", face = "right", uv = { 0, 0 }, sink = 0.05, color = "red", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- pale neck front, white belly
table.insert(add.Neck, { "box", { 1.0, 0.6, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "pale" })
table.insert(add.Body, { "box", { 1.5, 1.2, 0.16 }, on = "body", face = "front", uv = { 0, -0.4 }, sink = 0.07, color = "white" })

-- white bar across each wing
table.insert(add.Arm, { "box", { 1.1, 0.35, 0.14 }, on = "arm", face = "right", uv = { 0, 0.2 }, sink = 0.07, color = "white" })

-- white band across the tail (wrap box 0.08 bigger than the tail)
table.insert(add.Tail, { "box", { 1.18, 0.55, 0.43 }, { 0, -0.3, 0 }, "white", rel = "tail" })

-- toes
for _, u in { -0.5, 0.5 } do
	table.insert(add.Leg, { "box", { 0.16, 0.14, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Hornbill",
	scale = 0.75,
	palette = { base = "18181C", white = "F4F2EC", pale = "E8E0C0", bill = "F2C21C", casque = "E8901A", tip = "C8501A",
		red = "C8201E", black = "0C0C0E", legs = "3A3632" },
	body = { w = 2.1, h = 2.8, d = 2.0, lean = 20, hipAt = 0.14 },
	leg = { len = 1.3, thick = 0.38, x = 0.55, footLen = 0.85, footH = 0.22, color = "legs" },
	neck = { len = 0.9, w = 1.2, d = 1.2, angle = 8 },
	head = { w = 1.45, h = 1.35, len = 1.4, up = 0.2, fwd = 0.1 },
	arm = { len = 2.3, thick = 0.3, depth = 1.6, at = 0.85, angle = -12 },
	tail = { len = 2.3, w = 1.1, t = 0.35, angle = 58, rise = 0.3 },
	add = add,
}
