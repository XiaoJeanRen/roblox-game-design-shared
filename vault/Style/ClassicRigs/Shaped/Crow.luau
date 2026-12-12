-- Crow (shaped, 2026-11-28 rollout): Animals/Crow.luau with the shaping pass. Biped template.
-- Reads as itself by: all black and the biggest of its row; a heavy deep beak whose top curves down to the tip,
-- with bristles over its base; a flat-topped head and shaggy throat; long folded wings with a blue-purple sheen;
-- a wide fan tail spreading at the tip; strong black legs.
-- Joints and ends: perching-bird leg (black feathered thigh, knee back; strong black shank forward), three big
-- pointed claws forward, one back; wings narrowing to the tip; beak a pointed wedge, not a block.
local add = { Head = {}, Shin = {}, Arm = {} }

local ARM_T, ARM_K = 0.34, 0.65
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- heavy beak: deep at the base, the top sloping down to the point, underside nearly flat
table.insert(add.Head, { "box", { 0.72, 0.68, 1.25 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.45, { 0.8, 0.3 }, axis = "-z" } })
-- nasal bristles over the beak base
table.insert(add.Head, { "box", { 0.8, 0.2, 0.34 }, { 0, 0.3, -0.92 }, "base", rel = "skull" })
-- shaggy throat: a block under the head narrowing downward
table.insert(add.Head, { "box", { 1.1, 0.5, 0.8 }, { 0, -0.75, -0.3 }, "base", rel = "skull", taper = { 0.6, 0.6, axis = "-y" } })
-- pale-ringed eyes so they read on black
table.insert(add.Head, { "box", { 0.44, 0.44, 0.1 }, on = "skull", face = "right", uv = { 0.4, 0.25 }, sink = 0.04, color = "white", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- sheen panels on each folded wing
table.insert(add.Arm, { "box", { 1.3, 0.8, 0.14 }, on = "arm", face = "right", uv = { 0, 0.25 }, sink = armSink(0.25), color = "sheen" })
table.insert(add.Arm, { "box", { 1.0, 0.35, 0.14 }, on = "arm", face = "right", uv = { 0, -0.55 }, sink = armSink(-0.55), color = "sheen2" })

-- strong feet: three big pointed claws forward, one back
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.16, 0.14, 0.34 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.07, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.35 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.16, 0.14, 0.3 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.07, color = "black", mat = "smooth",
	taper = { 0.45, { 1, 0.35 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Crow",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "1C1C22", beak = "101014", white = "B8B8B4", black = "08080A", sheen = "3A2F70", sheen2 = "24386E" },
	body = { w = 2.2, h = 3.4, d = 2.1, lean = 50, hipAt = 0.2, taper = { 0.9, { 1, 0.85 } } },
	leg = { len = 2.3, thick = 0.6, depth = 0.6, x = 0.6, knee = true, kneeAt = 0.55, shin = 0.5, footLen = 1.1, footH = 0.24,
		color = "base", shinColor = "beak", foot = "beak",
		shape = { lean = 12, shinLean = 8, taper = 0.6, flare = 1.5, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 1.0, w = 1.5, d = 1.5, angle = 25, rise = 0.2, taper = 0.9 },
	head = { w = 1.75, h = 1.45, len = 1.7, fwd = 0.2, up = 0.15 },
	arm = { len = 2.8, thick = ARM_T, depth = 1.7, at = 0.75, angle = -40, taper = ARM_K },
	tail = { len = 2.6, w = 1.4, t = 0.3, angle = 118, rise = 0.5, taper = 1.4 },
	add = add,
}
