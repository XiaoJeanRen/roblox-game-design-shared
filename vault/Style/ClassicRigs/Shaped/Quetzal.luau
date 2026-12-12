-- Quetzal (shaped, 2026-11-28 rollout): Animals/Quetzal.luau with the shaping pass. Biped template.
-- Reads as itself by: two extremely long green tail streamers narrowing to points; a short rounded mohawk crest of
-- green blades along the crown midline; shimmering green head, back and wings over a bright red belly; a small
-- yellow beak narrowing to a point under big dark eyes.
-- Joints and ends: short perching leg (fitted shin), heterodactyl feet with two toes forward and two back; folded
-- wings narrowing to the tip with lighter green coverts over the shoulder; tail base, short second piece carrying
-- the streamers.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {}, Tail2 = {} }

local ARM_T, ARM_K = 0.32, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- mohawk crest: thin blades along the crown midline, each tilted a little further back, tapering to a point
for _, c in { { z = -0.55, a = -10, h = 0.7 }, { z = -0.25, a = 10, h = 0.9 }, { z = 0.05, a = 30, h = 0.95 }, { z = 0.35, a = 50, h = 0.8 } } do
	local r = math.rad(c.a)
	table.insert(add.Head, { "box", { 0.22, c.h, 0.55 }, { 0, 0.6 + math.cos(r) * c.h / 2, c.z + math.sin(r) * c.h / 2 }, "base", rel = "skull",
		rot = { c.a, 0, 0 }, taper = { 0.7, 0.25, axis = "y" } })
end
-- small yellow beak narrowing to a point
table.insert(add.Head, { "box", { 0.5, 0.42, 0.6 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "yellow", mat = "smooth", name = "beak",
	taper = { 0.45, { 0.7, 0.4 }, axis = "-z" } })
-- big dark eyes with a glint
table.insert(add.Head, { "box", { 0.44, 0.44, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.15 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- bright red belly
table.insert(add.Body, { "box", { 1.5, 1.6, 0.14 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "red" })
table.insert(add.Body, { "box", { 1.2, 1.0, 0.14 }, on = "body", face = "right", uv = { 0.2, -0.45 }, sink = 0.07, color = "red", mirror = true })

-- lighter green coverts over the shoulder of the folded wing, dark wing ends
table.insert(add.Arm, { "box", { 1.2, 1.1, 0.14 }, on = "arm", face = "right", uv = { 0, 0.3 }, sink = armSink(0.3) - 0.02, color = "light" })
table.insert(add.Arm, { "box", { 1.0, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.62 }, sink = armSink(-0.62), color = "dark" })

-- two very long streamers on the tail tip piece, narrowing to points (gap > 2x their width)
for _, x in { -0.45, 0.45 } do
	table.insert(add.Tail2, { "box", { 0.36, 9.0, 0.1 }, { x, -4.6, 0 }, "base", rel = "tail2", taper = { 0.35, 1, axis = "-y" } })
end

-- heterodactyl feet: two toes forward, two back
for _, u in { -0.55, 0.55 } do
	table.insert(add.Shin, { "box", { 0.14, 0.13, 0.28 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.14, 0.13, 0.24 }, on = "foot", face = "back", uv = { u, 0.1 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "z" } })
end

return {
	archetype = "Biped",
	name = "Quetzal",
	scale = 0.6,
	bevel = 0.12,
	palette = { base = "1C8C44", light = "2CA85A", dark = "0F5A2A", red = "D8202A", yellow = "F2C81E", black = "0C0C0E", white = "FFFFFF", legs = "5A4A3A" },
	body = { w = 1.9, h = 2.4, d = 1.8, lean = 15, hipAt = 0.12, taper = { 0.9, { 1, 0.85 } } },
	leg = { len = 1.35, thick = 0.42, depth = 0.46, x = 0.5, knee = true, kneeAt = 0.5, footLen = 0.8, footH = 0.2, color = "legs",
		shape = { lean = 8, shinLean = 6, taper = 0.75, flare = 1.3, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.6, w = 1.4, d = 1.3, angle = 0, taper = 0.92 },
	head = { w = 1.6, h = 1.5, len = 1.5, fwd = 0.1, up = 0.25 },
	arm = { len = 2.2, thick = ARM_T, depth = 1.4, at = 0.85, angle = -15, color = "base", taper = ARM_K },
	tail = { len = 1.4, w = 0.9, t = 0.3, angle = 92, rise = 0.5, taper = 0.85,
		seg2 = { len = 0.6, w = 0.6, t = 0.22, angle = 84, taper = 0.85 } }, -- streamers trail a little below level
	add = add,
}
