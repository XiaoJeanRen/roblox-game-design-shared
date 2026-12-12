-- Vulture (shaped, 2026-11-28 rollout): Animals/Vulture.luau with the shaping pass. Biped template.
-- Reads as itself by: a small bare pink-red head on a bare skin neck thrust forward and down out of a thick white
-- fluffy ruff (pointed tufts) at the neck base; a big hunched dark brown body; huge drooping wings with a pale covert
-- bar and separated dark feather fingers; a hooked bill with a pale base and dark tip.
-- Joints and ends: neck as a chain (up out of the ruff, then forward and down), feathered thigh wide at the top,
-- knee back, grey shank angled forward and thinning, wedge feet with blunt black claws; short dark tail.
local add = { Head = {}, Neck = {}, Shin = {}, Arm = {} }

local ARM_T, ARM_K = 0.4, 0.75
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- fluffy white ruff round the neck base, narrowing upward, with pointed tufts
table.insert(add.Neck, { "box", { 1.8, 0.9, 1.8 }, { 0, 0.05, 0 }, "ruff", rel = "neck", name = "ruff", taper = { 0.75, 0.75, axis = "y" } })
for _, u in { -0.55, 0.55 } do
	table.insert(add.Neck, { "box", { 0.45, 0.5, 0.4 }, on = "ruff", face = "front", uv = { u, -0.3 }, sink = 0.1, color = "ruff", taper = { 0.35, 0.35, axis = "-z" } })
end
for _, f in { "right", "back" } do
	table.insert(add.Neck, { "box", { 0.5, 0.5, 0.4 }, on = "ruff", face = f, uv = { 0, -0.3 }, sink = 0.1, color = "ruff", mirror = (f == "right") or nil,
		taper = (f == "right") and { 0.35, 0.35, axis = "x" } or { 0.35, 0.35, axis = "z" } })
end

-- hooked bill: pale base narrowing forward, dark tip with a hook hanging straight down from its front edge
table.insert(add.Head, { "box", { 0.52, 0.46, 0.6 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "horn", mat = "smooth", name = "bill",
	taper = { 0.85, { 1, 0.85 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.42, 0.4, 0.4 }, on = "bill", face = "front", uv = { 0, -0.1 }, sink = 0.08, color = "tip", mat = "smooth", name = "tip",
	taper = { 0.75, { 1, 0.7 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.3, 0.34, 0.22 }, on = "tip", face = "front", uv = { 0, -0.6 }, sink = 0.12, color = "tip", mat = "smooth",
	taper = { 0.5, 0.45, axis = "-y" } })
-- eyes: pale iris, dark pupil, brow ridge
table.insert(add.Head, { "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.2 }, sink = 0.04, color = "iris", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.17, 0.17, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.14, 0.16 }, on = "skull", face = "right", uv = { 0.3, 0.7 }, sink = 0.07, color = "brow", mirror = true })

-- drooping wing: pale covert bar, separated dark feather fingers hanging off the end (pointed)
table.insert(add.Arm, { "box", { 2.2, 0.45, 0.14 }, on = "arm", face = "right", uv = { 0, 0.35 }, sink = armSink(0.35), color = "covert" })
for _, v in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(add.Arm, { "box", { 0.26, 0.32, 0.8 }, on = "arm", face = "bottom", uv = { 0, v }, sink = 0.12, color = "dark",
		taper = { 0.6, 0.5, axis = "-y" } })
end

-- toes with blunt black claws
for _, c in { { -0.6, 0.42 }, { 0, 0.5 }, { 0.6, 0.42 } } do
	local nm = "toe" .. tostring(c[1])
	table.insert(add.Shin, { "box", { 0.2, 0.18, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "legs", name = nm,
		taper = { 0.8, { 1, 0.7 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.15, 0.15, 0.22 }, on = nm, face = "front", uv = { 0, 0.2 }, sink = 0.04, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.35 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Vulture",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "3E3028", wing = "33271F", covert = "7A6A58", dark = "1C1612", ruff = "F2EEE6", skin = "D0605A",
		horn = "D8C8A0", tip = "2A2420", iris = "E8C060", black = "0E0E10", brow = "8C3A36", legs = "8A847C" },
	body = { w = 2.8, h = 3.4, d = 2.6, lean = 40, hipAt = 0.2, taper = { 0.85, { 1, 0.85 } } },
	leg = { len = 2.2, thick = 0.66, depth = 0.7, x = 0.8, knee = true, kneeAt = 0.5, shin = 0.65, footLen = 1.3, footH = 0.3, color = "base",
		shinColor = "legs", foot = "legs",
		shape = { lean = 10, shinLean = 7, taper = 0.65, flare = 1.4, shinTaper = 0.75, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 2.0, w = 0.72, d = 0.74, angle = 30, rise = 0.2, color = "skin", taper = 0.8, angles = { 30, 85 } },
	head = { w = 1.0, h = 0.95, len = 1.2, pitch = 25, fwd = 0.25, up = 0.1, color = "skin" },
	arm = { len = 2.7, thick = ARM_T, depth = 2.3, at = 0.86, angle = -18, sink = 0.15, color = "wing", taper = ARM_K },
	tail = { len = 1.4, w = 1.5, t = 0.35, angle = 145, rise = 0.3, color = "dark", taper = 0.75 },
	add = add,
}
