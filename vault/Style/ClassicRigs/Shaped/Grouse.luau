-- Grouse (shaped, 2026-11-28 rollout): Animals/Grouse.luau with the shaping pass. Biped template.
-- Reads as itself by: a small plump round body all over dark and pale mottling; a red comb over each eye and a
-- short crown crest; a black ruff patch on each side of the neck; a short fan tail held up, widening to the tip
-- with a dark band; pale feathered shanks (snow-boot legs).
-- Joints and ends: ground-bird leg (brown feathered thigh, knee back; feathered pale shank, fitted and thinning,
-- angled forward), three short dark claws forward and one back; short stout dark beak; wings narrowing to the tip;
-- tail a single fan piece wider and thicker at the tip.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Arm = {}, Tail = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end
local NECK_W, NECK_K = 1.05, 0.88
local function neckSink(v) return 0.07 + NECK_W * (1 - NECK_K) / 2 * (1 + v) / 2 end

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
-- barred pale breast
table.insert(add.Body, { "box", { 1.9, 1.7, 0.14 }, on = "body", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "pale", name = "breast" })
for i, v in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(add.Body, { "box", { 1.3, 0.14, 0.1 }, on = "breast", face = "front", uv = { (i % 2 == 0) and 0.1 or -0.1, v }, sink = 0.04, color = "base" })
end

-- black ruff patches on the neck sides
table.insert(add.Neck, { "box", { 0.8, 0.5, 0.14 }, on = "neck", face = "right", uv = { -0.1, -0.2 }, sink = neckSink(-0.2), color = "dark", mirror = true })

-- red comb over each eye (a low ridge tapering up), eye on a pale ring, short crown crest, stout beak
table.insert(add.Head, { "box", { 0.55, 0.26, 0.18 }, on = "skull", face = "right", uv = { 0.25, 0.6 }, sink = 0.07, color = "red", mirror = true,
	taper = { 0.7, 0.6, axis = "y" } })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.1 }, sink = 0.05, color = "pale", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.18, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.36, 0.3, 0.38 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "black", mat = "smooth",
	taper = { 0.55, { 0.8, 0.4 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.45, 0.45, 0.3 }, { 0, 0.525 + 0.2, 0.25 }, "base", rel = "skull", rot = { 30, 0, 0 }, taper = { 0.6, 0.3, axis = "y" } })

-- wing bars
for _, v in { -0.45, 0.1 } do
	table.insert(add.Arm, { "box", { 1.2, 0.16, 0.14 }, on = "arm", face = "right", uv = { 0, v }, sink = armSink(v), color = "dark" })
end

-- dark band near the end of the fan tail (tail widens to 1.35 at the tip: band sized for its spot)
table.insert(add.Tail, { "box", { 1.72, 0.28, 0.42 }, { 0, -0.45, 0 }, "dark", rel = "tail" })

-- three short dark claws forward, one back
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.15, 0.13, 0.26 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "toe", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.13, 0.12, 0.18 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "toe", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Grouse",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "4E3018", dark = "1E1006", pale = "E2D2AC", red = "D41E22", black = "0C0C0E", wing = "6A4A2A",
		tail = "4A2E16", legs = "B49C78", toe = "3A3430" },
	body = { w = 2.4, h = 2.4, d = 2.3, lean = 50, hipAt = 0.25 },
	leg = { len = 1.9, thick = 0.58, depth = 0.6, x = 0.62, knee = true, kneeAt = 0.55, shin = 0.6, footLen = 0.85, footH = 0.22,
		color = "base", shinColor = "pale", foot = "legs",
		shape = { lean = 10, shinLean = 7, taper = 0.6, flare = 1.4, shinTaper = 0.85, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.9, w = NECK_W, d = 1.05, angle = 10, rise = 0.15, color = "base", taper = NECK_K },
	head = { w = 1.15, h = 1.05, len = 1.15, fwd = 0.2, up = 0.3, color = "base" },
	arm = { len = 2.0, thick = ARM_T, depth = 1.6, at = 0.72, angle = -55, color = "wing", taper = ARM_K },
	tail = { len = 1.5, w = 1.3, t = 0.28, angle = 140, rise = 0.6, color = "tail", taper = 1.35 },
	add = add,
}
