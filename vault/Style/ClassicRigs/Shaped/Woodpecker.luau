-- Woodpecker (shaped, 2026-11-28 rollout): Animals/Woodpecker.luau with the shaping pass. Biped template.
-- Reads as itself by: a long straight grey chisel bill; a bright red crest swept back off the rear crown to a
-- point; black-and-white barred back and wings, white belly, white cheek and brow stripes on a black head; a stiff
-- pointed black tail held nearly straight down as a prop.
-- Joints and ends: clinging leg (short grey shank, fitted), zygodactyl feet with two hooked claws forward and two
-- back; folded wings narrowing to the tip; tail narrowing to a stiff point.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {}, Tail = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- white belly and barred back
table.insert(add.Body, { "box", { 1.5, 2.0, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "white" })
for _, v in { -0.55, -0.15, 0.25 } do
	table.insert(add.Body, { "box", { 1.56, 0.2, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.08, color = "white" })
end
-- barred wings
for _, v in { -0.6, -0.25, 0.1, 0.45 } do
	table.insert(add.Arm, { "box", { 1.15, 0.16, 0.14 }, on = "arm", face = "right", uv = { 0, v }, sink = armSink(v), color = "white" })
end

-- chisel bill: straight, narrowing evenly to a flat chisel tip
table.insert(add.Head, { "box", { 0.38, 0.36, 1.8 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.45, 0.35, axis = "-z" } })
-- red crest: a block on the rear crown swept back to a point
table.insert(add.Head, { "box", { 1.0, 0.55, 1.4 }, { 0, 0.72, 0.45 }, "red", rel = "skull", rot = { -18, 0, 0 }, name = "crest",
	taper = { 0.4, 0.3, axis = "z" } })
-- white cheek stripe and brow stripe, eye on the brow stripe
table.insert(add.Head, { "box", { 1.2, 0.32, 0.14 }, on = "skull", face = "right", uv = { 0.05, -0.4 }, sink = 0.07, color = "white", mirror = true })
table.insert(add.Head, { "box", { 1.1, 0.4, 0.12 }, on = "skull", face = "right", uv = { 0.0, 0.3 }, sink = 0.06, color = "white", name = "brow", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.1 }, on = "brow", face = "right", uv = { 0.45, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- white edge bar near the tail tip
table.insert(add.Tail, { "box", { 0.6, 0.35, 0.12 }, on = "tail", face = "back", uv = { 0, -0.5 }, sink = 0.08, color = "white" })

-- zygodactyl clinging feet: two hooked claws forward, two back
for _, u in { -0.55, 0.55 } do
	table.insert(add.Shin, { "box", { 0.14, 0.14, 0.3 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.35 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.14, 0.14, 0.26 }, on = "foot", face = "back", uv = { u, 0.1 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.35 }, axis = "z" } })
end

return {
	archetype = "Biped",
	name = "Woodpecker",
	scale = 0.6,
	bevel = 0.12,
	palette = { base = "18181C", white = "F4F2EC", red = "D8201E", bill = "74747C", black = "0C0C0E", legs = "6E6862" },
	body = { w = 1.9, h = 2.8, d = 1.8, lean = 20, hipAt = 0.15, taper = { 0.88, { 1, 0.85 } } },
	leg = { len = 1.4, thick = 0.44, depth = 0.48, x = 0.5, knee = true, kneeAt = 0.5, footLen = 0.9, footH = 0.22, color = "legs",
		shape = { lean = 8, shinLean = 6, taper = 0.75, flare = 1.3, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.9, w = 1.3, d = 1.3, angle = 12, taper = 0.9 },
	head = { w = 1.5, h = 1.4, len = 1.5, fwd = 0.15, up = 0.2 },
	arm = { len = 2.3, thick = ARM_T, depth = 1.4, at = 0.82, angle = -8, taper = ARM_K },
	tail = { len = 1.7, w = 0.95, t = 0.3, angle = 24, rise = 0.6, taper = 0.45 },
	add = add,
}
