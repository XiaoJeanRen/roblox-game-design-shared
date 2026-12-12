-- Sparrow (shaped, 2026-11-28 rollout): Animals/Sparrow.luau with the shaping pass. Biped template.
-- Reads as itself by: the smallest of its row, round and plain brown with dark streaks on the back and wings;
-- grey cap with chestnut bands behind the eyes; black bib under a short deep cone beak; a white wing bar; a
-- short square tail.
-- Joints and ends: perching-bird leg (brown thigh, knee back; short pinkish shank forward), three pointed claws
-- forward, one back; wings narrowing to the tip.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- grey cap, chestnut side bands, pale cheeks
table.insert(add.Head, { "box", { 1.7, 1.4, 0.16 }, on = "skull", face = "top", uv = { 0, 0.05 }, sink = 0.08, color = "grey" })
table.insert(add.Head, { "box", { 1.4, 0.36, 0.14 }, on = "skull", face = "right", uv = { -0.15, 0.45 }, sink = 0.06, color = "chestnut", mirror = true })
table.insert(add.Head, { "box", { 1.0, 0.6, 0.12 }, on = "skull", face = "right", uv = { 0.2, -0.45 }, sink = 0.05, color = "pale", mirror = true })
-- eyes
table.insert(add.Head, { "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "right", uv = { 0.55, 0.12 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
-- black bib on the face front, short deep cone beak above it
table.insert(add.Head, { "box", { 1.1, 0.8, 0.16 }, on = "skull", face = "front", uv = { 0, -0.5 }, sink = 0.07, color = "black", name = "bib" })
table.insert(add.Head, { "box", { 0.54, 0.48, 0.5 }, on = "skull", face = "front", uv = { 0, 0.12 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.45, { 0.6, 0.4 }, axis = "-z" } })

-- pale grey belly
table.insert(add.Body, { "box", { 1.7, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "pale" })
-- dark streaks down the back (staggered)
for i, u in { -0.5, 0, 0.5 } do
	for _, v in { 0.45, -0.2 } do
		table.insert(add.Body, { "box", { 0.22, 0.7, 0.14 }, on = "body", face = "back", uv = { u, v + ((i == 2) and -0.15 or 0) }, sink = 0.07, color = "dark" })
	end
end
-- wings: dark streaks and a white bar
for _, u in { -0.4, 0.3 } do
	table.insert(add.Arm, { "box", { 0.22, 0.9, 0.14 }, on = "arm", face = "right", uv = { u, -0.3 }, sink = armSink(-0.3), color = "dark" })
end
table.insert(add.Arm, { "box", { 1.0, 0.18, 0.16 }, on = "arm", face = "right", uv = { 0, 0.45 }, sink = armSink(0.45), color = "white" })

-- perching feet
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.12, 0.11, 0.24 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.05, color = "dark", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.12, 0.11, 0.22 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "dark", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Sparrow",
	scale = 0.45,
	bevel = 0.12,
	palette = { base = "6E4626", dark = "2E1E10", grey = "4E4A46", chestnut = "8A3A16", pale = "B4AA98", black = "121214",
		white = "F4F2EC", beak = "3A3430", legs = "B08A78" },
	-- head end narrows at the sides only: the streaked back and the belly panel stay on flat faces
	body = { w = 2.5, h = 2.3, d = 2.4, lean = 18, hipAt = 0.15, taper = { 0.9, 1 } },
	leg = { len = 1.5, thick = 0.48, depth = 0.5, x = 0.55, knee = true, kneeAt = 0.55, shin = 0.5, footLen = 0.75, footH = 0.2,
		color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 10, shinLean = 7, taper = 0.6, flare = 1.4, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.6, w = 1.6, d = 1.6, angle = 0, taper = 0.92 },
	head = { w = 1.9, h = 1.7, len = 1.7, fwd = 0.12, up = 0.2 },
	arm = { len = 1.9, thick = ARM_T, depth = 1.6, at = 0.8, angle = -14, taper = ARM_K },
	tail = { len = 1.5, w = 1.0, t = 0.3, angle = 120, rise = 0.6, color = "dark", taper = 1.1 },
	add = add,
}
