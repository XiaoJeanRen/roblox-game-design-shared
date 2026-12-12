-- Pheasant (shaped, 2026-11-28 rollout): Animals/Pheasant.luau with the shaping pass. Biped template.
-- Reads as itself by: a very long thin tail trailing back in two pieces, narrowing to a point, with dark bars
-- (longer than the body); a glossy dark green head and neck with a big red face wattle, small ear tufts and a white
-- neck ring; a copper-gold body covered in dark scale marks; slim grey legs with a spur.
-- Joints and ends: walking-bird leg (copper feathered thigh, knee back; slim grey shank forward with a spur on its
-- back), three pointed claws forward, one back; short ivory beak bending down at the tip; ear tufts pointing back;
-- wings narrowing to the tip; neck thinner toward the head.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- scale marks: staggered rows on the back, belly and both sides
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

-- white neck ring low on the tapered green neck (ring = section there + 0.06)
table.insert(add.Neck, { "box", { 1.0, 0.24, 1.0 }, { 0, -0.05, 0 }, "white", rel = "neck" })

-- big red face wattle round the eye, eye on it, ear tufts pointing back, beak bending down at the tip
table.insert(add.Head, { "box", { 0.85, 0.85, 0.14 }, on = "skull", face = "right", uv = { 0.3, -0.05 }, sink = 0.07, color = "red", name = "face", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.12 }, on = "face", face = "right", uv = { 0.1, 0.3 }, sink = 0.05, color = "eye", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.15, 0.15, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
for _, x in { -0.4, 0.4 } do
	table.insert(add.Head, { "box", { 0.22, 0.5, 0.2 }, { x, 0.575 + 0.2, 0.35 }, "base2", rel = "skull", rot = { 45, 0, 0 }, taper = { 0.5, 0.35, axis = "y" } })
end
table.insert(add.Head, { "box", { 0.36, 0.3, 0.5 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.6, { 1, 0.55 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.18, 0.16, 0.12 }, on = "beak", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "beak", mat = "smooth",
	taper = { 0.7, 0.6, axis = "-y" } })

-- barred wings
for _, v in { -0.55, -0.15, 0.25 } do
	table.insert(add.Arm, { "box", { 1.25, 0.16, 0.14 }, on = "arm", face = "right", uv = { 0, v }, sink = armSink(v), color = "scale" })
end

-- tail bars wrapping round both tapered pieces (bar = section at that spot + 0.06; local +y is the base)
local function bars(list, host, len, w, t, k, ys)
	for _, y in ys do
		local s = k + (1 - k) * (y / len + 0.5)
		table.insert(list, { "box", { w * s + 0.06, 0.16, t * s + 0.06 }, { 0, y, 0 }, "bar", rel = host })
	end
end
bars(add.Tail, "tail", 3.4, 0.62, 0.32, 0.75, { -1.25, -0.6, 0.05, 0.7 })
bars(add.Tail2, "tail2", 3.4, 0.46, 0.24, 0.45, { -0.9, -0.25, 0.4, 1.05 })

-- spur on the back of the shank, three pointed claws forward, one back
table.insert(add.Shin, { "box", { 0.1, 0.1, 0.2 }, on = "shin", face = "back", uv = { 0, -0.35 }, sink = 0.07, color = "toe", mat = "smooth",
	taper = { 0.4, 0.4, axis = "z" } })
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.14, 0.12, 0.28 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "toe", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.13, 0.12, 0.18 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "toe", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Pheasant",
	scale = 0.72,
	bevel = 0.12,
	palette = { base = "C46E1E", scale = "3E200C", wing = "86765A", base2 = "163A28", white = "F4F2EA", red = "D41E22",
		eye = "F0D040", black = "0C0C0E", beak = "E6DCB4", tail = "A08250", bar = "3A2612", legs = "7A7066", toe = "4E4640" },
	body = { w = 2.2, h = 3.2, d = 2.1, lean = 58, hipAt = 0.2 },
	leg = { len = 2.1, thick = 0.44, depth = 0.46, x = 0.55, knee = true, kneeAt = 0.55, shin = 0.55, footLen = 1.0, footH = 0.2,
		color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 12, shinLean = 8, taper = 0.6, flare = 1.6, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 1.6, w = 1.0, d = 1.0, angle = 14, rise = 0.15, color = "base2", taper = 0.85 },
	head = { w = 1.15, h = 1.15, len = 1.35, fwd = 0.25, up = 0.2, color = "base2" },
	arm = { len = 2.2, thick = ARM_T, depth = 1.4, at = 0.72, angle = -62, color = "wing", taper = ARM_K },
	tail = { len = 3.4, w = 0.62, t = 0.32, angle = 100, rise = 0.5, color = "tail", taper = 0.75,
		seg2 = { len = 3.4, w = 0.46, t = 0.24, angle = 95, color = "tail", taper = 0.45 } },
	add = add,
}
