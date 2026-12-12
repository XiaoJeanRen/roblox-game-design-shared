-- Quail (shaped, 2026-11-28 rollout, fix round): Animals/Quail.luau with the shaping pass. Biped template.
-- Reads as itself by: a big black teardrop plume (4-piece rel chain) rising from the forehead and curling forward
-- over the beak; a black throat and cheeks bordered in white, white brow stripes; a plump leaning body narrowing
-- toward the chest (x 0.84) with a scaled cream belly and white-streaked brown sides, wings only a panel on the
-- back (no arm bones); a short tapered tail; short sturdy legs.
-- Joints and ends: ground-bird leg (feathered thigh, knee back; stout grey shank forward), three pointed claws
-- forward, one short one back; short black beak; plume stalk thin, the drop wide at the curl, rounded tip.
-- Body markings sit on tapered faces: each panel is turned by the face's slope and sunk by the face's inset at
-- its centre (side 4.22 deg / 0.192 max, belly 3.54 / 0.161, back 2.53 / 0.115).
local add = { Head = {}, Body = {}, Shin = {}, Tail = {} }

-- cream belly with staggered scale marks
table.insert(add.Body, { "box", { 1.9, 1.5, 0.14 }, on = "body", face = "front", uv = { 0, -0.3 }, sink = 0.126, rot = { 3.54, 0, 0 }, color = "cream", name = "belly" })
for row, v in { -0.65, -0.2, 0.25, 0.7 } do
	local off = (row % 2 == 0) and 0.2 or 0
	for _, u in { -0.6, -0.2, 0.2, 0.6 } do
		local uu = u + off
		if math.abs(uu) <= 0.65 then
			table.insert(add.Body, { "box", { 0.24, 0.2, 0.1 }, on = "belly", face = "front", uv = { uu, v }, sink = 0.04, color = "scale" })
		end
	end
end
-- brown flanks along the lower side (body lies at lean 60: side u = toward the belly, v = toward the chest),
-- white streaks running along the body
table.insert(add.Body, { "box", { 1.4, 2.2, 0.14 }, on = "body", face = "right", uv = { 0.2, -0.1 }, sink = 0.156, rot = { 0, 0, 4.22 }, color = "brown", name = "side", mirror = true })
for _, s in { { -0.5, -0.55 }, { 0, -0.62 }, { 0.5, -0.5 }, { -0.5, 0.05 }, { 0, -0.02 }, { 0.5, 0.1 }, { -0.25, 0.58 }, { 0.25, 0.62 } } do
	table.insert(add.Body, { "box", { 0.12, 0.5, 0.1 }, on = "side", face = "right", uv = s, sink = 0.04, color = "white", mirror = true })
end
-- rump: tapered block behind the rear end, so the body narrows to the tail (teardrop)
table.insert(add.Body, { "box", { 2.1, 0.8, 1.9 }, { 0, -1.6, 0.05 }, "wing", rel = "body", taper = { 0.6, 0.55, axis = "-y" } })
-- folded wings: brown panel on the back with a cream edge line
table.insert(add.Body, { "box", { 1.9, 1.7, 0.14 }, on = "body", face = "back", uv = { 0, 0.0 }, sink = 0.1275, rot = { -2.53, 0, 0 }, color = "wing", name = "wings" })
table.insert(add.Body, { "box", { 1.4, 0.14, 0.1 }, on = "wings", face = "back", uv = { 0, -0.4 }, sink = 0.04, color = "cream" })

