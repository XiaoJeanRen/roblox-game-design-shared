-- Marabou (v1, 2026-11-27): Biped template. Hunched big stork: slate-grey back and wings, white belly, bald pink-red
-- spotted head and short neck pulled into the shoulders, a big pink throat sac hanging down the front of the neck,
-- a heavy straight pale pointed bill, long whitish legs.
local add = { Head = {}, Body = {}, Neck = {}, Arm = {}, Shin = {} }

-- heavy straight bill: thick base, narrower tip
table.insert(add.Head, { "box", { 0.62, 0.62, 1.4 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.1, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.42, 0.42, 0.9 }, on = "bill", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "bill", mat = "smooth", name = "tip" })
table.insert(add.Head, { "box", { 0.22, 0.22, 0.3 }, on = "tip", face = "front", uv = { 0, -0.2 }, sink = 0.04, color = "bill2", mat = "smooth" })
table.insert(add.Head, { "box", { 1.1, 0.07, 0.1 }, on = "bill", face = "right", uv = { -0.1, -0.3 }, sink = 0.04, color = "bill2", mat = "smooth", mirror = true })

-- small dark eyes on pale patches
table.insert(add.Head, { "box", { 0.32, 0.32, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.25 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.15, 0.15, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- dark red spots on the bald head
table.insert(add.Head, { "box", { 0.22, 0.22, 0.12 }, on = "skull", face = "right", uv = { -0.45, -0.35 }, sink = 0.05, color = "spot", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "top", uv = { 0.3, -0.2 }, sink = 0.05, color = "spot" })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "top", uv = { -0.35, 0.4 }, sink = 0.05, color = "spot" })
-- a few wispy dark hairs on the crown
table.insert(add.Head, { "box", { 0.5, 0.3, 0.3 }, on = "skull", face = "back", uv = { 0, 0.4 }, sink = 0.12, color = "slate" })

-- throat sac: a big pink pouch hanging down the front of the neck
table.insert(add.Head, { "box", { 0.8, 0.75, 1.2 }, on = "skull", face = "bottom", uv = { 0, -0.05 }, sink = 0.1, color = "sac", mat = "smooth", name = "sac" })
table.insert(add.Head, { "box", { 0.64, 0.6, 0.5 }, on = "sac", face = "bottom", uv = { 0, 0.05 }, sink = 0.05, color = "sac", mat = "smooth" })
table.insert(add.Neck, { "box", { 0.18, 0.18, 0.1 }, on = "neck", face = "right", uv = { 0.2, 0.2 }, sink = 0.04, color = "spot", mirror = true })

-- white ruff at the neck base and white belly
table.insert(add.Body, { "box", { 1.7, 0.5, 0.3 }, on = "body", face = "top", uv = { 0, 0.15 }, sink = 0.1, color = "white", name = "ruff" })
table.insert(add.Body, { "box", { 1.3, 2.2, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "white" })

-- black flight feathers at the wing ends
table.insert(add.Arm, { "box", { 1.0, 0.9, 0.14 }, on = "arm", face = "right", uv = { -0.1, -0.6 }, sink = 0.07, color = "dark" })

-- toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.13, 0.12, 0.35 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "legs2", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Marabou",
	scale = 0.8,
	palette = { base = "3E3D42", slate = "3E3D42", dark = "1E2024", white = "F2F0EA", head = "E89088", spot = "A8343A",
		sac = "F0A0A8", bill = "D8CDA8", bill2 = "A89878", eye = "F4EEDC", black = "121214", legs = "E2DCD2", legs2 = "B8B0A4" },
	body = { w = 2.1, h = 3.0, d = 2.0, lean = 45, hipAt = 0.3 },
	leg = { len = 3.6, thick = 0.4, x = 0.55, knee = true, kneeAt = 0.5, shin = 0.8, color = "legs", foot = "legs", footLen = 1.2, footH = 0.22 },
	neck = { len = 0.9, w = 0.75, d = 0.75, angle = 40, rise = 0.1, color = "head" },
	head = { w = 1.0, h = 0.95, len = 1.1, fwd = 0.25, up = 0.15, pitch = 15, color = "head" },
	arm = { len = 2.5, thick = 0.3, depth = 1.4, at = 0.75, angle = -22, color = "slate" },
	tail = { len = 0.9, w = 1.0, t = 0.3, angle = 40, rise = 0.3, color = "dark" },
	add = add,
}
