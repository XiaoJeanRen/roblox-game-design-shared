-- Heron (shaped, 2026-11-28 rollout): Animals/Heron.luau with the shaping pass. Biped template.
-- Reads as itself by: a long neck folded into an S (four-piece neck chain) with shaggy pale plumes hanging off its
-- front; a long straight yellow dagger bill tapering to a point; a black stripe over the eye running back into a long
-- trailing black head plume; blue-grey body and wings with a black shoulder patch, on long olive-yellow legs.
-- Joints and ends: long stick legs, thigh leaning with the joint pointing BACK (the ankle), a knobbly joint, shank
-- angled forward, long thin toes (three forward, one back); folded wings narrowing to dark tips; short tail.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Arm = {} }

local ARM_T, ARM_K = 0.3, 0.8
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- neck chain numbers (must match `neck` below) for the plumes on the second piece
local NECK_D, NECK_K, NECK_N = 0.72, 0.7, 4
local r = NECK_K ^ (1 / NECK_N)
local d2 = NECK_D * r * (1 + r) / 2 -- mean depth of piece 2

-- shaggy chest plumes hanging down the front of the neck, three strips of different length
for _, c in { { -0.17, 1.0 }, { 0, 1.3 }, { 0.17, 0.95 } } do
	table.insert(add.Neck, { "box", { 0.2, c[2], 0.16 }, { c[1], -0.25 - c[2] * 0.2, -d2 / 2 + 0.03 }, "plume", rel = "neck2",
		taper = { 0.5, 0.6, axis = "-y" } })
end
-- dark streak down the neck front
table.insert(add.Neck, { "box", { 0.14, 0.7, 0.1 }, { 0, 0.25, -d2 / 2 + 0.02 }, "black", rel = "neck3" })

-- dagger bill: one long piece narrowing to a sharp point, the top sloping a little more than the underside
table.insert(add.Head, { "box", { 0.38, 0.36, 2.2 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "yellow", mat = "smooth", name = "bill",
	taper = { 0.25, { 0.45, 0.2 }, axis = "-z" } })
-- black stripe over the eye, running back to the plume
table.insert(add.Head, { "box", { 1.0, 0.24, 0.12 }, on = "skull", face = "right", uv = { -0.1, 0.55 }, sink = 0.06, color = "black", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.9, 0.14 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.07, color = "black" })
-- long trailing plume: thin, leaning back and a little down, thinning to the tip
table.insert(add.Head, { "box", { 0.16, 0.14, 1.9 }, { 0, 0.22, 0.55 + 0.8 }, "black", rel = "skull", rot = { 12, 0, 0 },
	taper = { 0.5, 0.5, axis = "z" } })
-- eyes: yellow iris, black pupil
table.insert(add.Head, { "box", { 0.26, 0.26, 0.12 }, on = "skull", face = "right", uv = { 0.5, 0.05 }, sink = 0.04, color = "iris", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- black shoulder patch on the body side, dark flight feathers at the wing end
table.insert(add.Body, { "box", { 0.14, 0.7, 0.6 }, on = "body", face = "right", uv = { 0.1, 0.55 }, sink = 0.07, color = "black", mirror = true })
table.insert(add.Arm, { "box", { 1.1, 0.8, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "dark" })

-- knobbly backward joint (the ankle) at the top of the shank
table.insert(add.Shin, { "box", { 0.36, 0.32, 0.28 }, on = "shin", face = "back", uv = { 0, 0.9 }, sink = 0.18, color = "legs" })
-- long thin toes: three forward, one back
for _, c in { { -0.6, 0.42 }, { 0, 0.5 }, { 0.6, 0.42 } } do
	table.insert(add.Shin, { "box", { 0.12, 0.1, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "dark", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.12, 0.1, 0.3 }, on = "foot", face = "back", uv = { 0, -0.2 }, sink = 0.06, color = "dark", mat = "smooth",
	taper = { 0.45, { 1, 0.5 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Heron",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "4C545C", wing = "3E464E", pale = "E4E2DC", plume = "B8BCC0", black = "121214", yellow = "E8BE24",
		iris = "F4E070", legs = "A88E44", dark = "2E3238" },
	body = { w = 1.7, h = 3.3, d = 1.6, lean = 62, hipAt = 0.3, taper = { 0.85, { 1, 0.8 } } },
	leg = { len = 4.2, thick = 0.34, depth = 0.38, x = 0.5, knee = true, kneeAt = 0.5, shin = 0.85, footLen = 1.1, footH = 0.2, color = "legs",
		shape = { lean = 9, shinLean = 7, taper = 0.85, flare = 1.15, shinTaper = 0.85, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 3.4, w = 0.66, d = NECK_D, angle = 20, rise = 0.35, color = "pale", taper = NECK_K, angles = { 65, 15, -45, 35 } },
	head = { w = 0.85, h = 0.8, len = 1.1, fwd = 0.25, up = 0.05, color = "pale" },
	arm = { len = 2.6, thick = ARM_T, depth = 1.4, at = 0.75, angle = -66, color = "wing", taper = ARM_K },
	tail = { len = 1.0, w = 1.0, t = 0.3, angle = 120, rise = 0.4, color = "dark", taper = 0.7 },
	add = add,
}
