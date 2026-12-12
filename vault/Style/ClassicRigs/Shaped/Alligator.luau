-- Alligator (shaped, 2026-11-28 rollout): Animals/Alligator.luau with the shaping pass. Quadruped template, sprawling.
-- Reads as itself by: a broad U-shaped snout that barely narrows and ends in a rounded cap (Gharial: needle snout,
-- Crocodile: narrow pointed one); near-black heavy low body with three rows of raised scutes; few teeth showing
-- with a cream lower jaw; a thick tail in four pieces with a double row of spikes.
-- Joints and ends: thigh out sideways to an elbow beside the body, short lower leg straight down, flat foot with
-- three splayed tapered toes, each with a small dark hooked claw (2026-11-28 end pass); snout blunt with a nostril bump; eyes on raised brow bumps; tail thins to a point.
-- Gait: sprawl walk (QuadrupedS).
local add = { Body = {}, Head = {}, Tail = {}, ShinF = {}, ShinB = {} }

-- back: three rows of raised scutes, the centre row darker
for row = 0, 5 do
	local v = 0.78 - row * 0.3
	for _, u in { -0.55, 0, 0.55 } do
		table.insert(add.Body, { "box", { 0.5, 0.48, 0.2 }, on = "body", face = "top", uv = { u, v }, sink = 0.06, color = (u == 0) and "dark" or "scute" })
	end
end
-- cream belly edge along both sides
table.insert(add.Body, { "box", { 4.3, 0.3, 0.14 }, on = "body", face = "right", uv = { 0, -0.82 }, sink = 0.07, color = "belly", mirror = true })

-- head: cream lower jaw, rounded cap on the broad snout, a few teeth, nostril bump, eyes on brow bumps
table.insert(add.Head, { "box", { 1.55, 1.8, 0.26 }, on = "muzzle", face = "bottom", uv = { 0, -0.05 }, sink = 0.1, color = "belly", name = "jaw" })
table.insert(add.Head, { "box", { 1.2, 0.4, 0.3 }, on = "muzzle", face = "front", uv = { 0, -0.2 }, sink = 0.1, color = "base", name = "cap" })
for i, u in { 0.55, 0.15, -0.25, -0.6 } do
	table.insert(add.Head, { "box", { 0.16, (i % 2 == 1) and 0.3 or 0.22, 0.22 }, on = "muzzle", face = "right", uv = { u, -0.8 }, sink = 0.17, color = "white", mat = "smooth",
		taper = { 0.2, 0.3, axis = "-y" }, mirror = true })
end
table.insert(add.Head, { "box", { 0.3, 0.3, 0.2 }, on = "muzzle", face = "top", uv = { 0.28, 0.78 }, sink = 0.2, color = "dark", name = "nostril", mirror = true })
table.insert(add.Head, { "box", { 0.56, 0.66, 0.42 }, on = "skull", face = "top", uv = { 0.6, 0.15 }, sink = 0.08, color = "base", name = "brow", mirror = true })
table.insert(add.Head, { "box", { 0.4, 0.26, 0.08 }, on = "brow", face = "right", uv = { 0.1, 0 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", mirror = true })

-- tail: a double row of spikes on the two thick pieces that merges into one bigger centre row toward the tip
-- (a tail box's "back" face is its upper side); 2026-11-28 end pass: the tiny 0.2 spikes on the tip are gone
for i, name in { "tail", "tail2" } do
	local s = 0.44 - i * 0.06
	for _, v in { 0.45, -0.35 } do
		table.insert(add.Tail, { "box", { s, s * 1.2, s * 1.3 }, on = name, face = "back", uv = { 0.5, v }, sink = 0.1, color = "dark", taper = { 0.25, 0.25, axis = "z" }, mirror = true })
	end
end
for _, c in { { "tail3", 0.34 }, { "tail4", 0.28 } } do
	local s = c[2]
	table.insert(add.Tail, { "box", { s, s * 1.5, s * 1.3 }, on = c[1], face = "back", uv = { 0, 0.05 }, sink = 0.1, color = "dark", taper = { 0.25, 0.25, axis = "z" } })
end

-- feet (2026-11-28 end pass, crocodile ref): each flat foot splits into three short splayed toes in the foot colour,
-- tapered to the tip and sloping down; a small near-black hooked claw grows out of every toe tip.
-- rel = "hoof": hoof local frame (front = -z); the toe's base sits inside the hoof's lower front.
local function foot(bone, hw, hd, tw, th, tl)
	for i, c in { { -1, 20 }, { 0, 0 }, { 1, -20 } } do
		local a = math.rad(c[2])
		local bx, bz = c[1] * hw * 0.29, -hd / 2 + 0.14
		local cx, cz = bx - math.sin(a) * tl / 2, bz - math.cos(a) * tl / 2
		local y = -0.15 + th / 2 + 0.03
		table.insert(add[bone], { "box", { tw, th, tl }, { cx, y, cz }, "hoof", rel = "hoof", rot = { 0, c[2], 0 }, name = "toe" .. i,
			taper = { 0.55, { 1, 0.45 }, axis = "-z" } })
		table.insert(add[bone], { "box", { tw * 0.38, th * 0.5, 0.2 }, { 0, -th * 0.14, -tl / 2 }, "claw", rel = "toe" .. i, rot = { -15, 0, 0 },
			mat = "smooth", taper = { 0.3, { 1, 0.25 }, axis = "-z" } })
	end
end
foot("ShinF", 1.05, 1.11, 0.3, 0.2, 0.5)
foot("ShinB", 1.23, 1.29, 0.34, 0.22, 0.56)

return {
	archetype = "Quadruped",
	name = "Alligator",
	scale = 0.9,
	bevel = 0.14,
	palette = { base = "2C3518", dark = "151B0C", scute = "38421F", belly = "B8B08A", black = "101010", white = "FFFFFF", eye = "C8D25A", claw = "171A10", hoof = "3A4622" },
	body = { len = 4.6, w = 2.5, h = 1.1 },
	leg = { len = 0.62, thick = 0.8, depth = 0.85, hoofH = 0.3, out = 0.3, inset = 0.45, knee = true, kneeAt = 0.74,
		shape = { taper = 0.75, flare = 1.25, shoulder = 0.5, splay = 42, shinTaper = 1.15, hoofSlope = 0.6 },
		hind = { thick = 1.15, depth = 1.2, lean = 0, hock = 0 } },
	neck = { len = 1.1, w = 1.85, d = 0.95, angle = 88, at = -0.02, taper = 0.95 },
	head = { w = 2.0, h = 0.95, len = 1.3, pitch = 0, up = 0, fwd = 0.42,
		muzzle = { w = 1.75, h = 0.6, len = 2.0, v = -0.25, sink = 0.1, taper = { 0.88, { 1, 0.75 } } } },
	tail = { len = 4.4, thick = 1.1, angle = 96, at = -0.05, segments = 4, curve = 3, taper = 0.22 },
	add = add,
}
