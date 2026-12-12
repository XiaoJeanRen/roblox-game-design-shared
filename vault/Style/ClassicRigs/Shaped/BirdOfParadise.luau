-- BirdOfParadise (shaped, 2026-11-28 rollout): Animals/BirdOfParadise.luau with the shaping pass. Biped template.
-- Reads as itself by: big cascading plumes of long yellow and orange feathers rising from the flanks over the
-- back; a yellow head on an emerald-green neck and throat; two very long thin black tail wires; small maroon body
-- leaning forward on long thin grey legs.
-- Joints and ends: perching-bird leg (maroon feathered thigh, knee back; long thin grey shank forward), three
-- pointed toes forward and one back; folded wings narrowing to the tip; short pale-blue bill narrowing to a point.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {}, Tail = {} }

local ARM_T, ARM_K = 0.22, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- small blue-grey bill narrowing to a point, eyes
table.insert(add.Head, { "box", { 0.36, 0.3, 0.6 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.06, color = "bill", mat = "smooth",
	taper = { 0.45, { 0.75, 0.4 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.2 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.35, 0.35 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
-- emerald throat under the chin, green forehead band over the bill
table.insert(add.Head, { "box", { 0.76, 0.7, 0.16 }, on = "skull", face = "bottom", uv = { 0, 0.3 }, sink = 0.06, color = "green" })
table.insert(add.Head, { "box", { 0.8, 0.3, 0.12 }, on = "skull", face = "front", uv = { 0, 0.3 }, sink = 0.06, color = "green" })

-- plumes: long feathers standing out of the back face (it points up and back at this lean), splayed sideways,
-- alternating thickness and colour so they read as separate feathers
local plumes = {
	{ u = 0.2, v = -0.2, len = 2.7, t = 0.22, rz = 20, rx = 20, c = "yellow" },
	{ u = 0.6, v = -0.05, len = 2.4, t = 0.12, rz = 38, rx = 30, c = "orange" },
	{ u = 0.95, v = -0.35, len = 2.2, t = 0.22, rz = 55, rx = 35, c = "yellow" },
}
for _, p in plumes do
	for _, s in { 1, -1 } do
		table.insert(add.Body, { "box", { p.t, 0.3, p.len }, on = "body", face = "back", uv = { s * p.u, p.v }, sink = 0.15, rot = { p.rx, s * p.rz, 0 }, color = p.c })
	end
end

-- darker flight feathers on the wings
table.insert(add.Arm, { "box", { 0.7, 0.55, 0.12 }, on = "arm", face = "right", uv = { 0, -0.55 }, sink = armSink(-0.55), color = "dark" })

-- feet: three pointed toes forward, one back
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.1, 0.1, 0.26 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.1, 0.1, 0.22 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "claw", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

-- two long thin tail wires
for _, x in { -0.18, 0.18 } do
	table.insert(add.Tail, { "box", { 0.1, 3.4, 0.1 }, { x, -1.9, 0 }, "black", rel = "tail" })
end

return {
	archetype = "Biped",
	name = "BirdOfParadise",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "5A2418", dark = "3A160E", yellow = "F4CC3A", orange = "E8862A", green = "1E8C4A", bill = "8AA4C0",
		black = "121214", white = "F4F4F4", legs = "6A6A72", claw = "3A3A40" },
	body = { w = 1.4, h = 1.8, d = 1.3, lean = 50, hipAt = 0.3 },
	leg = { len = 1.8, thick = 0.36, depth = 0.36, x = 0.4, knee = true, kneeAt = 0.55, shin = 0.5, footLen = 0.6, footH = 0.16,
		color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 12, shinLean = 8, taper = 0.6, flare = 1.4, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 1.05, w = 0.7, d = 0.7, angle = 10, rise = 0.1, color = "green", taper = 0.9 },
	head = { w = 0.95, h = 0.9, len = 0.95, fwd = 0.25, up = 0.15, color = "yellow" },
	arm = { len = 1.4, thick = ARM_T, depth = 0.9, at = 0.75, angle = -30, taper = ARM_K },
	tail = { len = 0.6, w = 0.6, t = 0.25, angle = 70, rise = 0.3 },
	add = add,
}
