-- Roadrunner (v1, 2026-11-27): Biped template. Greater roadrunner: lean brown body held level, a very long straight
-- tail with a pale tip, long blue-grey legs with knees, a shaggy dark crest on the back of the head, brown body
-- streaked dark and cream (loop), cream belly, long straight dark bill, a blue and orange bare patch behind the eye.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {}, Tail = {} }

-- streaks on both body sides (body local: x side, y along the spine toward the head, z up toward the back)
local n = 0
for _, y in { -1.1, -0.65, -0.2, 0.25, 0.7, 1.15 } do
	for _, z in { -0.3, 0.15, 0.55 } do
		n += 1
		local c = (n % 2 == 0) and "cream" or "dark"
		local zz = z + ((n % 3 == 0) and 0.05 or 0)
		table.insert(add.Body, { "box", { 0.14, 0.42, 0.12 }, { 0.82, y, zz }, c, rel = "body", mirror = true })
	end
end
-- streaks on the back
for i, y in { -0.4, 0.2, 0.8 } do
	local x = (i % 2 == 0) and 0.3 or -0.3
	table.insert(add.Body, { "box", { 0.2, 0.36, 0.14 }, { x, y, 0.82 }, "dark", rel = "body" })
end
-- cream belly
table.insert(add.Body, { "box", { 1.2, 2.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "cream" })

-- cream spots on the folded wings
for _, v in { -0.5, 0, 0.5 } do
	table.insert(add.Arm, { "box", { 0.3, 0.22, 0.12 }, on = "arm", face = "right", uv = { 0.3, v }, sink = 0.06, color = "cream" })
end

-- long bill
table.insert(add.Head, { "box", { 0.34, 0.32, 1.3 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.24, 0.2, 0.3 }, on = "bill", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "bill", mat = "smooth" })
-- eye with the blue and orange patch behind it
table.insert(add.Head, { "box", { 0.32, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.15 }, sink = 0.05, color = "cream", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.32, 0.3, 0.12 }, on = "skull", face = "right", uv = { -0.05, 0.1 }, sink = 0.06, color = "blue", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.14 }, on = "skull", face = "right", uv = { -0.45, 0.1 }, sink = 0.07, color = "orange", mat = "smooth", mirror = true })
-- shaggy crest: dark spikes on the rear crown, tipped back
for i, s in { { v = 0.1, a = 20, h = 0.8 }, { v = -0.25, a = 35, h = 1.0 }, { v = -0.6, a = 50, h = 0.9 } } do
	table.insert(add.Head, { "box", { 0.62 - i * 0.08, 0.3, s.h }, on = "skull", face = "top", uv = { 0, s.v }, sink = 0.25, color = "dark", rot = { s.a, 0, 0 } })
end

-- toes and claws
for _, u in { -0.5, 0.5 } do
	table.insert(add.Shin, { "box", { 0.14, 0.14, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

-- pale tail tip: wrap band at the free end
table.insert(add.Tail, { "box", { 0.88, 0.5, 0.38 }, { 0, -1.98, 0 }, "cream", rel = "tail" })

return {
	archetype = "Biped",
	name = "Roadrunner",
	scale = 0.8,
	palette = { base = "6A4E32", dark = "261A10", cream = "E6D6B0", bill = "1E1C1C", black = "0C0C0E", blue = "2E7FD0",
		orange = "E8701E", legs = "56606A" },
	body = { w = 1.6, h = 3.0, d = 1.6, lean = 82, hipAt = 0.2 },
	leg = { len = 3.0, thick = 0.4, depth = 0.45, knee = true, kneeAt = 0.5, shin = 0.7, footLen = 1.0, footH = 0.22, color = "base", shinColor = "legs", foot = "legs" },
	neck = { len = 1.5, w = 0.85, d = 0.85, angle = 30, rise = 0.2 },
	head = { w = 1.05, h = 1.0, len = 1.4, fwd = 0.2, up = 0.1, pitch = 0 },
	arm = { len = 1.8, thick = 0.25, depth = 1.0, at = 0.6, angle = -80 },
	tail = { len = 4.2, w = 0.8, t = 0.3, angle = 96, rise = 0.6, color = "dark" },
	add = add,
}
