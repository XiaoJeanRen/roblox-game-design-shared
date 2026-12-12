-- Kingfisher (v1, 2026-11-27): Biped template. Common kingfisher: small leaning body under a big head, a very long
-- thick black dagger bill, bright turquoise-blue back, wings and crown, a bright cyan stripe down the back, orange
-- belly and cheek patch, white throat and neck patch, tiny red feet, short dark blue tail.
local add = { Head = {}, Neck = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- orange belly, cyan back stripe
table.insert(add.Body, { "box", { 1.7, 1.9, 0.16 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "orange" })
table.insert(add.Body, { "box", { 0.5, 1.8, 0.14 }, on = "body", face = "back", uv = { 0, 0 }, sink = 0.07, color = "cyan" })
-- white throat
table.insert(add.Neck, { "box", { 1.3, 0.6, 0.16 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "white" })

-- dagger bill: thick base, two tapering steps, all smooth black
table.insert(add.Head, { "box", { 0.62, 0.56, 1.3 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill1" })
table.insert(add.Head, { "box", { 0.46, 0.4, 0.9 }, on = "bill1", face = "front", uv = { 0, 0 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill2" })
table.insert(add.Head, { "box", { 0.28, 0.24, 0.55 }, on = "bill2", face = "front", uv = { 0, 0 }, sink = 0.05, color = "bill", mat = "smooth" })
-- white throat under the bill on the skull front
table.insert(add.Head, { "box", { 1.2, 0.45, 0.14 }, on = "skull", face = "front", uv = { 0, -0.72 }, sink = 0.07, color = "white" })
-- orange cheek band through the eye, white neck patch behind it
table.insert(add.Head, { "box", { 1.4, 0.5, 0.14 }, on = "skull", face = "right", uv = { 0.15, -0.05 }, sink = 0.07, color = "orange", name = "cheek", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.5, 0.14 }, on = "skull", face = "right", uv = { -0.6, -0.65 }, sink = 0.07, color = "white", mirror = true })
table.insert(add.Head, { "box", { 0.34, 0.34, 0.1 }, on = "cheek", face = "right", uv = { 0.45, 0.1 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- light blue spots on the wings
for _, v in { -0.5, 0.1, 0.6 } do
	table.insert(add.Arm, { "box", { 0.3, 0.3, 0.12 }, on = "arm", face = "right", uv = { 0.3, v }, sink = 0.06, color = "cyan" })
	table.insert(add.Arm, { "box", { 0.3, 0.3, 0.12 }, on = "arm", face = "right", uv = { -0.35, v - 0.2 }, sink = 0.06, color = "cyan" })
end

-- toes
for _, u in { -0.5, 0.5 } do
	table.insert(add.Leg, { "box", { 0.12, 0.12, 0.18 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "dred", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Kingfisher",
	scale = 0.65,
	palette = { base = "1688B4", cyan = "4CD8F2", orange = "E8741E", white = "F4F2EC", bill = "16161A", black = "0C0C0E",
		red = "E0302A", dred = "8A1C18", tail = "0E4E7A" },
	body = { w = 2.0, h = 2.3, d = 1.9, lean = 30, hipAt = 0.2 },
	leg = { len = 1.5, thick = 0.3, x = 0.45, footLen = 0.7, footH = 0.18, color = "red", foot = "red" },
	neck = { len = 0.7, w = 1.6, d = 1.6, angle = 10 },
	head = { w = 2.1, h = 1.9, len = 2.1, fwd = 0.15, up = 0.2 },
	arm = { len = 2.0, thick = 0.3, depth = 1.4, at = 0.8, angle = -20 },
	tail = { len = 1.5, w = 0.9, t = 0.3, angle = 60, rise = 0.5, color = "tail" },
	add = add,
}
