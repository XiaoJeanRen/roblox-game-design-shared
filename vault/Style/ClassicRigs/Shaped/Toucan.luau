-- Toucan (shaped, 2026-11-28 rollout): Animals/Toucan.luau with the shaping pass. Biped template.
-- Reads as itself by: an enormous orange bill longer than the head, deep at the base and narrowing to a black
-- tip that turns down, with a black band at its base and a red line along the underside; small black body with
-- a white-yellow bib; bright blue eye ring; red patch under the tail.
-- Joints and ends: short stout leg (fitted shin) on blue-grey zygodactyl feet, two claws forward and two back;
-- folded wings narrowing to the tip; short square tail narrowing a little.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {} }

local ARM_T, ARM_K = 0.3, 0.7

-- bill: one deep piece narrowing to the front, the top (culmen) sloping down more than the underside
table.insert(add.Head, { "box", { 0.95, 1.0, 2.6 }, on = "skull", face = "front", uv = { 0, 0.0 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.55, { 0.75, 0.4 }, axis = "-z" } })
-- black tip turning down, hanging from the bill's front edge (unrotated, tapered)
table.insert(add.Head, { "box", { 0.5, 0.62, 0.36 }, { 0, -0.12, -1.38 }, "black", rel = "bill", mat = "smooth",
	taper = { 0.7, { 1, 0.3 }, axis = "-z" } })
-- black band round the bill base, red line along the underside
table.insert(add.Head, { "box", { 1.02, 1.08, 0.18 }, { 0, 0, 1.22 }, "black", rel = "bill", mat = "smooth" })
table.insert(add.Head, { "box", { 0.5, 0.1, 1.5 }, { 0, -0.5, 0.35 }, "ridge", rel = "bill", mat = "smooth" })
-- throat / cheeks, eye ring, eye
table.insert(add.Head, { "box", { 1.1, 0.72, 0.12 }, on = "skull", face = "right", uv = { 0.3, -0.48 }, sink = 0.06, color = "throat", name = "cheek", mirror = true })
table.insert(add.Head, { "box", { 0.52, 0.52, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.42 }, sink = 0.04, color = "ring", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.09 }, on = "ring", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Neck, { "box", { 1.1, 0.7, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.08, color = "throat" })
table.insert(add.Body, { "box", { 1.5, 0.7, 0.14 }, on = "body", face = "front", uv = { 0, 0.72 }, sink = 0.07, color = "throat", name = "bib" })
table.insert(add.Body, { "box", { 1.5, 0.16, 0.16 }, on = "body", face = "front", uv = { 0, 0.38 }, sink = 0.07, color = "ridge" })

-- red undertail patch
table.insert(add.Body, { "box", { 1.2, 0.5, 0.14 }, on = "body", face = "front", uv = { 0, -0.82 }, sink = 0.07, color = "red" })

-- zygodactyl feet: two claws forward, two back
for _, u in { -0.55, 0.55 } do
	table.insert(add.Shin, { "box", { 0.15, 0.14, 0.3 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.15, 0.14, 0.26 }, on = "foot", face = "back", uv = { u, 0.1 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "z" } })
end

return {
	archetype = "Biped",
	name = "Toucan",
	scale = 0.65,
	bevel = 0.12,
	palette = { base = "1B1B22", throat = "F7EBA8", bill = "F59A1C", ridge = "E2451E", black = "121216", white = "FFFFFF",
		ring = "3FA7E0", red = "C9262A", feet = "5E7AA8" },
	body = { w = 2.0, h = 2.7, d = 1.9, lean = 14, hipAt = 0.12, taper = { 0.9, { 1, 0.85 } } },
	leg = { len = 1.35, thick = 0.44, depth = 0.48, x = 0.55, knee = true, kneeAt = 0.5, footLen = 0.9, footH = 0.24, color = "feet",
		shape = { lean = 8, shinLean = 6, taper = 0.75, flare = 1.3, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.6, w = 1.45, d = 1.45, angle = 0, taper = 0.92 },
	head = { w = 1.65, h = 1.5, len = 1.6, up = 0.2, fwd = 0.05 },
	arm = { len = 2.3, thick = ARM_T, depth = 1.5, at = 0.85, angle = -12, taper = ARM_K },
	tail = { len = 1.45, w = 1.0, t = 0.35, angle = 22, rise = 0.2, taper = 0.85 },
	add = add,
}
