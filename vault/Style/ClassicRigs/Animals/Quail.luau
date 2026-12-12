-- Quail (v1, 2026-11-27): Biped template. California quail: small round plump body, almost upright, grey-blue chest,
-- brown sides with white streaks, a cream belly with dark scale marks, the folded wings as a brown panel on the back
-- (no arm bones), a short raised tail, a brown-capped head with a black throat bordered in white, white brow stripes,
-- and a black teardrop plume curling forward from the crown as a small chain of boxes.
local add = { Head = {}, Body = {}, Leg = {}, Tail = {} }

-- cream belly with staggered scale marks
table.insert(add.Body, { "box", { 1.9, 1.5, 0.14 }, on = "body", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "cream", name = "belly" })
for row, v in { -0.65, -0.2, 0.25, 0.7 } do
	local off = (row % 2 == 0) and 0.2 or 0
	for _, u in { -0.6, -0.2, 0.2, 0.6 } do
		local uu = u + off
		if math.abs(uu) <= 0.65 then
			table.insert(add.Body, { "box", { 0.24, 0.2, 0.1 }, on = "belly", face = "front", uv = { uu, v }, sink = 0.04, color = "scale" })
		end
	end
end
-- brown sides with white streaks
table.insert(add.Body, { "box", { 1.8, 1.6, 0.14 }, on = "body", face = "right", uv = { 0, -0.25 }, sink = 0.07, color = "brown", name = "side", mirror = true })
for _, s in { { -0.55, 0.3 }, { -0.15, -0.1 }, { 0.25, 0.3 }, { 0.6, -0.15 }, { -0.35, -0.55 }, { 0.15, -0.6 } } do
	table.insert(add.Body, { "box", { 0.5, 0.12, 0.1 }, on = "side", face = "right", uv = s, sink = 0.04, color = "white", mirror = true })
end
-- folded wings: brown panel on the back
table.insert(add.Body, { "box", { 1.9, 1.7, 0.14 }, on = "body", face = "back", uv = { 0, 0.0 }, sink = 0.07, color = "wing", name = "wings" })
table.insert(add.Body, { "box", { 1.4, 0.14, 0.1 }, on = "wings", face = "back", uv = { 0, -0.4 }, sink = 0.04, color = "cream" })

-- head: black throat with white border, white brows, eyes, beak
table.insert(add.Head, { "box", { 1.2, 0.62, 0.14 }, on = "skull", face = "front", uv = { 0, -0.58 }, sink = 0.07, color = "white", name = "border" })
table.insert(add.Head, { "box", { 1.04, 0.5, 0.1 }, on = "border", face = "front", uv = { 0, -0.15 }, sink = 0.04, color = "black" })
table.insert(add.Head, { "box", { 1.1, 0.18, 0.14 }, on = "skull", face = "right", uv = { -0.05, 0.45 }, sink = 0.07, color = "white", mirror = true })
table.insert(add.Head, { "box", { 0.32, 0.32, 0.12 }, on = "skull", face = "right", uv = { 0.4, 0.05 }, sink = 0.05, color = "eyering", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.36, 0.28, 0.4 }, on = "skull", face = "front", uv = { 0, 0.12 }, sink = 0.05, color = "black", mat = "smooth" })
-- brown cap
table.insert(add.Head, { "box", { 1.3, 1.1, 0.14 }, on = "skull", face = "top", uv = { 0, 0.05 }, sink = 0.07, color = "brown" })
-- forward-curling plume: stalk up from the crown, a short forward bar, a teardrop hanging forward
table.insert(add.Head, { "box", { 0.13, 0.75, 0.13 }, { 0, 1.0, 0.1 }, "black", rel = "skull", rot = { -25, 0, 0 }, mat = "smooth", name = "plume1" })
table.insert(add.Head, { "box", { 0.13, 0.13, 0.45 }, { 0, 0.36, -0.18 }, "black", rel = "plume1", mat = "smooth", name = "plume2" })
table.insert(add.Head, { "box", { 0.26, 0.38, 0.22 }, { 0, -0.18, -0.26 }, "black", rel = "plume2", rot = { 20, 0, 0 }, mat = "smooth" })

-- toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.14, 0.13, 0.24 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "toe", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Quail",
	scale = 0.5,
	palette = { base = "4C5E76", brown = "6E4A2E", wing = "7C6650", cream = "E6D4A8", scale = "5A3C22", white = "F4F2EC",
		black = "0E0E10", eyering = "F0EEE6", head = "5E564E", legs = "7A6E64", toe = "4A423C" },
	body = { w = 2.4, h = 2.4, d = 2.3, lean = 30, hipAt = 0.2 },
	leg = { len = 1.75, thick = 0.38, x = 0.55, footLen = 0.9, footH = 0.2, color = "legs", foot = "legs" },
	neck = { len = 0.8, w = 1.5, d = 1.5, angle = 10, rise = 0.1 },
	head = { w = 1.6, h = 1.4, len = 1.5, fwd = 0.2, up = 0.2, color = "head" },
	tail = { len = 1.1, w = 1.1, t = 0.3, angle = 130, rise = 0.5, color = "wing" },
	add = add,
}
