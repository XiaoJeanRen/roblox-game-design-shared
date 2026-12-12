-- Marabou (shaped, 2026-11-28 rollout): Animals/Marabou.luau with the shaping pass. Biped template.
-- Reads as itself by: a hunched pose, the bald pink-red spotted head pulled down into the shoulders on a short
-- forward neck; a pink throat sac hanging from under the head like a teardrop; a heavy, thick, pale wedge bill;
-- slate-grey wings worn like a cloak over a white belly, with a white ruff at the neck base; long whitish legs.
-- Joints and ends: long stick legs (thicker than the other waders), thigh leaning with the joint pointing BACK,
-- joint knob, shank angled forward, toes; wings narrowing to dark tips; short dark tail.
local add = { Head = {}, Body = {}, Neck = {}, Arm = {}, Shin = {} }

local ARM_T, ARM_K = 0.32, 0.8
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- heavy wedge bill: deep base narrowing to a point, the top sloping down more than the underside, darker line at the gape
table.insert(add.Head, { "box", { 0.66, 0.66, 2.2 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.08, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.35, { 0.55, 0.25 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.7, 0.07, 0.9 }, { 0, -0.12, 0.6 }, "bill2", rel = "bill", mat = "smooth" })

-- small pale eyes with dark pupils
table.insert(add.Head, { "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.25 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- dark red spots on the bald head
table.insert(add.Head, { "box", { 0.22, 0.22, 0.12 }, on = "skull", face = "right", uv = { -0.45, -0.35 }, sink = 0.05, color = "spot", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "top", uv = { 0.3, -0.2 }, sink = 0.05, color = "spot" })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "top", uv = { -0.35, 0.4 }, sink = 0.05, color = "spot" })
-- a few wispy dark hairs at the back of the crown
table.insert(add.Head, { "box", { 0.5, 0.26, 0.16 }, on = "skull", face = "back", uv = { 0, 0.5 }, sink = 0.08, color = "slate" })

-- throat sac: a pink teardrop hanging from under the head, narrowing at the top where it joins
table.insert(add.Head, { "box", { 0.8, 0.8, 1.4 }, on = "skull", face = "bottom", uv = { 0, 0.05 }, sink = 0.3, color = "sac", mat = "smooth", name = "sac",
	taper = { 0.55, 0.6, axis = "y" } })
table.insert(add.Neck, { "box", { 0.18, 0.18, 0.1 }, on = "neck", face = "right", uv = { 0.2, 0.2 }, sink = 0.05, color = "spot", mirror = true })

-- white ruff at the neck base, white belly
table.insert(add.Body, { "box", { 1.7, 0.5, 0.3 }, on = "body", face = "top", uv = { 0, 0.15 }, sink = 0.12, color = "white", name = "ruff" })
table.insert(add.Body, { "box", { 1.3, 2.2, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "white" })

-- black flight feathers at the wing ends
table.insert(add.Arm, { "box", { 1.0, 0.8, 0.14 }, on = "arm", face = "right", uv = { -0.1, -0.65 }, sink = armSink(-0.65), color = "dark" })

-- joint knob, toes
table.insert(add.Shin, { "box", { 0.42, 0.38, 0.3 }, on = "shin", face = "back", uv = { 0, 0.9 }, sink = 0.19, color = "legs" })
for _, c in { { -0.6, 0.4 }, { 0, 0.48 }, { 0.6, 0.4 } } do
	table.insert(add.Shin, { "box", { 0.14, 0.12, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "legs2", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.13, 0.11, 0.26 }, on = "foot", face = "back", uv = { 0, -0.2 }, sink = 0.06, color = "legs2", mat = "smooth",
	taper = { 0.45, { 1, 0.5 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Marabou",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "3E3D42", slate = "3E3D42", dark = "1E2024", white = "F2F0EA", head = "E89088", spot = "A8343A",
		sac = "F0A0A8", bill = "D8CDA8", bill2 = "A89878", eye = "F4EEDC", black = "121214", legs = "E2DCD2", legs2 = "B8B0A4" },
	body = { w = 2.1, h = 3.0, d = 2.0, lean = 45, hipAt = 0.3, taper = { 0.85, { 1, 0.8 } } },
	leg = { len = 3.6, thick = 0.4, depth = 0.42, x = 0.55, knee = true, kneeAt = 0.5, shin = 0.85, footLen = 1.1, footH = 0.22, color = "legs",
		shape = { lean = 9, shinLean = 7, taper = 0.85, flare = 1.15, shinTaper = 0.85, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 1.1, w = 0.75, d = 0.78, angle = 45, rise = 0.15, color = "head", taper = 0.85, angles = { 55, 75 } },
	head = { w = 1.0, h = 0.95, len = 1.1, fwd = 0.25, up = 0.0, pitch = 22, color = "head" },
	arm = { len = 2.6, thick = ARM_T, depth = 1.5, at = 0.8, angle = -22, color = "slate", taper = ARM_K },
	tail = { len = 0.9, w = 1.0, t = 0.3, angle = 40, rise = 0.3, color = "dark", taper = 0.7 },
	add = add,
}
