-- Puffin (shaped, 2026-11-28 rollout): Animals/Puffin.luau with the shaping pass. Biped template.
-- Reads as itself by: a tall, flat-sided triangular bill (one tapered piece: tall at the base, both edges running
-- in to a point a little below the middle) with a slate-grey base, a yellow line and grooves across the orange
-- tip; a big round black head with large white face discs, a red eye ring and a dark mark above the eye; a small
-- upright black-backed body with a white front; short orange legs set far back with wide orange webs.
-- Joints and ends: thigh hidden in the body, short orange shank, webs widening toward three dark claws; short
-- stubby wings narrowing to the tip; short pointed tail.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {} }

-- triangular bill: BW wide, BH tall at the base, BL long; tip factors: x, bottom, top
local BL, BW, BH = 1.05, 0.9, 1.3
local KX, KB, KT = 0.45, 0.28, 0.1
table.insert(add.Head, { "box", { BW, BH, BL }, on = "skull", face = "front", uv = { 0, -0.28 }, sink = 0.1, color = "orange", mat = "smooth", name = "bill",
	taper = { KX, { KB, KT }, axis = "-z" } })
-- a band wrapping the bill between fractions t0 and t1 of its length (0 = base), following its taper, m proud
local function band(t0, t1, m, color)
	local function at(t) return BW / 2 * (1 - (1 - KX) * t), BH / 2 * (1 - (1 - KT) * t), BH / 2 * (1 - (1 - KB) * t) end
	local x0, top0, bot0 = at(t0)
	local x1, top1, bot1 = at(t1)
	local yc = (top0 - bot0) / 2
	local hy0 = (top0 + bot0) / 2 + m
	local fx = (x1 + m) / (x0 + m)
	local fb, ft = (bot1 + m + yc) / hy0, (top1 + m - yc) / hy0
	table.insert(add.Head, { "box", { 2 * (x0 + m), 2 * hy0, BL * (t1 - t0) }, { 0, yc, BL / 2 - BL * (t0 + t1) / 2 }, color, rel = "bill", mat = "smooth",
		taper = { fx, { fb, ft }, axis = "-z" } })
end
band(0, 0.3, 0.035, "slate")
band(0.3, 0.38, 0.05, "yellow")
band(0.56, 0.61, 0.025, "groove")
band(0.74, 0.78, 0.02, "groove")
-- orange-yellow rosette at the gape
table.insert(add.Head, { "box", { 0.22, 0.22, 0.12 }, on = "skull", face = "right", uv = { 0.85, -0.5 }, sink = 0.06, color = "yellow", mat = "smooth", mirror = true })

-- black crown, white face discs, eyes with a red ring and a dark mark above
table.insert(add.Head, { "box", { 1.4, 1.2, 0.14 }, on = "skull", face = "right", uv = { 0.25, -0.12 }, sink = 0.07, color = "white", name = "face", mirror = true })
table.insert(add.Head, { "box", { 0.4, 0.4, 0.1 }, on = "face", face = "right", uv = { 0.35, 0.25 }, sink = 0.04, color = "ring", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.42, 0.14, 0.1 }, on = "face", face = "right", uv = { 0.3, 0.75 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })

-- white front (flat belly face of the tapered body)
table.insert(add.Body, { "box", { 1.9, 2.1, 0.14 }, on = "body", face = "front", uv = { 0, -0.12 }, sink = 0.07, color = "white" })

-- dark claws on the webs
for _, u in { -0.62, 0, 0.62 } do
	table.insert(add.Shin, { "box", { 0.16, 0.1, 0.26 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.08, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.45 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Puffin",
	scale = 0.65,
	bevel = 0.12,
	palette = { base = "1C1C22", white = "F4F2EC", slate = "5E6A78", yellow = "F2C230", orange = "F06A1E", groove = "C84A14",
		ring = "D8402A", black = "0C0C0E", claw = "4A2A14" },
	-- small upright body, flat front, back sloping in toward the head
	body = { w = 2.3, h = 2.7, d = 2.1, lean = 14, hipAt = 0.15, taper = { 0.86, { 1, 0.8 } } },
	-- short legs set far back: thigh hidden, short orange shank, wide orange webs
	leg = { len = 1.15, thick = 0.48, depth = 0.5, x = 0.6, knee = true, kneeAt = 0.75, footLen = 1.2, footH = 0.26,
		color = "base", shinColor = "orange", foot = "orange",
		shape = { lean = 0, shinLean = 6, taper = 0.75, flare = 1.25, shinTaper = 0.85, shinFit = true, footTaper = { 1.35, { 1, 0.4 } } } },
	neck = { len = 0.9, w = 1.6, d = 1.6, angle = 0, taper = 0.95 },
	head = { w = 1.8, h = 1.7, len = 1.7, fwd = 0.15, up = 0.2 },
	arm = { len = 1.8, thick = 0.32, depth = 1.3, at = 0.78, angle = -12, sink = 0.2, taper = 0.6 },
	tail = { len = 0.9, w = 1.1, t = 0.3, angle = 120, rise = 0.3, taper = 0.45 },
	add = add,
}
