-- Booby (v1, 2026-11-27): Biped template. Blue-footed booby: big bright turquoise webbed feet, white belly, brown
-- wings and back, a streaked pale head with a long pointed grey-blue bill and forward-facing yellow eyes.
local add = { Head = {}, Body = {}, Neck = {}, Arm = {}, Shin = {}, Tail = {} }

-- long pointed bill: a smooth box narrower than the skull, then a thinner tip
table.insert(add.Head, { "box", { 0.6, 0.5, 1.1 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.08, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.4, 0.34, 0.5 }, on = "bill", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "bill", mat = "smooth", name = "tip" })
table.insert(add.Head, { "box", { 0.24, 0.2, 0.25 }, on = "tip", face = "front", uv = { 0, -0.1 }, sink = 0.04, color = "bill2", mat = "smooth" })
-- forward-facing yellow eyes on the skull front above the bill
table.insert(add.Head, { "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- brown streaks on the pale head
for _, s in { { 0.4, 0.5 }, { -0.2, 0.1 }, { 0.1, -0.45 } } do
	table.insert(add.Head, { "box", { 0.45, 0.1, 0.12 }, on = "skull", face = "right", uv = s, sink = 0.06, color = "streak", mirror = true })
end
table.insert(add.Neck, { "box", { 0.1, 0.5, 0.12 }, on = "neck", face = "right", uv = { 0, 0.2 }, sink = 0.06, color = "streak", mirror = true })

-- white belly on the brown body
table.insert(add.Body, { "box", { 1.4, 2.0, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "white" })
-- darker wing tips
table.insert(add.Arm, { "box", { 0.9, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = 0.07, color = "dark" })

-- big webbed turquoise feet: a wide web plate with three toes
table.insert(add.Shin, { "box", { 0.95, 0.14, 0.55 }, on = "foot", face = "front", uv = { 0, -0.35 }, sink = 0.06, color = "feet", mat = "smooth", name = "web" })
for _, u in { -0.75, 0, 0.75 } do
	table.insert(add.Shin, { "box", { 0.16, 0.16, 0.14 }, on = "web", face = "front", uv = { u, 0 }, sink = 0.04, color = "feet2", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Booby",
	scale = 0.75,
	palette = { base = "5C4330", dark = "3A2A1C", white = "F2F0EA", pale = "D8D0C0", streak = "7A6450", bill = "46607A",
		bill2 = "2C3E50", eye = "F0D020", black = "121214", feet = "10C0C8", feet2 = "0C9CA6" },
	body = { w = 1.9, h = 2.6, d = 1.8, lean = 30, hipAt = 0.2 },
	leg = { len = 1.7, thick = 0.45, x = 0.5, knee = true, kneeAt = 0.5, shin = 0.85, color = "feet", foot = "feet", footLen = 1.1, footH = 0.22 },
	neck = { len = 0.9, w = 1.0, d = 1.0, angle = 10, rise = 0.1, color = "pale" },
	head = { w = 1.3, h = 1.2, len = 1.2, fwd = 0.2, up = 0.2, color = "pale" },
	arm = { len = 2.1, thick = 0.3, depth = 1.3, at = 0.8, angle = -15 },
	tail = { len = 1.2, w = 0.9, t = 0.25, angle = 40, rise = 0.3, color = "dark" },
	add = add,
}
