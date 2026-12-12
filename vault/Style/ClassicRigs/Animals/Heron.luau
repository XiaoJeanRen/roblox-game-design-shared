-- Heron (v1, 2026-11-27): Biped template. Grey heron: blue-grey leaning body on very long olive-yellow legs with
-- backward knees, pale neck folded into a kink with shaggy chest plumes hanging off its front, small pale head with a
-- black stripe running back into a long trailing black plume, long smooth yellow dagger bill, darker wings with a
-- black edge.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Arm = {} }

-- folded neck: forward kink low on the neck, and a dark streak down its front
table.insert(add.Neck, { "box", { 0.62, 1.0, 0.75 }, on = "neck", face = "front", uv = { 0, -0.2 }, sink = 0.08, color = "pale", name = "kink" })
table.insert(add.Neck, { "box", { 0.16, 0.8, 0.1 }, on = "kink", face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "black" })
-- shaggy chest plumes hanging from the bottom of the kink, splayed
for i, c in { { -0.5, 12 }, { 0, 22 }, { 0.5, 12 } } do
	table.insert(add.Neck, { "box", { 0.18, 0.2, 1.0 }, on = "kink", face = "bottom", uv = { c[1], 0.4 - i * 0.1 }, sink = 0.15, rot = { c[2], 0, 0 }, color = "plume" })
end

-- dagger bill
table.insert(add.Head, { "box", { 0.34, 0.32, 2.0 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "yellow", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.22, 0.2, 0.5 }, on = "bill", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "yellow", mat = "smooth" })
-- black head stripe and trailing plume
table.insert(add.Head, { "box", { 0.9, 0.24, 0.12 }, on = "skull", face = "right", uv = { -0.15, 0.55 }, sink = 0.06, color = "black", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 2.2 }, on = "skull", face = "back", uv = { 0, 0.4 }, sink = 0.1, color = "black", name = "plume" })
table.insert(add.Head, { "box", { 0.15, 0.15, 1.5 }, on = "skull", face = "back", uv = { 0, 0.05 }, sink = 0.2, rot = { 18, 0, 0 }, color = "black" })
-- eyes: yellow iris, black pupil
table.insert(add.Head, { "box", { 0.26, 0.26, 0.14 }, on = "skull", face = "right", uv = { 0.5, 0.05 }, sink = 0.04, color = "iris", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- black shoulder patch on the body side, dark flight feathers at the wing end
table.insert(add.Body, { "box", { 0.14, 0.7, 0.6 }, on = "body", face = "right", uv = { 0.1, 0.55 }, sink = 0.07, color = "black", mirror = true })
table.insert(add.Arm, { "box", { 1.2, 0.8, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = 0.07, color = "dark" })

-- toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.13, 0.12, 0.3 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Heron",
	scale = 0.75,
	palette = { base = "4C545C", wing = "3E464E", pale = "E4E2DC", plume = "B8BCC0", black = "121214", yellow = "E8BE24",
		iris = "F4E070", legs = "A88E44", dark = "2E3238" },
	body = { w = 1.9, h = 3.4, d = 1.8, lean = 58, hipAt = 0.3 },
	leg = { len = 4.2, thick = 0.38, x = 0.55, knee = true, kneeAt = 0.5, shin = 0.8, color = "legs", foot = "legs", footLen = 1.3, footH = 0.2 },
	neck = { len = 2.4, w = 0.7, d = 0.75, angle = -14, rise = 0.35, color = "pale" },
	head = { w = 0.85, h = 0.8, len = 1.1, fwd = 0.25, up = 0.05, color = "pale" },
	arm = { len = 2.6, thick = 0.3, depth = 1.4, at = 0.75, angle = -62, color = "wing" },
	tail = { len = 1.0, w = 1.0, t = 0.3, angle = 120, rise = 0.4, color = "dark" },
	add = add,
}
