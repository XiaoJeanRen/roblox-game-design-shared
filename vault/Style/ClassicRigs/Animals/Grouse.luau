-- Grouse (v1, 2026-11-27): Biped template. Plump brown game bird: round mottled body, short fan tail held up,
-- thick feathered legs, a red comb above each eye, short dark beak.
local add = { Head = {}, Neck = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- mottling: staggered dark and pale flecks on back and sides
local function marks(face, us, vs, mirror)
	for row, v in vs do
		local off = (row % 2 == 0) and 0.2 or 0
		for i, u in us do
			local uu = u + off
			if math.abs(uu) <= 0.68 then
				table.insert(add.Body, { "box", { 0.32, 0.26, 0.12 }, on = "body", face = face, uv = { uu, v }, sink = 0.06,
					color = ((i + row) % 2 == 0) and "dark" or "pale", mirror = mirror })
			end
		end
	end
end
marks("back", { -0.6, -0.2, 0.2, 0.6 }, { -0.6, -0.2, 0.2, 0.6 })
marks("right", { -0.55, -0.1, 0.35 }, { -0.55, -0.15, 0.25 }, true)

-- red comb above each eye, eye on a pale ring
table.insert(add.Head, { "box", { 0.5, 0.2, 0.16 }, on = "skull", face = "right", uv = { 0.2, 0.55 }, sink = 0.06, color = "red", mirror = true })
table.insert(add.Head, { "box", { 0.28, 0.28, 0.12 }, on = "skull", face = "right", uv = { 0.25, 0.05 }, sink = 0.05, color = "pale", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.17, 0.17, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- beak
table.insert(add.Head, { "box", { 0.3, 0.24, 0.3 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "black", mat = "smooth" })

-- wing bars
for _, v in { -0.45, 0.1 } do
	table.insert(add.Arm, { "box", { 1.2, 0.16, 0.14 }, on = "arm", face = "right", uv = { 0, v }, sink = 0.07, color = "dark" })
end

-- dark band across the fan tail end
table.insert(add.Tail, { "box", { 1.88, 0.3, 0.38 }, { 0, 0.35, 0 }, "dark", rel = "tail" })

-- feathered legs: shaggy pale cuffs round the legs, pale toes
table.insert(add.Leg, { "box", { 0.62, 0.6, 0.62 }, { 0, 0.1, 0 }, "pale", rel = "leg" })
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Leg, { "box", { 0.16, 0.13, 0.24 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "toe", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Grouse",
	scale = 0.7,
	palette = { base = "4E3018", dark = "1E1006", pale = "E2D2AC", red = "D41E22", black = "0C0C0E", wing = "6A4A2A",
		tail = "4A2E16", legs = "B49C78", toe = "3A3430" },
	body = { w = 2.4, h = 2.4, d = 2.3, lean = 50, hipAt = 0.25 },
	leg = { len = 2.0, thick = 0.5, x = 0.65, footLen = 0.8, footH = 0.2, color = "legs", foot = "legs" },
	neck = { len = 1.0, w = 1.1, d = 1.1, angle = 10, rise = 0.15, color = "base" },
	head = { w = 1.3, h = 1.2, len = 1.25, fwd = 0.2, up = 0.3, color = "base" },
	arm = { len = 2.0, thick = 0.3, depth = 1.6, at = 0.72, angle = -55, color = "wing" },
	tail = { len = 1.5, w = 1.8, t = 0.3, angle = 140, rise = 0.6, color = "tail" },
	add = add,
}
