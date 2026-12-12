-- SecretaryBird (shaped, 2026-11-28 rollout): Animals/SecretaryBird.luau with the shaping pass. Biped template.
-- Reads as itself by: extremely long legs (the longest in the batch) with thick black feathered "shorts" over thin
-- pale shanks; a spray of long black quill feathers with paddle tips fanning back from the head; a bare orange face
-- and a hooked grey beak; long central tail feathers with black tips trailing down behind.
-- Joints and ends: thigh wide at the top (the shorts), knee back, thin shank angled forward (a step at the knee is
-- right here: bare shank under feathers), short wedge feet with three toes; wings narrowing to black flight
-- feathers; quills thin at the base, flat paddles at the tips.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

local ARM_T, ARM_K = 0.3, 0.75
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- orange bare face, eye on it
table.insert(add.Head, { "box", { 0.75, 0.6, 0.14 }, on = "skull", face = "right", uv = { 0.4, 0.05 }, sink = 0.07, color = "orange", mat = "smooth", name = "face", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.1 }, on = "face", face = "right", uv = { 0.1, 0.25 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.08 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
-- hooked beak: flat-bottomed upper beak sloping down to the tip, a hook hanging straight down from its front edge
table.insert(add.Head, { "box", { 0.46, 0.42, 0.7 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.7, { 1, 0.6 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.3, 0.36, 0.22 }, on = "beak", face = "front", uv = { 0, -0.7 }, sink = 0.12, color = "beak2", mat = "smooth",
	taper = { 0.5, 0.45, axis = "-y" } })
-- quill spray: thin black blades from the back of the crown, leaning back and fanning out, paddle tips
-- (skull: h 1.0, len 1.3; local +z = back)
for _, q in { { -0.32, 55, 1.7 }, { 0.32, 55, 1.7 }, { -0.12, 70, 2.0 }, { 0.12, 70, 2.0 }, { -0.36, 85, 1.8 }, { 0.36, 85, 1.8 }, { 0, 100, 1.6 }, { 0, 45, 1.4 } } do
	local a, h = math.rad(q[2]), q[3]
	table.insert(add.Head, { "box", { 0.1, h, 0.1 }, { q[1], 0.2 + math.cos(a) * h / 2, 0.45 + math.sin(a) * h / 2 }, "black", rel = "skull",
		rot = { q[2], 0, q[1] * 30 }, taper = { 2.2, 0.8, axis = "y" } })
end

-- black flight feathers at the wing ends
table.insert(add.Arm, { "box", { 1.2, 0.9, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "black" })

-- black tips on the long central tail feathers (tail2 narrows to 0.8 at the tip)
table.insert(add.Tail2, { "box", { 0.44, 0.5, 0.26 }, { 0, -1.12, 0 }, "black", rel = "tail2" })

-- joint knob and toes on the pale feet
table.insert(add.Shin, { "box", { 0.3, 0.3, 0.24 }, on = "shin", face = "back", uv = { 0, 0.9 }, sink = 0.15, color = "legs" })
for _, c in { { -0.6, 0.32 }, { 0, 0.4 }, { 0.6, 0.32 } } do
	table.insert(add.Shin, { "box", { 0.13, 0.12, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "toe", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "SecretaryBird",
	scale = 0.72,
	bevel = 0.12,
	palette = { base = "6E6862", wing = "54504C", black = "141416", orange = "F08424", eye = "3A1E10", white = "F4F2EC",
		beak = "4A505E", beak2 = "2E323A", legs = "C8B6A4", toe = "5A4E44" },
	body = { w = 2.0, h = 3.0, d = 1.9, lean = 55, hipAt = 0.3, taper = { 0.85, { 1, 0.85 } } },
	leg = { len = 5.0, thick = 0.56, depth = 0.6, x = 0.62, knee = true, kneeAt = 0.5, shin = 0.5, color = "black", shinColor = "legs",
		foot = "legs", footLen = 1.1, footH = 0.22,
		shape = { lean = 8, shinLean = 6, taper = 0.55, flare = 1.6, shinTaper = 0.85, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 1.6, w = 0.8, d = 0.85, angle = 8, rise = 0.2, taper = 0.85 },
	head = { w = 1.1, h = 1.0, len = 1.3, fwd = 0.25, up = 0.1 },
	arm = { len = 2.6, thick = ARM_T, depth = 1.5, at = 0.72, angle = -55, color = "wing", taper = ARM_K },
	tail = { len = 1.6, w = 1.2, t = 0.3, angle = 60, rise = 0.3, color = "wing", taper = 0.6,
		seg2 = { len = 2.6, w = 0.5, t = 0.22, angle = 52, color = "wing", taper = 0.8 } },
	add = add,
}
