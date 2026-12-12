-- Kiwi (shaped, 2026-11-28 rollout): Animals/Kiwi.luau with the shaping pass. Biped template.
-- Reads as itself by: a round, level ball of a body (tapered at both ends, no wings, no tail); a tiny head on a stub
-- neck carrying a very long thin pale bill that narrows to the tip and points down; shaggy hair-like feather strips
-- in two browns; short stout pale legs with big toes.
-- Joints and ends: short legs with a small bird bend (knee back, shank forward), wedge feet, three blunt toes with
-- short claws; whisker bristles at the bill base, nostrils at the tip; ragged pointed fringe at the rear.
local add = { Head = {}, Body = {}, Shin = {} }

-- body: w 2.8, h 3.0 (spine), d 2.4; head end tapered x 0.82, belly side 0.8 (back flat)
local BW, BH, KX = 2.8, 3.0, 0.82
local function sideSink(u) return 0.07 + BW * (1 - KX) / 2 * (u + 1) / 2 end

-- rounded rear: a tapered cap on the rear end (body local -y)
table.insert(add.Body, { "box", { 2.5, 0.7, 2.1 }, { 0, -BH / 2 - 0.2, -0.05 }, "base", rel = "body", name = "rear",
	taper = { 0.7, 0.7, axis = "-y" } })

-- very long thin bill (head pitched down), narrowing to the tip, darker nostril tip
table.insert(add.Head, { "box", { 0.28, 0.26, 2.8 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.6, 0.6, axis = "-z" } })
table.insert(add.Head, { "box", { 0.2, 0.18, 0.3 }, { 0, -0.01, -1.27 }, "billtip", rel = "bill", mat = "smooth" })
-- small black eyes, bristles at the bill base
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.08, 0.12 }, on = "skull", face = "right", uv = { 0.8, -0.45 }, sink = 0.04, color = "dark", mat = "smooth", mirror = true })

-- shaggy strips on the back (back face is flat)
for i, v in { -0.7, -0.3, 0.1, 0.5 } do
	local u = (i % 2 == 0) and 0.12 or -0.12
	table.insert(add.Body, { "box", { 1.9, 0.24, 0.14 }, on = "body", face = "back", uv = { u, v }, sink = 0.07, color = (i % 2 == 0) and "shag2" or "shag" })
end
-- vertical hair lines on the sides (side faces slope in toward the head end)
for i, u in { -0.65, -0.25, 0.15, 0.55 } do
	table.insert(add.Body, { "box", { 0.22, 1.4, 0.14 }, on = "body", face = "right", uv = { u, (i % 2 == 0) and 0.2 or 0.05 }, sink = sideSink(u),
		color = (i % 2 == 0) and "shag2" or "shag", mirror = true })
end
-- ragged pointed fringe hanging at the rear cap
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Body, { "box", { 0.45, 0.4, 0.45 }, on = "rear", face = "front", uv = { u, -0.2 }, sink = 0.1, color = "shag",
		taper = { 0.3, 0.3, axis = "-z" } })
end

-- three blunt toes with short claws
for _, c in { { -0.6, 0.36 }, { 0, 0.42 }, { 0.6, 0.36 } } do
	local nm = "toe" .. tostring(c[1])
	table.insert(add.Shin, { "box", { 0.2, 0.16, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "legs", name = nm,
		taper = { 0.8, { 1, 0.7 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.14, 0.11, 0.14 }, on = nm, face = "front", uv = { 0, 0.15 }, sink = 0.04, color = "claw", mat = "smooth",
		taper = { 0.5, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Kiwi",
	scale = 0.65,
	bevel = 0.14,
	palette = { base = "5C4026", shag = "3A2814", shag2 = "8E683E", bill = "E6D6A8", billtip = "C8B47E", black = "101012",
		dark = "3A2A1A", legs = "B4A48A", claw = "6A5A44" },
	body = { w = BW, h = BH, d = 2.4, lean = 82, hipAt = 0.45, taper = { KX, { 0.8, 1 } } },
	leg = { len = 2.0, thick = 0.6, depth = 0.62, x = 0.7, knee = true, kneeAt = 0.5, shin = 0.8, footLen = 1.0, footH = 0.3, color = "legs",
		shape = { lean = 8, shinLean = 6, taper = 0.75, flare = 1.35, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 1.2, w = 1.1, d = 1.1, angle = 60, rise = 0.5, taper = 0.85 },
	head = { w = 1.2, h = 1.05, len = 1.15, pitch = 18, fwd = 0.3, up = 0.15 },
	add = add,
}
