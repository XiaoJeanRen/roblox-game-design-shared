-- Peacock (v1, 2026-11-27): Biped template. Blue peacock with the train raised: slim blue body on a long blue neck,
-- small head with a white face stripe and a crest of thin smooth stalks, copper wings, and a huge upright green fan
-- (stepped cap for a rounded top) covered in blue / gold eye spots placed by a loop on both faces.
local add = { Head = {}, Leg = {}, Tail = {}, Arm = {} }

-- beak, face stripe, eyes
table.insert(add.Head, { "box", { 0.36, 0.3, 0.5 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "beak", mat = "smooth" })
table.insert(add.Head, { "box", { 0.75, 0.36, 0.1 }, on = "skull", face = "right", uv = { 0.1, 0.35 }, sink = 0.04, color = "white", mat = "smooth", name = "stripe", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.11 }, on = "stripe", face = "right", uv = { 0.4, 0 }, color = "black", mat = "smooth", mirror = true })
-- crest: thin stalks with blue tips
for i, u in { -0.45, 0, 0.45 } do
	local nm = "stalk" .. i
	table.insert(add.Head, { "box", { 0.08, 0.08, 0.75 }, on = "skull", face = "top", uv = { u, 0.1 - 0.15 * math.abs(u) }, sink = 0.05, color = "beak", mat = "smooth", name = nm })
	table.insert(add.Head, { "box", { 0.22, 0.22, 0.2 }, on = nm, face = "top", uv = { 0, 0 }, sink = 0.03, color = "spot", mat = "smooth" })
end

-- toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.15, 0.13, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "toe", mat = "smooth" })
end

-- barred wing coverts
table.insert(add.Arm, { "box", { 1.4, 0.7, 0.14 }, on = "arm", face = "right", uv = { 0, 0.45 }, sink = 0.07, color = "bar" })

-- fan: rounded top (on the tail's "bottom" face, which is its tip), then eye spots on both faces
table.insert(add.Tail, { "box", { 5.6, 0.26, 0.95 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "fan", name = "cap" })
table.insert(add.Tail, { "box", { 3.4, 0.24, 0.75 }, on = "cap", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "fan", name = "cap2" })
local rows = {
	{ "tail", -0.78, { -0.78, -0.39, 0, 0.39, 0.78 } },
	{ "tail", -0.32, { -0.6, -0.2, 0.2, 0.6 } },
	{ "tail", 0.14, { -0.78, -0.39, 0, 0.39, 0.78 } },
	{ "cap", 0, { -0.55, 0, 0.55 } },
	{ "cap2", 0, { 0 } },
}
for _, f in { "front", "back" } do
	for _, r in rows do
		for _, u in r[3] do
			table.insert(add.Tail, { "box", { 0.62, 0.62, 0.12 }, on = r[1], face = f, uv = { u, r[2] }, sink = 0.05, color = "gold" })
			table.insert(add.Tail, { "box", { 0.36, 0.36, 0.2 }, on = r[1], face = f, uv = { u, r[2] }, sink = 0.06, color = "spot" })
			table.insert(add.Tail, { "box", { 0.16, 0.16, 0.27 }, on = r[1], face = f, uv = { u, r[2] }, sink = 0.07, color = "black" })
		end
	end
end

return {
	archetype = "Biped",
	name = "Peacock",
	scale = 0.7,
	palette = { base = "1F4FC2", fan = "2E8B3A", gold = "E8B830", spot = "163A9E", black = "14161C", white = "FAF7F0",
		beak = "8A8070", wing = "9C5A2C", bar = "D9C9A0", feet = "7E7468", toe = "4A4038" },
	body = { w = 2.2, h = 2.9, d = 2.2, lean = 40, hipAt = 0.3 },
	leg = { len = 2.2, thick = 0.38, x = 0.6, footLen = 1.0, footH = 0.2, color = "feet" },
	neck = { len = 2.4, w = 0.8, d = 0.85, angle = 6, rise = 0.15 },
	head = { w = 0.95, h = 0.95, len = 1.2, up = 0.1, fwd = 0.25 },
	arm = { len = 2.2, thick = 0.3, depth = 1.5, at = 0.6, angle = -55, color = "wing" },
	tail = { len = 5.0, w = 7.2, t = 0.3, angle = 162, rise = 0.8, color = "fan" },
	add = add,
}
