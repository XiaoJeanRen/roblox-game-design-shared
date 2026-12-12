-- Roadrunner (shaped, 2026-11-28 rollout): Animals/Roadrunner.luau with the shaping pass. Biped template.
-- Reads as itself by: a lean level streaky brown body with a very long narrow tail held UP behind it (pale tip); a
-- shaggy dark crest of blades raised on the crown; a long straight dark bill; a blue and orange bare patch behind
-- the eye; long blue-grey running legs with X-shaped feet (two toes forward, two back).
-- Joints and ends: knee back, long fitted shank angled forward and thinning, wedge feet; folded wings narrowing to
-- the tip with cream spots; bill narrowing to a point.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {}, Tail = {} }

-- body w 1.6, h 3.0 (spine), d 1.6; head end tapered x 0.88, back 0.9 (belly flat)
local HW, HD, BH, KX, KB = 0.8, 0.8, 3.0, 0.88, 0.9
local function hw(y) return HW * (1 - (1 - KX) * (y / BH + 0.5)) end
local function bz(y) return HD * (1 - (1 - KB) * (y / BH + 0.5)) end

-- streaks on both body sides (body local: x side, y along the spine toward the head, z up toward the back)
local n = 0
for _, y in { -1.1, -0.65, -0.2, 0.25, 0.7, 1.1 } do
	for _, z in { -0.3, 0.12, 0.5 } do
		n += 1
		local c = (n % 2 == 0) and "cream" or "dark"
		local zz = math.min(z + ((n % 3 == 0) and 0.05 or 0), bz(y) - 0.25)
		table.insert(add.Body, { "box", { 0.14, 0.42, 0.12 }, { hw(y) + 0.02 - (c == "cream" and 0.01 or 0), y, zz }, c, rel = "body", mirror = true })
	end
end
-- streaks on the back
for i, y in { -0.4, 0.2, 0.8 } do
	local x = (i % 2 == 0) and 0.3 or -0.3
	table.insert(add.Body, { "box", { 0.2, 0.36, 0.14 }, { x, y, bz(y) + 0.02 }, "dark", rel = "body" })
end
-- cream belly (flat side)
table.insert(add.Body, { "box", { 1.1, 2.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "cream" })

-- cream spots on the folded wings (wing narrows to the tip: sink grows toward v = -1)
local ARM_T, ARM_K = 0.25, 0.75
local function armSink(v) return 0.06 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end
for _, v in { -0.5, 0, 0.5 } do
	table.insert(add.Arm, { "box", { 0.3, 0.22, 0.12 }, on = "arm", face = "right", uv = { 0.3, v }, sink = armSink(v), color = "cream" })
end

-- long straight bill narrowing to a point
table.insert(add.Head, { "box", { 0.36, 0.32, 1.5 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.45, { 1, 0.45 }, axis = "-z" } })
-- eye ring, then the blue and orange bare patch behind it
table.insert(add.Head, { "box", { 0.32, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.15 }, sink = 0.05, color = "cream", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.32, 0.3, 0.12 }, on = "skull", face = "right", uv = { -0.05, 0.1 }, sink = 0.06, color = "blue", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.13 }, on = "skull", face = "right", uv = { -0.45, 0.1 }, sink = 0.06, color = "orange", mat = "smooth", mirror = true })
-- shaggy crest: blades on the crown leaning back (skull: h 1.0, len 1.4; +z = back)
for _, c in { { 25, 0.7, -0.15, 0.5 }, { 42, 0.95, 0.15, 0.46 }, { 60, 0.85, 0.45, 0.42 } } do
	local a, h = math.rad(c[1]), c[2]
	table.insert(add.Head, { "box", { c[4], h, 0.22 }, { 0, 0.42 + math.cos(a) * h / 2, c[3] + math.sin(a) * h / 2 }, "dark", rel = "skull",
		rot = { c[1], 0, 0 }, taper = { 0.6, 0.2, axis = "y" } })
end

-- X-shaped feet: two toes forward, two back
for _, u in { -0.45, 0.45 } do
	table.insert(add.Shin, { "box", { 0.13, 0.12, 0.36 }, on = "foot", face = "front", uv = { u, 0 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.5, { 1, 0.5 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.12, 0.11, 0.3 }, on = "foot", face = "back", uv = { u, -0.2 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.5, { 1, 0.5 }, axis = "z" } })
end

-- pale tail tip: wrap band at the free end (tail len 4.2, widens to 1.12 at the tip)
table.insert(add.Tail, { "box", { 0.98, 0.5, 0.4 }, { 0, -1.95, 0 }, "cream", rel = "tail" })

return {
	archetype = "Biped",
	name = "Roadrunner",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "6A4E32", dark = "261A10", cream = "E6D6B0", bill = "1E1C1C", black = "0C0C0E", blue = "2E7FD0",
		orange = "E8701E", legs = "56606A" },
	body = { w = 1.6, h = BH, d = 1.6, lean = 80, hipAt = 0.22, taper = { KX, { 1, KB } } },
	leg = { len = 3.0, thick = 0.42, depth = 0.45, knee = true, kneeAt = 0.5, shin = 0.7, footLen = 1.0, footH = 0.24, color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 10, shinLean = 8, taper = 0.7, flare = 1.35, shinTaper = 0.75, shinFit = true, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 1.5, w = 0.8, d = 0.82, angle = 30, rise = 0.2, taper = 0.85 },
	head = { w = 1.05, h = 1.0, len = 1.4, fwd = 0.2, up = 0.1, pitch = 0 },
	arm = { len = 1.8, thick = ARM_T, depth = 1.0, at = 0.6, angle = -80, taper = ARM_K },
	tail = { len = 4.2, w = 0.8, t = 0.3, angle = 120, rise = 0.6, color = "dark", taper = 1.15 },
	add = add,
}
