-- Hornbill (shaped, 2026-11-28 rollout): Animals/Hornbill.luau with the shaping pass. Biped template.
-- Reads as itself by: a huge smooth yellow bill that curves down to an orange tip, with a big flat-topped casque
-- riding on top of it (the trait that sets it apart from the Toucan); black body and wings with a white belly and
-- wing bar; a pale neck; a long tail with a white band; red eye in a pale patch.
-- Joints and ends: short thick walking leg (fitted shin), three broad toes forward and one back; folded wings
-- narrowing to the tip; long tail narrowing slightly to the tip; bill in two pieces (base, bent tip).
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Arm = {}, Tail = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- bill: base piece narrowing a little, an outer piece bent down and narrowing to the tip, casque on top
table.insert(add.Head, { "box", { 0.82, 0.86, 1.4 }, on = "skull", face = "front", uv = { 0, -0.18 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.85, { 1, 0.85 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.68, 0.68, 1.3 }, { 0, -0.3, -1.08 }, "bill", rel = "bill", rot = { -28, 0, 0 }, mat = "smooth", name = "bill2",
	taper = { 0.5, { 0.6, 0.4 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.4, 0.34, 0.4 }, { 0, -0.04, -0.5 }, "tip", rel = "bill2", mat = "smooth",
	taper = { 0.6, { 1, 0.5 }, axis = "-z" } })
-- casque: a long block on the bill top, flat on top, its front end sloping down onto the bill
table.insert(add.Head, { "box", { 0.86, 0.62, 1.6 }, { 0, 0.62, 0.1 }, "casque", rel = "bill", mat = "smooth", name = "casque",
	taper = { 0.85, { 1, 0.5 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.9, 0.12, 1.3 }, { 0, 0.32, 0.25 }, "black", rel = "bill", mat = "smooth" })
-- eyes: pale patch, red eye, pupil
table.insert(add.Head, { "box", { 0.5, 0.46, 0.1 }, on = "skull", face = "right", uv = { 0.3, 0.25 }, sink = 0.04, color = "pale", name = "patch", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.1 }, on = "patch", face = "right", uv = { 0, 0 }, sink = 0.05, color = "red", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- pale neck front (the neck thins toward the head: a little extra sink), white belly
table.insert(add.Neck, { "box", { 1.0, 0.6, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.1, color = "pale" })
table.insert(add.Body, { "box", { 1.5, 1.2, 0.16 }, on = "body", face = "front", uv = { 0, -0.4 }, sink = 0.07, color = "white" })

-- white bar across each wing
table.insert(add.Arm, { "box", { 1.1, 0.35, 0.14 }, on = "arm", face = "right", uv = { 0, 0.2 }, sink = armSink(0.2), color = "white" })

-- white band across the tail (wrap box a little bigger than the tapered tail there)
table.insert(add.Tail, { "box", { 1.14, 0.5, 0.4 }, { 0, -0.25, 0 }, "white", rel = "tail" })

-- broad feet: three toes forward, one back
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.16, 0.14, 0.3 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.5, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.16, 0.14, 0.26 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.06, color = "black", mat = "smooth",
	taper = { 0.5, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Hornbill",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "18181C", white = "F4F2EC", pale = "E8E0C0", bill = "F2C21C", casque = "E8901A", tip = "C8501A",
		red = "C8201E", black = "0C0C0E", legs = "3A3632" },
	body = { w = 2.1, h = 2.8, d = 2.0, lean = 22, hipAt = 0.14, taper = { 0.9, { 1, 0.85 } } },
	leg = { len = 1.4, thick = 0.46, depth = 0.5, x = 0.55, knee = true, kneeAt = 0.5, footLen = 0.9, footH = 0.24, color = "legs",
		shape = { lean = 8, shinLean = 6, taper = 0.75, flare = 1.3, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.9, w = 1.2, d = 1.2, angle = 10, taper = 0.88 },
	head = { w = 1.45, h = 1.35, len = 1.4, up = 0.2, fwd = 0.1 },
	arm = { len = 2.3, thick = ARM_T, depth = 1.6, at = 0.85, angle = -14, taper = ARM_K },
	tail = { len = 2.4, w = 1.1, t = 0.35, angle = 60, rise = 0.3, taper = 0.85 },
	add = add,
}
