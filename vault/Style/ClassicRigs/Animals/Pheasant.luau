-- Pheasant (v1, 2026-11-27): Biped template. Ring-necked cock pheasant: copper-gold leaning body covered in staggered
-- dark scale marks, grey-tan barred wings, a dark green neck and head with a big red face patch, small ear tufts and a
-- white neck ring, short ivory beak, and a very long thin tail in two segments with dark wrap-around bars, trailing back.
local add = { Head = {}, Neck = {}, Body = {}, Leg = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- scale marks: staggered rows on the back, belly, chest and both sides
local function marks(face, us, vs, mirror)
	for row, v in vs do
		local off = (row % 2 == 0) and 0.18 or 0
		for _, u in us do
			local uu = u + off
			if math.abs(uu) <= 0.68 then
				table.insert(add.Body, { "box", { 0.3, 0.3, 0.12 }, on = "body", face = face, uv = { uu, v }, sink = 0.06, color = "scale", mirror = mirror })
			end
		end
	end
end
marks("back", { -0.6, -0.24, 0.12, 0.48 }, { -0.65, -0.35, -0.05, 0.25, 0.55 })
marks("front", { -0.6, -0.24, 0.12, 0.48 }, { -0.55, -0.25, 0.05, 0.35, 0.65 })
marks("right", { -0.55, -0.15, 0.25 }, { -0.65, -0.35, -0.05, 0.25, 0.55 }, true)
-- chest end (faces forward at this lean): two columns beside the neck base
for _, v in { -0.62, -0.22, 0.18, 0.58 } do
	for _, u in { -0.66, 0.66 } do
		table.insert(add.Body, { "box", { 0.3, 0.3, 0.12 }, on = "body", face = "top", uv = { u, v + ((u > 0) and 0.12 or 0) }, sink = 0.06, color = "scale" })
	end
end

-- white neck ring low on the green neck
table.insert(add.Neck, { "box", { 1.08, 0.24, 1.08 }, { 0, -0.25, 0 }, "white", rel = "neck" })

-- red face patch, eye on it, ear tufts, beak
table.insert(add.Head, { "box", { 0.8, 0.8, 0.14 }, on = "skull", face = "right", uv = { 0.35, -0.05 }, sink = 0.07, color = "red", name = "face", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.12 }, on = "face", face = "right", uv = { 0.1, 0.35 }, sink = 0.05, color = "eye", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.15, 0.15, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.4 }, on = "skull", face = "top", uv = { 0.55, -0.55 }, sink = 0.05, color = "base2", mirror = true })
table.insert(add.Head, { "box", { 0.34, 0.28, 0.45 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.22, 0.16, 0.16 }, on = "beak", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "beak", mat = "smooth" })

-- barred wings
for _, v in { -0.55, -0.15, 0.25 } do
	table.insert(add.Arm, { "box", { 1.3, 0.16, 0.14 }, on = "arm", face = "right", uv = { 0, v }, sink = 0.07, color = "scale" })
end

-- tail bars wrapping round both segments
for _, y in { -1.25, -0.6, 0.05, 0.7 } do
	table.insert(add.Tail, { "box", { 0.7, 0.16, 0.4 }, { 0, y, 0 }, "bar", rel = "tail" })
end
for _, y in { -1.25, -0.6, 0.05, 0.7 } do
	table.insert(add.Tail2, { "box", { 0.54, 0.16, 0.34 }, { 0, y, 0 }, "bar", rel = "tail2" })
end

-- toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.15, 0.13, 0.26 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "toe", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Pheasant",
	scale = 0.72,
	palette = { base = "C46E1E", scale = "3E200C", wing = "86765A", base2 = "163A28", white = "F4F2EA", red = "D41E22",
		eye = "F0D040", black = "0C0C0E", beak = "E6DCB4", tail = "A08250", bar = "3A2612", legs = "7A7066", toe = "4E4640" },
	body = { w = 2.2, h = 3.2, d = 2.1, lean = 58, hipAt = 0.2 },
	leg = { len = 2.1, thick = 0.38, x = 0.55, footLen = 1.0, footH = 0.2, color = "legs", foot = "legs" },
	neck = { len = 1.4, w = 1.0, d = 1.0, angle = 12, rise = 0.15, color = "base2" },
	head = { w = 1.2, h = 1.15, len = 1.35, fwd = 0.25, up = 0.2, color = "base2" },
	arm = { len = 2.2, thick = 0.3, depth = 1.4, at = 0.72, angle = -62, color = "wing" },
	tail = { len = 3.4, w = 0.62, t = 0.32, angle = 100, rise = 0.5, color = "tail",
		seg2 = { len = 3.4, w = 0.46, t = 0.26, angle = 95, color = "tail" } },
	add = add,
}
