-- Bustard (shaped, 2026-11-28 rollout): Animals/Bustard.luau with the shaping pass. Biped template.
-- Reads as itself by: the biggest bird of the batch, a long level body on tall strong legs; a thick upright grey
-- neck with a rufous breast band below it; long white whisker plumes sweeping back from the beak base; a brown
-- back with dark bars, white belly, a short cocked barred tail.
-- Joints and ends: strong walking-bird leg (white feathered thigh, knee back; long fitted pale shank forward),
-- three short blunt forward toes, no hind toe (bustards have none); short pointed beak; wings narrowing to the
-- tip; neck a two-piece chain thinner toward the head.
local add = { Head = {}, Body = {}, Shin = {}, Tail = {}, Arm = {} }

local ARM_T, ARM_K = 0.36, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- short beak narrowing to a point, eyes on a cream ring
table.insert(add.Head, { "box", { 0.42, 0.32, 0.62 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.5, { 0.8, 0.45 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.3, 0.25 }, sink = 0.05, color = "cream", mat = "smooth", name = "eyepatch", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "eyepatch", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- long white whisker plumes from the beak base, sweeping back and down, thinning to the end
table.insert(add.Head, { "box", { 1.5, 0.2, 0.18 }, on = "skull", face = "right", uv = { -0.15, -0.5 }, sink = 0.06, color = "white", mat = "smooth", rot = { 22, 0, 0 },
	taper = { 0.7, 0.5, axis = "z" }, mirror = true })
table.insert(add.Head, { "box", { 1.2, 0.16, 0.16 }, on = "skull", face = "right", uv = { -0.2, -0.25 }, sink = 0.05, color = "white", mat = "smooth", rot = { 12, 0, 0 },
	taper = { 0.7, 0.5, axis = "z" }, mirror = true })

-- white belly, rufous breast band on the chest end, dark bars across the back
table.insert(add.Body, { "box", { 2.3, 2.9, 0.16 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "white" })
table.insert(add.Body, { "box", { 2.0, 0.9, 0.14 }, on = "body", face = "top", uv = { 0, -0.45 }, sink = 0.07, color = "rust" })
for _, v in { -0.62, -0.22, 0.18, 0.58 } do
	table.insert(add.Body, { "box", { 2.1, 0.24, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07 + 0.15 * 2.4 / 2 * (v + 1) / 2, color = "bar" })
end

-- wings: dark bars and a white panel low on the folded wing
table.insert(add.Arm, { "box", { 1.4, 0.24, 0.14 }, on = "arm", face = "right", uv = { 0, 0.4 }, sink = armSink(0.4), color = "bar" })
table.insert(add.Arm, { "box", { 1.4, 0.24, 0.14 }, on = "arm", face = "right", uv = { 0, 0.0 }, sink = armSink(0.0), color = "bar" })
table.insert(add.Arm, { "box", { 0.9, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.62 }, sink = armSink(-0.62), color = "white" })

-- short barred tail (tapered toward the tip, v = -1: bars there sit deeper)
for _, v in { -0.5, 0.15 } do
	for _, f in { "front", "back" } do
		table.insert(add.Tail, { "box", { 1.5, 0.26, 0.14 }, on = "tail", face = f, uv = { 0, v }, sink = 0.07 + 0.4 * 0.15 / 2 * (1 - v) / 2, color = "bar" })
	end
end

-- three short blunt forward toes, no hind toe
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.18, 0.15, 0.3 }, on = "foot", face = "front", uv = { u, 0.05 }, sink = 0.06, color = "toe", mat = "smooth",
		taper = { 0.6, { 1, 0.55 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Bustard",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "6E4A2A", bar = "2A1C12", white = "F2F0EA", cream = "E8DDC4", black = "141210", neck = "8A8478",
		rust = "A65A28", beak = "8C7A5E", feet = "B8A684", toe = "5E5242", wing = "5A3C22" },
	-- old file had the body nearly upright (lean 15); a bustard carries a long level body: lean 62
	body = { w = 2.6, h = 3.5, d = 2.4, lean = 64, hipAt = 0.35, taper = { 0.9, { 1, 0.85 } } },
	leg = { len = 3.0, thick = 0.62, depth = 0.65, x = 0.75, knee = true, kneeAt = 0.55, shin = 0.55, footLen = 1.0, footH = 0.24,
		color = "white", shinColor = "feet", foot = "feet",
		shape = { lean = 12, shinLean = 8, taper = 0.55, flare = 1.6, shinTaper = 0.7, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 2.3, w = 1.15, d = 1.2, angle = 10, rise = 0.35, color = "neck", taper = 0.8, angles = { 20, -2 } },
	head = { w = 1.0, h = 0.95, len = 1.2, up = 0.15, fwd = 0.2, color = "neck" },
	arm = { len = 2.6, thick = ARM_T, depth = 2.2, at = 0.6, angle = -62, color = "wing", taper = ARM_K },
	tail = { len = 1.4, w = 1.8, t = 0.4, angle = 112, rise = 0.6, color = "base", taper = 0.85 },
	add = add,
}
