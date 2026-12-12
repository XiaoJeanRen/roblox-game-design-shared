-- Cassowary (shaped, 2026-11-28 rollout): Animals/Cassowary.luau with the shaping pass. Biped template.
-- Reads as itself by: a tall brown horn casque on the crown (narrowing to the top, no other bird in the batch has
-- one); a bright blue bare neck (chain bending forward) with a red nape and two red wattles hanging from the throat;
-- a heavy, low, shaggy black haystack body; thick grey legs ending in a long dagger claw on the inner toe.
-- Joints and ends: thick bird legs (shaggy thigh, knee back, fitted grey shank angled forward and thinning), wedge
-- feet, three toes with short claws plus the dagger; smooth black beak narrowing to the tip; a hanging rump tuft.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Tail = {} }

-- shaggy haystack: wrap layers hanging lower toward the belly (body front = belly, faces down)
table.insert(add.Body, { "box", { 3.5, 4.0, 2.6 }, { 0, -0.1, -0.45 }, "shag", rel = "body", name = "layer1", taper = { 0.85, { 1, 0.7 } } })
table.insert(add.Body, { "box", { 3.8, 3.8, 1.3 }, { 0, -0.35, -1.35 }, "tuft", rel = "body", name = "layer2" })
for _, p in { { -0.65, 0.55 }, { 0, 0.2 }, { 0.65, 0.55 }, { -0.65, -0.4 }, { 0.65, -0.4 }, { 0, -0.75 } } do
	table.insert(add.Body, { "box", { 0.55, 0.55, 0.6 }, on = "layer2", face = "front", uv = { p[1], p[2] }, sink = 0.12, color = "shag",
		taper = { 0.35, 0.35, axis = "-z" } })
end
for _, v in { -0.6, 0, 0.6 } do
	table.insert(add.Body, { "box", { 0.55, 0.5, 0.45 }, on = "layer2", face = "right", uv = { -0.75, v }, sink = 0.1, color = "shag", mirror = true,
		taper = { 0.4, 0.4, axis = "x" } })
end

-- red nape and two red wattles hanging from the throat (top neck piece; its -y runs down the neck)
table.insert(add.Neck, { "box", { 0.62, 0.9, 0.14 }, on = "neck3", face = "back", uv = { 0, 0.2 }, sink = 0.09, color = "red" })
table.insert(add.Neck, { "box", { 0.66, 0.9, 0.14 }, on = "neck2", face = "back", uv = { 0, 0.3 }, sink = 0.09, color = "purple" })
table.insert(add.Neck, { "box", { 0.26, 0.95, 0.3 }, on = "neck3", face = "front", uv = { 0.4, 0.35 }, sink = 0.12, color = "red", mat = "smooth", mirror = true,
	taper = { 0.7, 0.75, axis = "-y" } })

-- head: smooth black beak narrowing to the tip, amber eye, the casque
table.insert(add.Head, { "box", { 0.55, 0.42, 0.9 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "black", mat = "smooth", name = "beak",
	taper = { 0.55, { 1, 0.55 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.2, 0.15 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.17, 0.17, 0.08 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", mirror = true })
-- casque: on a top face size = { width, forward depth, height }; narrows to the top and leans a little back
table.insert(add.Head, { "box", { 0.55, 1.0, 1.25 }, on = "skull", face = "top", uv = { 0, 0.15 }, sink = 0.12, color = "casque", mat = "smooth", name = "casque",
	taper = { 0.55, 0.6, axis = "y" } })

-- three toes with short claws; the inner toe carries the long dagger claw (held off the ground)
for _, c in { { -0.62, 0.62, 0.42 }, { 0, 0.45, 0.2 }, { 0.62, 0.42, 0.18 } } do
	local nm = "toe" .. tostring(c[1])
	table.insert(add.Shin, { "box", { 0.24, 0.2, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "legs", name = nm,
		taper = { 0.8, { 1, 0.7 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.16, 0.14, c[3] }, on = nm, face = "front", uv = { 0, 0.15 }, sink = 0.04, color = "black", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Cassowary",
	scale = 1,
	bevel = 0.14,
	palette = { base = "161416", shag = "2A2624", blue = "2C6CD0", red = "D8221E", purple = "5A3C9A", casque = "8A5A2C", black = "0C0C0E",
		eye = "D89A2A", legs = "5E5650", tuft = "443A34" },
	body = { w = 3.2, h = 4.0, d = 3.2, lean = 72, hipAt = 0.35, taper = { 0.85, { 1, 0.75 } } },
	leg = { len = 4.0, thick = 0.95, depth = 1.0, out = 0.1, knee = true, kneeAt = 0.5, shin = 0.7, footLen = 1.5, footH = 0.4, color = "shag",
		shinColor = "legs", foot = "legs",
		shape = { lean = 14, shinLean = 10, taper = 0.55, flare = 1.6, shinTaper = 0.7, shinFit = true, footTaper = { 0.8, { 1, 0.6 } } } },
	neck = { len = 3.0, w = 0.8, d = 0.82, angle = 8, rise = 0.3, color = "blue", taper = 0.78, angles = { 24, 6, -8 } },
	head = { w = 1.05, h = 0.95, len = 1.35, fwd = 0.25, up = 0.05, color = "blue" },
	tail = { len = 1.8, w = 2.2, t = 0.9, angle = 40, rise = 0.2, color = "tuft", taper = 0.6 },
	add = add,
}
