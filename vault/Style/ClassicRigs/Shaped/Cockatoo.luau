-- Cockatoo (shaped, 2026-11-28 rollout): Animals/Cockatoo.luau with the shaping pass. Biped template.
-- Reads as itself by: all-white upright body; a tall raised crest of yellow feathers fanned from forward-up to
-- swept back, each tapering to a point; a deep dark-grey hooked parrot beak curving down; pale-blue eye ring;
-- yellow wash under the wing tips and tail.
-- Joints and ends: short parrot leg (fitted shin, small knee bend), zygodactyl feet with two dark claws forward and
-- two back; folded wings narrowing to the tip; tail narrowing to a blunt end; beak base, bent outer half, hook.
local add = { Head = {}, Arm = {}, Tail = {}, Shin = {} }

local ARM_T, ARM_K = 0.32, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- crest: blades standing on the crown, each tilted further back (rot x + = top goes back), tapering to a point
local blades = { { z = -0.45, a = -12, h = 1.35, w = 0.22 }, { z = -0.2, a = 10, h = 1.8, w = 0.26 }, { z = 0.05, a = 30, h = 2.0, w = 0.26 },
	{ z = 0.3, a = 50, h = 1.85, w = 0.24 }, { z = 0.55, a = 70, h = 1.5, w = 0.2 } }
for i, b in blades do
	local r = math.rad(b.a)
	local y0 = 0.72
	table.insert(add.Head, { "box", { b.w, b.h, 0.5 }, { 0, y0 + math.cos(r) * b.h / 2, b.z + math.sin(r) * b.h / 2 }, (i % 2 == 0) and "pale" or "yellow",
		rel = "skull", rot = { b.a, 0, 0 }, taper = { 0.6, 0.2, axis = "y" } })
end

-- beak: deep dark base, outer half bent down, hook pointing down at its tip; black lower beak under it
table.insert(add.Head, { "box", { 1.0, 1.0, 0.58 }, on = "skull", face = "front", uv = { 0, -0.14 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.85, { 1, 0.85 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.82, 0.78, 0.56 }, on = "beak", face = "front", uv = { 0, 0.1 }, sink = 0.18, rot = { -35, 0, 0 }, color = "beak", mat = "smooth", name = "beak2",
	taper = { 0.75, 0.7, axis = "-z" } })
table.insert(add.Head, { "box", { 0.46, 0.38, 0.46 }, on = "beak2", face = "bottom", uv = { 0, 0.45 }, sink = 0.12, color = "tip", mat = "smooth",
	taper = { 0.4, 0.4, axis = "-y" } })
table.insert(add.Head, { "box", { 0.7, 0.4, 0.4 }, on = "skull", face = "front", uv = { 0, -0.74 }, sink = 0.1, color = "tip", mat = "smooth",
	taper = { 0.75, { 1, 0.6 }, axis = "-z" } })
-- eyes: pale blue ring, black eye, glint
table.insert(add.Head, { "box", { 0.48, 0.48, 0.1 }, on = "skull", face = "right", uv = { 0.3, 0.15 }, sink = 0.05, color = "ring", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
-- faint yellow ear patch behind the eye
table.insert(add.Head, { "box", { 0.5, 0.4, 0.12 }, on = "skull", face = "right", uv = { -0.3, -0.15 }, sink = 0.06, color = "pale", mirror = true })

-- pale yellow under the wing tips and the tail
table.insert(add.Arm, { "box", { 1.1, 0.5, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "pale" })
table.insert(add.Tail, { "box", { 0.8, 0.9, 0.14 }, on = "tail", face = "front", uv = { 0, -0.2 }, sink = 0.08, color = "pale" })

-- zygodactyl feet: two dark claws forward, two back, held off the ground
for _, u in { -0.55, 0.55 } do
	table.insert(add.Shin, { "box", { 0.15, 0.14, 0.3 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "tip", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.15, 0.14, 0.28 }, on = "foot", face = "back", uv = { u, 0.1 }, sink = 0.06, color = "tip", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "z" } })
end

return {
	archetype = "Biped",
	name = "Cockatoo",
	scale = 0.65,
	bevel = 0.12,
	palette = { base = "F6F5F0", yellow = "F5CC1A", pale = "F2E48A", beak = "3A3A40", tip = "1E1E22", ring = "CFE0EE",
		black = "0C0C0E", white = "FFFFFF", legs = "4A4440" },
	body = { w = 2.2, h = 3.0, d = 2.0, lean = 12, hipAt = 0.12, taper = { 0.88, { 1, 0.85 } } },
	leg = { len = 1.6, thick = 0.46, depth = 0.5, x = 0.6, knee = true, kneeAt = 0.5, footLen = 0.9, footH = 0.26, color = "legs",
		shape = { lean = 8, shinLean = 6, taper = 0.75, flare = 1.3, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.7, w = 1.7, d = 1.6, angle = 0, taper = 0.92 },
	head = { w = 1.9, h = 1.8, len = 1.8, fwd = 0.08, up = 0.25 },
	arm = { len = 2.6, thick = ARM_T, depth = 1.5, at = 0.85, angle = -12, taper = ARM_K },
	tail = { len = 1.7, w = 1.1, t = 0.35, angle = 35, rise = 0.4, taper = 0.85 },
	add = add,
}