-- head: black throat with a white border, black cheeks with a white line behind, white brows, eyes, beak
table.insert(add.Head, { "box", { 1.15, 0.7, 0.14 }, on = "skull", face = "front", uv = { 0, -0.5 }, sink = 0.07, color = "white", name = "border" })
table.insert(add.Head, { "box", { 0.95, 0.52, 0.1 }, on = "border", face = "front", uv = { 0, -0.2 }, sink = 0.04, color = "black" })
table.insert(add.Head, { "box", { 0.5, 0.4, 0.12 }, on = "skull", face = "right", uv = { 0.6, -0.55 }, sink = 0.06, color = "black", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.5, 0.12 }, on = "skull", face = "right", uv = { 0.14, -0.5 }, sink = 0.06, color = "white", mirror = true })
table.insert(add.Head, { "box", { 1.1, 0.18, 0.14 }, on = "skull", face = "right", uv = { -0.05, 0.5 }, sink = 0.07, color = "white", mirror = true })
table.insert(add.Head, { "box", { 0.32, 0.32, 0.12 }, on = "skull", face = "right", uv = { 0.4, 0.05 }, sink = 0.05, color = "eyering", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- short beak: deep at the base, the top curving down to the tip
table.insert(add.Head, { "box", { 0.34, 0.3, 0.42 }, on = "skull", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "black", mat = "smooth",
	taper = { 0.5, { 0.75, 0.35 }, axis = "-z" } })
-- brown cap
table.insert(add.Head, { "box", { 1.2, 1.2, 0.14 }, on = "skull", face = "top", uv = { 0, 0.05 }, sink = 0.07, color = "brown" })
-- plume: chain from the forehead (0, 0.55, -0.4) in skull space; piece centre = previous end + dir(a) * L / 2,
-- dir(a) = (y cos a, z sin a), a < 0 leans forward; each piece 0.1 longer than its link for overlap
-- (links scaled 1.2 from L = 0.5, 0.4, 0.5, 0.3 at a = -15, -70, -140, -180)
table.insert(add.Head, { "box", { 0.2, 0.72, 0.22 }, { 0, 0.84, -0.478 }, "black", rel = "skull", rot = { -15, 0, 0 }, mat = "smooth" })
table.insert(add.Head, { "box", { 0.26, 0.6, 0.3 }, { 0, 1.211, -0.78 }, "black", rel = "skull", rot = { -70, 0, 0 }, mat = "smooth",
	taper = { 0.8, 0.8, axis = "-y" } })
table.insert(add.Head, { "box", { 0.4, 0.72, 0.54 }, { 0, 1.065, -1.199 }, "black", rel = "skull", rot = { -140, 0, 0 }, mat = "smooth",
	taper = { 0.65, 0.55, axis = "-y" } })
table.insert(add.Head, { "box", { 0.38, 0.43, 0.52 }, { 0, 0.654, -1.391 }, "black", rel = "skull", rot = { -180, 0, 0 }, mat = "smooth",
	taper = { 0.55, 0.5, axis = "y" } })

-- short tail: dark tip
table.insert(add.Tail, { "box", { 0.5, 0.3, 0.16 }, on = "tail", face = "back", uv = { 0, -0.55 }, sink = 0.11, color = "scale" })

-- sturdy feet: three pointed claws forward, a short one back
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.14, 0.13, 0.28 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "toe", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.13, 0.12, 0.18 }, on = "foot", face = "back", uv = { 0, 0.15 }, sink = 0.05, color = "toe", mat = "smooth",
	taper = { 0.45, { 1, 0.4 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Quail",
	scale = 0.5,
	bevel = 0.12,
	palette = { base = "4C5E76", brown = "6E4A2E", wing = "7C6650", cream = "E6D4A8", scale = "5A3C22", white = "F4F2EC",
		black = "0E0E10", eyering = "F0EEE6", head = "5E564E", legs = "7A6E64", toe = "4A423C" },
	-- plump teardrop: leaning body, narrower toward the chest end, belly and back sloping in a little
	body = { w = 2.4, h = 2.6, d = 2.3, lean = 60, hipAt = 0.22, taper = { 0.84, { 0.86, 0.9 } } },
	leg = { len = 1.65, thick = 0.6, depth = 0.6, x = 0.6, knee = true, kneeAt = 0.55, shin = 0.55, footLen = 0.95, footH = 0.22,
		color = "brown", shinColor = "legs", foot = "legs",
		shape = { lean = 10, shinLean = 7, taper = 0.6, flare = 1.4, shinTaper = 0.85, footTaper = { 0.85, { 1, 0.6 } } } },
	neck = { len = 0.6, w = 1.15, d = 1.15, angle = 15, rise = 0.15, taper = 0.9 },
	head = { w = 1.35, h = 1.25, len = 1.35, fwd = 0.2, up = 0.2, color = "head" },
	tail = { len = 1.3, w = 1.0, t = 0.3, angle = 125, rise = 0.5, color = "wing", taper = 0.6 },
	add = add,
}
