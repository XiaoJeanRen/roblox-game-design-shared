-- Shoebill (shaped, 2026-11-28 rollout): Animals/Shoebill.luau with the shaping pass. Biped template.
-- Reads as itself by: an enormous wide clog bill on a big head (wider and deeper than any other bill in the batch),
-- its top ridge sloping down to a dark hook hanging from the tip, a darker lower jaw under it; stern pale eyes under
-- a dark brow; a small crest tuft at the back of the head; a fairly upright blue-grey body with darker wings.
-- Joints and ends: long dark legs (thick for a wader), thigh leaning with the joint pointing BACK, joint knob, shank
-- angled forward, long toes; wings narrowing to dark tips; short tail.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {} }

local ARM_T, ARM_K = 0.3, 0.8
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- the clog bill: wide deep piece, narrowing a little to the front, the top sloping down more than the underside
table.insert(add.Head, { "box", { 1.3, 0.8, 1.9 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.1, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.75, { 0.95, 0.65 }, axis = "-z" } })
-- lower jaw: a darker deep slab under the bill
table.insert(add.Head, { "box", { 1.1, 0.4, 1.75 }, { 0, -0.55, 0.1 }, "bill2", rel = "bill", mat = "smooth", name = "lower",
	taper = { 0.75, { 0.7, 1 }, axis = "-z" } })
-- ridge along the bill top (the culmen)
table.insert(add.Head, { "box", { 0.24, 0.12, 1.6 }, { 0, 0.33, 0.12 }, "bill2", rel = "bill", mat = "smooth", rot = { -5, 0, 0 } })
-- dark hook hanging straight down from the bill's front edge (unrotated, tapered)
table.insert(add.Head, { "box", { 0.42, 0.75, 0.3 }, { 0, -0.1, -1.07 }, "dark", rel = "bill", mat = "smooth",
	taper = { 0.6, 0.5, axis = "-y" } })

-- stern pale eyes with a dark brow above
table.insert(add.Head, { "box", { 0.34, 0.34, 0.14 }, on = "skull", face = "right", uv = { 0.45, 0.15 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "right", uv = { 0.25, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.6, 0.16, 0.18 }, on = "skull", face = "right", uv = { 0.45, 0.55 }, sink = 0.07, color = "wing", mirror = true })

-- crest tuft at the back of the crown: two blades leaning back
for _, c in { { 40, 0.6, 0 }, { 60, 0.45, 0.25 } } do
	local a, h = math.rad(c[1]), c[2]
	table.insert(add.Head, { "box", { 0.4, h, 0.2 }, { 0, 0.6 + math.cos(a) * h / 2, 0.45 + c[3] + math.sin(a) * h / 2 }, "wing", rel = "skull",
		rot = { c[1], 0, 0 }, taper = { 0.6, 0.2, axis = "y" } })
end

-- darker flight feathers at the wing ends
table.insert(add.Arm, { "box", { 1.0, 0.8, 0.14 }, on = "arm", face = "right", uv = { 0, -0.65 }, sink = armSink(-0.65), color = "dark" })

-- joint knob, long toes (three forward, one back)
table.insert(add.Shin, { "box", { 0.44, 0.38, 0.3 }, on = "shin", face = "back", uv = { 0, 0.9 }, sink = 0.19, color = "legs" })
for _, c in { { -0.6, 0.5 }, { 0, 0.6 }, { 0.6, 0.5 } } do
	table.insert(add.Shin, { "box", { 0.14, 0.12, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.13, 0.11, 0.32 }, on = "foot", face = "back", uv = { 0, -0.2 }, sink = 0.06, color = "black", mat = "smooth",
	taper = { 0.45, { 1, 0.5 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Shoebill",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "56636E", wing = "3A444E", dark = "26292E", bill = "D2BE92", bill2 = "B49E72", eye = "ECE6C4",
		black = "121214", legs = "2E2E32" },
	body = { w = 2.0, h = 3.0, d = 1.9, lean = 32, hipAt = 0.25, taper = { 0.85, { 1, 0.85 } } },
	leg = { len = 3.7, thick = 0.42, depth = 0.44, x = 0.55, knee = true, kneeAt = 0.5, shin = 0.85, footLen = 1.2, footH = 0.22, color = "legs",
		shape = { lean = 9, shinLean = 7, taper = 0.85, flare = 1.15, shinTaper = 0.85, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 1.3, w = 1.0, d = 1.0, angle = 12, rise = 0.1, taper = 0.85 },
	head = { w = 1.7, h = 1.5, len = 1.5, fwd = 0.25, up = 0.15 },
	arm = { len = 2.4, thick = ARM_T, depth = 1.3, at = 0.75, angle = -18, color = "wing", taper = ARM_K },
	tail = { len = 1.0, w = 1.0, t = 0.3, angle = 30, rise = 0.3, color = "dark", taper = 0.7 },
	add = add,
}
