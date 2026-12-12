-- Cormorant (shaped, 2026-11-28 rollout): Animals/Cormorant.luau with the shaping pass. Biped template.
-- Reads as itself by: an upright slim dark body propped on a long stiff tail pointing down and back; a long neck
-- kinked into an S (four-piece chain) under a small head; a long thin grey beak with a hook hanging from its tip and
-- a bare yellow throat; short black legs set far back with big black webbed feet.
-- Joints and ends: thigh hidden in the body, short shank angled forward, wide wedge webs with three pointed toes;
-- folded wings narrowing to the tip, scaled bronze wing feathers; tail narrowing a little to a square tip.
local add = { Head = {}, Neck = {}, Body = {}, Arm = {}, Shin = {}, Tail = {} }

local ARM_T, ARM_K = 0.3, 0.72
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- long thin beak, a little narrower at the tip, and the hook hanging straight down from its front edge
local BL, BW, BH, BK = 1.4, 0.24, 0.24, 0.8
table.insert(add.Head, { "box", { BW, BH, BL }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.08, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.75, BK, axis = "-z" } })
table.insert(add.Head, { "box", { 0.17, 0.3, 0.16 }, { 0, BH * BK / 2 - 0.15, -BL / 2 + 0.06 }, "hook", rel = "beak", mat = "smooth",
	taper = { 0.6, 0.45, axis = "-y" } })
-- bare yellow throat under the beak base, white cheek, green eye on a pale ring
table.insert(add.Head, { "box", { 0.62, 0.62, 0.2 }, on = "skull", face = "bottom", uv = { 0, 0.35 }, sink = 0.06, color = "throat", mat = "smooth" })
table.insert(add.Head, { "box", { 0.42, 0.3, 0.14 }, on = "skull", face = "right", uv = { -0.25, -0.45 }, sink = 0.07, color = "cheek", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.2 }, sink = 0.05, color = "eyering", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.17, 0.17, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "eye", mat = "smooth", mirror = true })

-- folded wings: bronze panels with dark scale edges, narrowing to the tip
table.insert(add.Arm, { "box", { 1.1, 1.5, 0.14 }, on = "arm", face = "right", uv = { 0, 0.3 }, sink = armSink(0.3), color = "wing", name = "wingp" })
for _, v in { 0.55, 0.15 } do
	table.insert(add.Arm, { "box", { 1.0, 0.1, 0.12 }, on = "arm", face = "right", uv = { 0, v }, sink = armSink(v) - 0.05, color = "base" })
end

-- big black webs: three pointed toes on the wide web front
for _, u in { -0.62, 0, 0.62 } do
	table.insert(add.Shin, { "box", { 0.17, 0.1, 0.3 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.08, color = "toe", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Cormorant",
	scale = 0.55,
	bevel = 0.12,
	palette = { base = "1C2220", wing = "3E382A", eyering = "D8DCD0", eye = "2E9A5A", cheek = "E8E6DE", throat = "E8B82A",
		beak = "6A6660", hook = "2A2826", legs = "1A1A1A", web = "2C2C2E", toe = "141414" },
	-- upright slim body, belly flat, narrower at the shoulders
	body = { w = 1.8, h = 3.3, d = 1.9, lean = 20, hipAt = 0.15, taper = { 0.84, { 1, 0.82 } } },
	-- legs set far back and short: thigh inside the body, short black shank, big webbed feet
	leg = { len = 1.5, thick = 0.4, depth = 0.45, x = 0.5, knee = true, kneeAt = 0.6, shin = 0.8, footLen = 1.35, footH = 0.22,
		color = "base", shinColor = "legs", foot = "web",
		shape = { lean = 6, shinLean = 6, taper = 0.65, flare = 1.4, shinTaper = 0.85, footTaper = { 1.4, { 1, 0.4 } } } },
	-- kinked neck: forward from the chest, up, then the top bent forward under the head
	neck = { len = 2.9, w = 0.75, d = 0.8, angle = 25, rise = 0.2, color = "base", taper = 0.75, angles = { 38, 8, -12, 22 } },
	head = { w = 0.9, h = 0.85, len = 1.1, fwd = 0.3, up = 0.15, color = "base", pitch = -6 },
	arm = { len = 2.5, thick = ARM_T, depth = 1.35, at = 0.8, angle = -14, color = "base", taper = ARM_K },
	-- long stiff tail pointing down and back, used as a prop
	tail = { len = 2.0, w = 0.9, t = 0.26, angle = 30, rise = 0.25, color = "base", taper = 0.8 },
	add = add,
}
