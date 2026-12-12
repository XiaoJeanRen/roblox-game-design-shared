-- Lapwing (shaped, 2026-11-28 rollout): Animals/Lapwing.luau with the shaping pass. Biped template.
-- Reads as itself by: a long thin wispy crest sweeping back from the crown and curling up at the tip (two thin
-- tapered pieces); a short black bill; a white face with a black stripe through the eye and a black breast band
-- (the neck); glossy green-black back and broad rounded wings with dark tips over a white belly, a cinnamon patch
-- under the tail; long thin pink legs.
-- Joints and ends: white feathered thigh, long pink shank angled forward with the ankle pointing back, three thin
-- toes and a small back toe (plover, not webbed); wings narrowing to dark tips; short tail with a black tip.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {}, Tail = {} }

local ARM_T, ARM_K = 0.3, 0.75
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- white belly panel on the flat underside of the leaning body
table.insert(add.Body, { "box", { 1.7, 2.4, 0.14 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "white" })

-- white face, black stripe through the eye, black chin, eye
table.insert(add.Head, { "box", { 0.8, 0.6, 0.14 }, on = "skull", face = "right", uv = { 0.15, -0.25 }, sink = 0.07, color = "white", name = "cheek", mirror = true })
table.insert(add.Head, { "box", { 0.55, 0.14, 0.1 }, on = "cheek", face = "right", uv = { -0.1, -0.2 }, sink = 0.04, color = "black", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.12 }, on = "cheek", face = "right", uv = { 0.3, 0.45 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- short black bill, a little narrower at the tip
table.insert(add.Head, { "box", { 0.26, 0.22, 0.5 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.06, color = "black", mat = "smooth",
	taper = { 0.6, { 0.8, 0.55 }, axis = "-z" } })
-- crest: rel skull (+z = back), first piece sweeping back from the rear crown, second curling up at its end
local HH = 1.05
local a1, h1, z1 = math.rad(68), 1.0, 0.25
local y1 = HH / 2 - 0.06
table.insert(add.Head, { "box", { 0.13, h1, 0.12 }, { 0, y1 + math.cos(a1) * h1 / 2, z1 + math.sin(a1) * h1 / 2 }, "base", rel = "skull", rot = { 68, 0, 0 },
	name = "crest", taper = { 0.75, 0.75, axis = "y" } })
local tipY, tipZ = y1 + math.cos(a1) * (h1 - 0.08), z1 + math.sin(a1) * (h1 - 0.08)
local a2, h2 = math.rad(18), 0.55
table.insert(add.Head, { "box", { 0.1, h2, 0.09 }, { 0, tipY + math.cos(a2) * h2 / 2, tipZ + math.sin(a2) * h2 / 2 }, "base", rel = "skull", rot = { 18, 0, 0 },
	taper = { 0.5, 0.5, axis = "y" } })

-- dark wing tips
table.insert(add.Arm, { "box", { 0.5, 0.7, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "black" })

-- three thin toes forward, one small back toe
for _, c in { { -0.6, 0.32 }, { 0, 0.38 }, { 0.6, 0.32 } } do
	table.insert(add.Shin, { "box", { 0.11, 0.09, c[2] }, on = "foot", face = "front", uv = { c[1], -0.3 }, sink = 0.06, color = "toe", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.1, 0.09, 0.2 }, on = "foot", face = "back", uv = { 0, -0.3 }, sink = 0.05, color = "toe", mat = "smooth",
	taper = { 0.45, { 1, 0.5 }, axis = "z" } })

-- cinnamon under the tail (tail front face = its underside), black tail tip on top
table.insert(add.Tail, { "box", { 0.8, 0.5, 0.14 }, on = "tail", face = "front", uv = { 0, 0.5 }, sink = 0.07 + 0.26 * 0.3 / 2 * 0.25, color = "cinnamon" })
table.insert(add.Tail, { "box", { 0.85, 0.35, 0.14 }, on = "tail", face = "back", uv = { 0, -0.6 }, sink = 0.07 + 0.26 * 0.3 / 2 * 0.8, color = "black" })

return {
	archetype = "Biped",
	name = "Lapwing",
	scale = 0.6,
	bevel = 0.12,
	palette = { base = "1C2A1E", black = "0C0C0E", white = "F2F2EC", legs = "C27A7A", toe = "9A5A5A", wing = "203A2A",
		tail = "F2F2EC", cinnamon = "D08A4A" },
	body = { w = 2.0, h = 2.8, d = 1.9, lean = 62, hipAt = 0.3, taper = { 0.86, { 1, 0.8 } } },
	leg = { len = 2.3, thick = 0.3, depth = 0.34, x = 0.5, knee = true, kneeAt = 0.5, shin = 0.85, footLen = 0.9, footH = 0.18,
		color = "white", shinColor = "legs", foot = "legs",
		shape = { lean = 9, shinLean = 7, taper = 0.85, flare = 1.2, shinTaper = 0.85, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 1.0, w = 1.05, d = 1.1, angle = 12, rise = 0.15, color = "black", taper = 0.9 },
	head = { w = 1.15, h = HH, len = 1.15, fwd = 0.25, up = 0.2, color = "base" },
	arm = { len = 2.3, thick = ARM_T, depth = 1.5, at = 0.72, angle = -64, color = "wing", taper = ARM_K },
	tail = { len = 1.1, w = 0.9, t = 0.26, angle = 105, rise = 0.4, color = "tail", taper = 0.7 },
	add = add,
}
