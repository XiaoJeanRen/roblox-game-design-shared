-- Orangutan (shaped, 2026-11-28 rollout): Animals/Orangutan.luau with the shaping pass. Biped template, normal walk.
-- Joints and ends: big pear-shaped body, narrower at the shoulders, round pale belly; short legs in a slight crouch
-- (knee forward, ankle back), fitted shins, long wedge feet with toes; VERY long arms in two pieces (upper arm out
-- forward, forearm nearly straight down) with knuckles just off the ground; no tail.
-- Reads as itself: the shaggy orange-red hair hanging as tapered locks from the body sides, back and arms; the wide
-- dark cheek pads (flanges) framing a small bare face; the hair crown; the arms far longer than the legs.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {} }

-- cheek pads: one wide dark plate on the skull front, the small bare face on it
table.insert(add.Head, { "box", { 2.7, 1.7, 0.3 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "pad", name = "pads", bevel = 0.1 })
table.insert(add.Head, { "box", { 1.2, 1.3, 0.14 }, on = "pads", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "skin", name = "face" })
table.insert(add.Head, { "box", { 1.0, 0.18, 0.18 }, on = "face", face = "front", uv = { 0, 0.62 }, sink = 0.04, color = "pad", name = "brow" })
table.insert(add.Head, { "box", { 0.22, 0.22, 0.09 }, on = "face", face = "front", uv = { 0.4, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.8, 0.55, 0.3 }, on = "face", face = "front", uv = { 0, -0.5 }, sink = 0.05, color = "lip", mat = "smooth", name = "snout",
	taper = { 0.85, { 1, 0.8 }, axis = "-z" }, bevel = 0.06 })
table.insert(add.Head, { "box", { 0.12, 0.1, 0.09 }, on = "snout", face = "front", uv = { 0.3, 0.3 }, sink = 0.06, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.09, 0.09 }, on = "snout", face = "front", uv = { 0, -0.4 }, sink = 0.04, color = "black", mat = "smooth" })
-- shaggy hair crown: a low peaked cap
table.insert(add.Head, { "box", { 1.7, 1.5, 0.45 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.1, color = "hair2", taper = { 0.6, 0.6, axis = "y" } })

-- round belly: two stepped boxes
table.insert(add.Body, { "box", { 1.9, 1.8, 0.46 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "belly", name = "belly", bevel = 0.12 })
table.insert(add.Body, { "box", { 1.4, 1.2, 0.3 }, on = "belly", face = "front", uv = { 0, 0 }, sink = 0.05, color = "belly", bevel = 0.1 })
-- shaggy locks hanging down the body sides and back, narrowing to their tips
for i, s in { { 2.0, 0.3, -0.4 }, { 1.6, 0.3, -0.85 } } do
	table.insert(add.Body, { "box", { s[1], 0.8, s[2] }, on = "body", face = "right", uv = { 0.1, s[3] }, sink = 0.06 + 0.04 * i, color = "hair2", mirror = true,
		taper = { 1, 0.55, axis = "-y" } })
end
table.insert(add.Body, { "box", { 2.4, 1.1, 0.3 }, on = "body", face = "back", uv = { 0, -0.65 }, sink = 0.06, color = "hair2", taper = { 0.6, 1, axis = "-y" } })

-- long hair hanging behind the upper arm and the forearm, and a shoulder shag on the outside
table.insert(add.Arm, { "box", { 0.62, 1.5, 0.28 }, on = "arm", face = "back", uv = { 0, -0.1 }, sink = 0.1, color = "hair2", taper = { 0.4, 1, axis = "-y" } })
table.insert(add.Arm, { "box", { 0.56, 1.3, 0.26 }, on = "forearm", face = "back", uv = { 0, 0.1 }, sink = 0.1, color = "hair2", taper = { 0.4, 1, axis = "-y" } })
table.insert(add.Arm, { "box", { 0.8, 1.0, 0.22 }, on = "arm", face = "right", uv = { 0, 0.45 }, sink = 0.09, color = "hair2", taper = { 1, 0.5, axis = "-y" } })
-- knuckles
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Arm, { "box", { 0.2, 0.24, 0.14 }, on = "hand", face = "front", uv = { u, -0.45 }, sink = 0.05, color = "pad", mat = "smooth" })
end

-- toes
for _, u in { -0.5, 0.5 } do
	table.insert(add.Shin, { "box", { 0.24, 0.16, 0.18 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.05, color = "pad", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Orangutan",
	scale = 0.95,
	bevel = 0.14,
	palette = { base = "B4441A", hair2 = "862E10", belly = "D27A44", pad = "4E3E34", skin = "6E5444", lip = "8A6A58", black = "100C0A", white = "FFFFFF" },
	body = { w = 3.0, h = 2.8, d = 2.4, lean = 8, hipAt = 0.1, taper = { 0.9, 1 } },
	leg = { len = 1.1, thick = 0.9, depth = 0.95, out = 0.08, knee = true, kneeAt = 0.55, footLen = 1.4, footH = 0.34, foot = "skin",
		shape = { lean = -8, shinLean = -6, taper = 0.75, flare = 1.3, shinTaper = 0.82, shinFit = true, footTaper = { 0.88, { 1, 0.55 } } } },
	neck = { len = 0.5, w = 1.4, d = 1.4, angle = 8 },
	head = { w = 2.0, h = 1.8, len = 1.7, fwd = 0.25, up = 0.1 },
	arm = { len = 1.7, thick = 0.8, depth = 0.9, at = 0.85, angle = 25, sink = 0.25, taper = 0.88,
		elbow = { len = 1.63, angle = 15, thick = 0.92, taper = 0.88 }, hand = { size = 0.85, color = "skin" } },
	add = add,
}
