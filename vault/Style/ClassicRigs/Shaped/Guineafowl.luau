-- Guineafowl (shaped, 2026-11-28 rollout): Animals/Guineafowl.luau with the shaping pass. Biped template.
-- Reads as itself by: a big round hunched dark grey body covered in small white spots in staggered rows; a tiny
-- bare blue-white head on a thin neck, out of scale with the body; a bony brown casque pointing up and back from
-- the crown; two red wattles hanging under the beak; a short tail drooping down behind (no fan, no train).
-- Joints and ends: walking-bird leg (grey feathered thigh, knee back; thin dark shank forward), three pointed claws
-- forward, one back; short pale beak; neck thinner toward the head; casque tapered to a blunt point.
local add = { Head = {}, Body = {}, Shin = {}, Tail = {} }

-- white spots, dense staggered rows on both sides, back and belly. The body narrows to 0.8 at the chest end
-- (v = 1), so spots there sit deeper and the rows get shorter.
local BW, BD, BK = 2.6, 2.6, 0.8
local function spots(face, half, mirror)
	for row, v in { -0.78, -0.5, -0.22, 0.06, 0.34, 0.62 } do
		local f = 1 - (1 - BK) * (v + 1) / 2
		local sink = 0.06 + (1 - BK) * half / 2 * (v + 1) / 2
		local off = (row % 2 == 0) and 0.17 or 0
		for _, u in { -0.85, -0.51, -0.17, 0.17, 0.51, 0.85 } do
			local uu = u + off
			if math.abs(uu) <= 0.84 * f then
				table.insert(add.Body, { "box", { 0.17, 0.17, 0.12 }, on = "body", face = face, uv = { uu, v }, sink = sink, color = "spot", mirror = mirror })
			end
		end
	end
end
spots("right", BW, true)
spots("back", BD)
spots("front", BD)
-- dark collar where the bare neck meets the spotted body
table.insert(add.Body, { "box", { 1.3, 1.1, 0.14 }, on = "body", face = "top", uv = { 0, 0.15 }, sink = 0.07, color = "collar" })

-- head: pale cheek patch, eye, short pale beak, red wattles, bony casque
table.insert(add.Head, { "box", { 0.34, 0.32, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.1 }, sink = 0.05, color = "eyepatch", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.18, 0.1 }, on = "ring", face = "right", uv = { 0, 0.1 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.32, 0.26, 0.38 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "beak", mat = "smooth",
	taper = { 0.55, { 0.8, 0.4 }, axis = "-z" } })
for _, u in { -0.32, 0.32 } do
	table.insert(add.Head, { "box", { 0.18, 0.2, 0.34 }, on = "skull", face = "bottom", uv = { u, 0.55 }, sink = 0.06, color = "red", mat = "smooth",
		taper = { 0.7, 0.6, axis = "-y" } })
end
table.insert(add.Head, { "box", { 0.34, 0.52, 0.4 }, { 0, 0.38 + 0.24, 0.1 }, "helmet", rel = "skull", rot = { 22, 0, 0 }, mat = "smooth",
	taper = { 0.55, 0.3, axis = "y" } })

-- tail: dark spotted droop
table.insert(add.Tail, { "box", { 0.2, 0.2, 0.42 }, { -0.3, -0.1, 0 }, "spot", rel = "tail" })
table.insert(add.Tail, { "box", { 0.2, 0.2, 0.4 }, { 0.3, 0.15, 0 }, "spot", rel = "tail" })

-- three pointed claws forward, one back
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.14, 0.12, 0.26 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "toe", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.13, 0.12, 0.18 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "toe", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Guineafowl",
	scale = 0.55,
	bevel = 0.14,
	palette = { base = "4A4446", spot = "F2F0EA", collar = "2E2A30", head = "B8D2E6", eyepatch = "E8F0F6", black = "0E0E10", beak = "C9B48C",
		red = "C4202A", helmet = "7A5A3A", legs = "3E3A38", toe = "2A2624" },
	-- round hunched body: about as deep as it is long
	body = { w = BW, h = 3.0, d = BD, lean = 40, hipAt = 0.25, taper = { BK, BK } },
	leg = { len = 2.3, thick = 0.5, depth = 0.55, x = 0.65, knee = true, kneeAt = 0.55, shin = 0.5, footLen = 0.9, footH = 0.2,
		color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 12, shinLean = 8, taper = 0.6, flare = 1.5, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 1.9, w = 0.62, d = 0.62, angle = 18, rise = 0.3, color = "head", taper = 0.8, angles = { 30, 2 } },
	head = { w = 0.78, h = 0.76, len = 0.88, fwd = 0.3, up = 0.2, color = "head" },
	tail = { len = 1.1, w = 1.4, t = 0.38, angle = 62, rise = 0.5, color = "base", taper = 0.8 },
	add = add,
}
