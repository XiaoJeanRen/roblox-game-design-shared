-- Hoatzin (shaped, 2026-11-28 rollout): Animals/Hoatzin.luau with the shaping pass. Biped template.
-- Reads as itself by: a tall ragged mohawk of pointed rust-orange spikes standing up and back from the crown; a bare
-- bright-blue face with a red eye; a chestnut body with cream streaks on the wings and a buff chest; a long broad
-- tail with a pale tip; short dark legs.
-- Joints and ends: short legs with a small bird bend (knee back, shank forward), wedge feet, three toes; small dark
-- beak narrowing to the tip; wings narrowing to the tip; crest spikes pointed at the tip.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {}, Tail = {} }

local ARM_T, ARM_K = 0.25, 0.75
local function armSink(v) return 0.06 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- small dark smooth beak narrowing to the tip
table.insert(add.Head, { "box", { 0.5, 0.4, 0.5 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.08, color = "beak", mat = "smooth",
	taper = { 0.55, { 1, 0.5 }, axis = "-z" } })
-- bare blue face on both sides, red eye with a dark pupil
table.insert(add.Head, { "box", { 0.75, 0.6, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.05 }, sink = 0.06, color = "face", mat = "smooth", name = "face", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.1 }, on = "face", face = "right", uv = { 0.15, 0.1 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- spiky mohawk: thin pointed blades standing up and back, staggered heights (skull h 1.1, len 1.1; +z = back)
for _, c in { { 5, 0.6, -0.4 }, { 20, 0.85, -0.15 }, { 35, 1.0, 0.1 }, { 50, 0.9, 0.3 }, { 68, 0.7, 0.45 } } do
	local a, h = math.rad(c[1]), c[2]
	table.insert(add.Head, { "box", { 0.22, h, 0.2 }, { 0, 0.5 + math.cos(a) * h / 2, c[3] + math.sin(a) * h / 2 }, "crest", rel = "skull",
		rot = { c[1], 0, 0 }, taper = { 0.35, 0.15, axis = "y" } })
end

-- cream streaks on the chestnut wings
for _, v in { 0.4, -0.05, -0.5 } do
	table.insert(add.Arm, { "box", { 0.12, 0.6, 0.12 }, on = "arm", face = "right", uv = { 0.0, v }, sink = armSink(v), color = "cream" })
end
-- buff chest
table.insert(add.Body, { "box", { 1.0, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.45 }, sink = 0.07, color = "cream" })

-- pale tip band on the broad tail (free end at local y = -1.2; tail widens to 1.6 there)
table.insert(add.Tail, { "box", { 1.62, 0.45, 0.33 }, { 0, -1.02, 0 }, "cream", rel = "tail" })

-- toes
for _, c in { { -0.55, 0.3 }, { 0, 0.36 }, { 0.55, 0.3 } } do
	table.insert(add.Shin, { "box", { 0.12, 0.1, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "dark", mat = "smooth",
		taper = { 0.5, { 1, 0.5 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Hoatzin",
	scale = 0.65,
	bevel = 0.12,
	palette = { base = "6A3418", wing = "4E2410", crest = "D86C18", cream = "E6D2A6", face = "1E86E6", eye = "D01C1C",
		black = "121214", beak = "2A2420", legs = "4A3C34", dark = "1C1612" },
	body = { w = 1.6, h = 2.3, d = 1.6, lean = 58, hipAt = 0.3, taper = { 0.85, { 1, 0.85 } } },
	leg = { len = 1.9, thick = 0.32, depth = 0.34, x = 0.42, knee = true, kneeAt = 0.5, shin = 0.8, color = "legs", foot = "legs", footLen = 0.8, footH = 0.2,
		shape = { lean = 9, shinLean = 7, taper = 0.75, flare = 1.3, shinTaper = 0.8, shinFit = true, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 1.0, w = 0.78, d = 0.8, angle = 20, rise = 0.1, taper = 0.85 },
	head = { w = 1.1, h = 1.1, len = 1.1, fwd = 0.2, up = 0.15 },
	arm = { len = 1.7, thick = ARM_T, depth = 1.2, at = 0.75, angle = -25, color = "wing", taper = ARM_K },
	tail = { len = 2.4, w = 1.4, t = 0.25, angle = 62, rise = 0.35, color = "wing", taper = 1.15 },
	add = add,
}
