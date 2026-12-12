-- Booby (shaped, 2026-11-28 rollout): Animals/Booby.luau with the shaping pass. Biped template.
-- Reads as itself by: huge bright turquoise webbed feet (wide wedge feet with three pointed toes) on short legs set
-- far back under a leaning diver's body; a long straight conical grey-blue bill tapering to a sharp point, with dark
-- bare skin at its base; forward-set yellow eyes in a streaked pale head; brown back and long folded wings over a
-- white belly, a pointed wedge tail.
-- Joints and ends: feathered thigh mostly inside the body, short bare shank angled forward, webs widening toward the
-- toes; wings narrowing to dark tips that cross over the tail; tail narrowing to a point.
local add = { Head = {}, Neck = {}, Body = {}, Arm = {}, Shin = {}, Tail = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- conical bill: one long piece narrowing to a point on all sides, dark facial skin behind it
table.insert(add.Head, { "box", { 0.62, 0.56, 1.6 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.1, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.22, 0.22, axis = "-z" } })
table.insert(add.Head, { "box", { 0.9, 0.6, 0.12 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.06, color = "bill2", mat = "smooth" })
-- forward-facing yellow eyes on the skull front above the bill
table.insert(add.Head, { "box", { 0.28, 0.28, 0.12 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- brown streaks on the pale head and neck
for _, s in { { 0.4, 0.5 }, { -0.2, 0.1 }, { 0.1, -0.45 } } do
	table.insert(add.Head, { "box", { 0.45, 0.1, 0.12 }, on = "skull", face = "right", uv = s, sink = 0.06, color = "streak", mirror = true })
end

-- white belly on the brown body (front face kept flat by the body taper)
table.insert(add.Body, { "box", { 1.5, 2.0, 0.14 }, on = "body", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "white" })

-- dark wing tips
table.insert(add.Arm, { "box", { 0.9, 0.7, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "dark" })

-- webbed toes: three pointed toes on the wide web front, low on the face
for _, u in { -0.62, 0, 0.62 } do
	table.insert(add.Shin, { "box", { 0.18, 0.1, 0.3 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.08, color = "feet2", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end

-- dark tip on the wedge tail
table.insert(add.Tail, { "box", { 0.5, 0.45, 0.2 }, on = "tail", face = "back", uv = { 0, -0.6 }, sink = 0.14, color = "dark" })

return {
	archetype = "Biped",
	name = "Booby",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "5C4330", dark = "3A2A1C", white = "F2F0EA", pale = "D8D0C0", streak = "7A6450", bill = "5A7690",
		bill2 = "2C3E50", eye = "F0D020", black = "121214", feet = "10C0C8", feet2 = "0A9AA4" },
	-- leaning diver's body, belly flat, back sloping in toward the chest
	body = { w = 1.9, h = 2.8, d = 1.8, lean = 38, hipAt = 0.18, taper = { 0.86, { 1, 0.8 } } },
	-- short legs set far back, thigh mostly inside the body, big flat webs widening toward the toes
	leg = { len = 1.7, thick = 0.42, depth = 0.45, x = 0.5, knee = true, kneeAt = 0.6, shin = 0.8, footLen = 1.4, footH = 0.24,
		color = "base", shinColor = "feet", foot = "feet",
		shape = { lean = 8, shinLean = 6, taper = 0.65, flare = 1.5, shinTaper = 0.85, footTaper = { 1.4, { 1, 0.4 } } } },
	neck = { len = 1.0, w = 0.95, d = 1.0, angle = 14, rise = 0.1, color = "pale", taper = 0.85 },
	head = { w = 1.2, h = 1.1, len = 1.2, fwd = 0.2, up = 0.15, color = "pale" },
	arm = { len = 2.3, thick = ARM_T, depth = 1.3, at = 0.78, angle = -22, color = "base", taper = ARM_K },
	tail = { len = 1.3, w = 0.9, t = 0.26, angle = 62, rise = 0.3, color = "base", taper = 0.45 },
	add = add,
}
