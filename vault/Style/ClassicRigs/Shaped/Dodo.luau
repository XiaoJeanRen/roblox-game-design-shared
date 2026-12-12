-- Dodo (shaped, 2026-11-28 rollout): Animals/Dodo.luau with the shaping pass. Biped template.
-- Reads as itself by: a huge pale beak, flat underneath and sloping down to a dark hooked tip that hangs straight
-- down from its front edge; a big head with a bare pale face; a fat round grey body with a paler belly, tiny stub
-- wings and a raised tuft of curling cream tail plumes; thick yellow legs.
-- Joints and ends: stout leg (grey feathered thigh, knee back; thick fitted yellow shank thinning to the ankle),
-- three thick yellow toes forward ending in dark claws, one back; short thick neck; wing a small tapered stub.
local add = { Head = {}, Body = {}, Shin = {}, Tail = {}, Arm = {} }

local ARM_T, ARM_K = 0.32, 0.65
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- huge beak: flat bottom, top sloping down to the front; dark tip; hook hanging straight down from the tip's front
table.insert(add.Head, { "box", { 1.0, 0.95, 1.7 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.08, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.75, { 1, 0.7 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.7, 0.55, 0.5 }, on = "beak", face = "front", uv = { 0, -0.15 }, sink = 0.06, color = "tip", mat = "smooth", name = "tip",
	taper = { 0.85, { 1, 0.8 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.5, 0.3, 0.5 }, on = "tip", face = "bottom", uv = { 0, 0.55 }, sink = 0.06, color = "tip", mat = "smooth",
	taper = { 0.6, 0.5, axis = "-y" } })
-- nostril line along the beak top
table.insert(add.Head, { "box", { 0.12, 0.08, 0.5 }, on = "beak", face = "right", uv = { -0.2, 0.15 }, sink = 0.04, color = "tip", mat = "smooth", mirror = true })
-- bare pale face round the eyes, eyes
table.insert(add.Head, { "box", { 0.85, 0.75, 0.14 }, on = "skull", face = "right", uv = { 0.4, 0.0 }, sink = 0.07, color = "face", mat = "smooth", name = "face", mirror = true })
table.insert(add.Head, { "box", { 0.28, 0.28, 0.1 }, on = "face", face = "right", uv = { 0.1, 0.2 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.08 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })

-- paler grey belly
table.insert(add.Body, { "box", { 2.6, 2.6, 0.14 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "belly" })

-- tiny stub wing with a pale tip
table.insert(add.Arm, { "box", { 0.7, 0.36, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "tuft" })

-- curling tail plumes: three two-piece curls from the tail tip, bending further at the second piece
for i, x in { -0.45, -0.22, 0, 0.22, 0.45 } do
	local nm = "curl" .. i
	-- rot about local x: negative turns the tip up and toward the head (seen in a side capture)
	local l1, l2 = (i % 2 == 0) and 0.85 or 0.65, 0.55
	local a1, a2 = math.rad(-35 - i * 3), math.rad(-60)
	table.insert(add.Tail, { "box", { 0.3, l1, 0.38 }, { x, -0.4 - math.cos(a1) * l1 / 2, -math.sin(a1) * l1 / 2 }, "tuft", rel = "tail",
		rot = { math.deg(a1), 0, 0 }, name = nm, taper = { 0.85, 0.85, axis = "-y" } })
	table.insert(add.Tail, { "box", { 0.26, l2, 0.32 }, { 0, -l1 / 2 + 0.04 - math.cos(a2) * l2 / 2, -math.sin(a2) * l2 / 2 }, "tuft", rel = nm,
		rot = { math.deg(a2), 0, 0 }, taper = { 0.6, 0.6, axis = "-y" } })
end

-- three thick toes forward with dark claws, one back
for _, u in { -0.62, 0, 0.62 } do
	local nm = "toe" .. tostring(u)
	table.insert(add.Shin, { "box", { 0.24, 0.2, 0.42 }, on = "foot", face = "front", uv = { u, 0 }, sink = 0.06, color = "legs", name = nm,
		taper = { 0.8, { 1, 0.7 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.16, 0.13, 0.18 }, on = nm, face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.18, 0.15, 0.24 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "claw", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Dodo",
	scale = 0.7,
	bevel = 0.14,
	palette = { base = "4A4E56", belly = "7A7E86", wing = "666A70", face = "D8D2C2", beak = "D8CC96", tip = "3E3428", black = "0E0E10", white = "FFFFFF",
		tuft = "EEE6CE", legs = "E6B424", claw = "3A3024" },
	body = { w = 3.1, h = 3.5, d = 2.9, lean = 50, hipAt = 0.2, taper = { 0.88, { 1, 0.85 } } },
	leg = { len = 2.4, thick = 0.8, depth = 0.85, x = 0.85, knee = true, kneeAt = 0.5, shin = 0.6, footLen = 1.2, footH = 0.3,
		color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 10, shinLean = 6, taper = 0.6, flare = 1.4, shinTaper = 0.75, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 1.4, w = 1.6, d = 1.6, angle = 20, rise = 0.3, taper = 0.9 },
	head = { w = 1.75, h = 1.6, len = 1.8, fwd = 0.2, up = 0.2 },
	arm = { len = 1.2, thick = ARM_T, depth = 1.0, at = 0.72, angle = -30, color = "wing", taper = ARM_K },
	tail = { len = 1.0, w = 1.2, t = 0.5, angle = 135, rise = 0.6, color = "tuft", taper = 0.8 },
	add = add,
}
