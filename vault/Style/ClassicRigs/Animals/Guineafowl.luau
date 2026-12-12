-- Guineafowl (v1, 2026-11-27): Biped template. Helmeted guineafowl: big round fat dark grey body leaning forward,
-- covered in small white spots in staggered rows, a short drooping tail, a thin bare neck, a tiny blue-white head
-- with a bony brown helmet knob on top and two red wattles hanging under the beak.
local add = { Head = {}, Body = {}, Leg = {}, Tail = {} }

-- white spots on both sides, back and front (staggered rows)
for row, v in { -0.7, -0.25, 0.2, 0.65 } do
	local off = (row % 2 == 0) and 0.25 or 0
	for _, u in { -0.9, -0.4, 0.1, 0.6 } do
		local uu = u + off
		if math.abs(uu) <= 0.95 then
			table.insert(add.Body, { "box", { 0.2, 0.2, 0.1 }, on = "body", face = "right", uv = { uu, v }, sink = 0.04, color = "spot", mirror = true })
		end
	end
end
for row, v in { -0.6, -0.15, 0.3, 0.75 } do
	local off = (row % 2 == 0) and 0.25 or 0
	for _, u in { -0.75, -0.25, 0.25, 0.75 } do
		local uu = u + off
		if math.abs(uu) <= 0.9 then
			table.insert(add.Body, { "box", { 0.2, 0.2, 0.1 }, on = "body", face = "back", uv = { uu, v }, sink = 0.04, color = "spot" })
			table.insert(add.Body, { "box", { 0.2, 0.2, 0.1 }, on = "body", face = "front", uv = { uu, v }, sink = 0.04, color = "spot" })
		end
	end
end

-- head: bare blue-white skin, dark eyes on pale patches, beak, red wattles, bony helmet knob
table.insert(add.Head, { "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.25, 0.1 }, sink = 0.05, color = "eyepatch", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.18, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.34, 0.26, 0.42 }, on = "skull", face = "front", uv = { 0, 0.05 }, sink = 0.05, color = "beak", mat = "smooth" })
table.insert(add.Head, { "box", { 0.2, 0.36, 0.14 }, on = "skull", face = "bottom", uv = { -0.25, 0.3 }, sink = 0.05, color = "red", mat = "smooth" })
table.insert(add.Head, { "box", { 0.2, 0.36, 0.18 }, on = "skull", face = "bottom", uv = { 0.25, 0.3 }, sink = 0.06, color = "red", mat = "smooth" })
table.insert(add.Head, { "box", { 0.42, 0.5, 0.55 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.05, color = "helmet", mat = "smooth", rot = { -15, 0, 0 } })

-- toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.14, 0.13, 0.24 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "toe", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Guineafowl",
	scale = 0.55,
	palette = { base = "4A4446", spot = "F2F0EA", head = "B8D2E6", eyepatch = "E8F0F6", black = "0E0E10", beak = "C9B48C",
		red = "C4202A", helmet = "7A5A3A", legs = "3E3A38", toe = "2A2624" },
	body = { w = 3.0, h = 2.6, d = 3.2, lean = 20, hipAt = 0.2 },
	leg = { len = 2.1, thick = 0.4, x = 0.7, footLen = 0.9, footH = 0.2, color = "legs", foot = "legs" },
	neck = { len = 1.7, w = 0.7, d = 0.7, angle = 15, rise = 0.3, color = "head" },
	head = { w = 1.0, h = 0.95, len = 1.0, fwd = 0.3, up = 0.3, color = "head" },
	tail = { len = 1.0, w = 1.4, t = 0.35, angle = 150, rise = 0.4, color = "base" },
	add = add,
}
