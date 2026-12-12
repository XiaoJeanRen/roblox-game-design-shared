-- Kingfisher (shaped, 2026-11-28 rollout): Animals/Kingfisher.luau with the shaping pass. Biped template.
-- Reads as itself by: a very long straight black dagger bill (longer than the head) tapering to a sharp point; a
-- big head on a small leaning body; bright turquoise back with a cyan stripe and orange belly and cheek band, white
-- throat and neck patch; tiny red legs and a short stubby dark-blue tail.
-- Joints and ends: tiny kingfisher leg (thigh hidden in the belly feathers, very short red shank), three small red
-- toes forward, one back; folded wings narrowing to the tip; short tail narrowing to a blunt tip.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Arm = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- orange belly, cyan back stripe
table.insert(add.Body, { "box", { 1.7, 1.9, 0.16 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "orange" })
table.insert(add.Body, { "box", { 0.5, 1.8, 0.14 }, on = "body", face = "back", uv = { 0, 0 }, sink = 0.07, color = "cyan" })
-- white throat
table.insert(add.Neck, { "box", { 1.3, 0.6, 0.16 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.08, color = "white" })

-- dagger bill: one long piece narrowing to a sharp point, the top sloping a little more than the underside
table.insert(add.Head, { "box", { 0.62, 0.58, 2.5 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.22, { 0.4, 0.15 }, axis = "-z" } })
-- white throat under the bill on the skull front
table.insert(add.Head, { "box", { 1.2, 0.45, 0.14 }, on = "skull", face = "front", uv = { 0, -0.72 }, sink = 0.07, color = "white" })
-- orange cheek band through the eye, white neck patch behind it
table.insert(add.Head, { "box", { 1.4, 0.5, 0.14 }, on = "skull", face = "right", uv = { 0.15, -0.05 }, sink = 0.07, color = "orange", name = "cheek", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.5, 0.14 }, on = "skull", face = "right", uv = { -0.6, -0.65 }, sink = 0.07, color = "white", mirror = true })
table.insert(add.Head, { "box", { 0.36, 0.36, 0.1 }, on = "cheek", face = "right", uv = { 0.45, 0.1 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
-- cyan crown speckles
for _, v in { -0.3, 0.1, 0.5 } do
	table.insert(add.Head, { "box", { 0.26, 0.26, 0.12 }, on = "skull", face = "top", uv = { 0.35, v }, sink = 0.06, color = "cyan", mirror = true })
end

-- light blue spots on the wings
for _, v in { -0.4, 0.1, 0.55 } do
	table.insert(add.Arm, { "box", { 0.3, 0.3, 0.12 }, on = "arm", face = "right", uv = { 0.3, v }, sink = armSink(v) - 0.01, color = "cyan" })
	table.insert(add.Arm, { "box", { 0.3, 0.3, 0.12 }, on = "arm", face = "right", uv = { -0.35, v - 0.2 }, sink = armSink(v - 0.2) - 0.01, color = "cyan" })
end

-- tiny red feet: three toes forward, one back
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.12, 0.11, 0.24 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.05, color = "dred", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.12, 0.11, 0.2 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "dred", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Kingfisher",
	scale = 0.65,
	bevel = 0.12,
	palette = { base = "1688B4", cyan = "4CD8F2", orange = "E8741E", white = "F4F2EC", bill = "16161A", black = "0C0C0E",
		red = "E0302A", dred = "8A1C18", tail = "0E4E7A" },
	body = { w = 2.0, h = 2.3, d = 1.9, lean = 30, hipAt = 0.2, taper = { 0.9, { 1, 0.85 } } },
	leg = { len = 1.4, thick = 0.5, depth = 0.5, x = 0.45, knee = true, kneeAt = 0.55, shin = 0.42, footLen = 0.7, footH = 0.18,
		color = "orange", shinColor = "red", foot = "red",
		shape = { lean = 10, shinLean = 6, taper = 0.6, flare = 1.35, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.7, w = 1.6, d = 1.6, angle = 10, taper = 0.92 },
	head = { w = 2.1, h = 1.9, len = 2.1, fwd = 0.15, up = 0.2 },
	arm = { len = 2.0, thick = ARM_T, depth = 1.4, at = 0.8, angle = -25, taper = ARM_K },
	tail = { len = 1.3, w = 0.9, t = 0.3, angle = 62, rise = 0.5, color = "tail", taper = 0.8 },
	add = add,
}
