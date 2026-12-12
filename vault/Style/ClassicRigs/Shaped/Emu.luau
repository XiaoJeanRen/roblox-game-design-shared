-- Emu (shaped pilot, 2026-11-27): Animals/Emu.luau with the shaping pass. Biped template.
-- Species notes: shaggy grey-brown haystack body in stepped wrap layers hanging lower toward the belly, with
-- pointed shaggy tufts hanging down; long bare blue-grey neck as a chain that thins and bends forward to a small
-- dark head with a flat smooth beak narrowing to the tip; thick strong bird legs (knee back, fitted shank angled
-- forward and thinning to the ankle) on wedge feet with three big toes ending in short claws.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Tail = {} }

-- haystack layers: wrap boxes around the body, each lower and wider than the last (body front = belly, faces down)
table.insert(add.Body, { "box", { 2.9, 4.0, 1.9 }, { 0, -0.1, -0.3 }, "dark", rel = "body", name = "layer1", taper = { 0.85, { 1, 0.7 } } })
table.insert(add.Body, { "box", { 3.2, 3.9, 1.0 }, { 0, -0.35, -1.0 }, "mid", rel = "body", name = "layer2" })
-- pointed shaggy tufts hanging under the lowest layer and along its sides
for _, p in { { -0.6, 0.55 }, { 0, 0.2 }, { 0.6, 0.55 }, { -0.6, -0.4 }, { 0.6, -0.4 }, { 0, -0.75 } } do
	table.insert(add.Body, { "box", { 0.5, 0.5, 0.55 }, on = "layer2", face = "front", uv = { p[1], p[2] }, sink = 0.12, color = "dark",
		taper = { 0.35, 0.35, axis = "-z" } })
end
for _, v in { -0.6, 0, 0.6 } do
	table.insert(add.Body, { "box", { 0.5, 0.45, 0.4 }, on = "layer2", face = "right", uv = { -0.75, v }, sink = 0.1, color = "dark", mirror = true,
		taper = { 0.4, 0.4, axis = "x" } })
end
-- shaggy feathered collar where the neck leaves the body
table.insert(add.Neck, { "box", { 1.0, 0.8, 1.0 }, { 0, -0.6, 0 }, "mid", rel = "neck", taper = { 0.75, 0.75 } })

-- small head: flat smooth beak narrowing to the tip, eyes, crown tuft
table.insert(add.Head, { "box", { 0.55, 0.3, 0.65 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.6, { 1, 0.6 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.08 }, on = "skull", face = "right", uv = { 0.15, 0.25 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.15, 0.06 }, on = "eye", face = "right", uv = { 0.2, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.4, 0.32, 0.2 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.08, color = "base" })

-- three big toes ending in short claws (toes and claws held off the ground at the toe end)
for _, u in { -0.62, 0, 0.62 } do
	local nm = "toe" .. tostring(u)
	table.insert(add.Shin, { "box", { 0.22, 0.18, 0.45 }, on = "foot", face = "front", uv = { u, 0 }, sink = 0.06, color = "leg", name = nm,
		taper = { 0.8, { 1, 0.7 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.15, 0.12, 0.16 }, on = nm, face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Emu",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "8C7860", mid = "6A5640", dark = "3E3024", light = "8C7860", neck = "56606C", head = "343A44", beak = "2A2A2E", eye = "B8702A", black = "141210", leg = "6A645C", claw = "2A2622" },
	body = { w = 2.6, h = 4.0, d = 2.2, lean = 80, hipAt = 0.4, taper = { 0.85, { 1, 0.75 } } },
	leg = { len = 3.8, thick = 0.85, depth = 0.95, out = 0.1, knee = true, kneeAt = 0.5, shin = 0.65, footLen = 1.4, footH = 0.38, color = "leg",
		shape = { lean = 14, shinLean = 10, taper = 0.55, flare = 1.6, shinTaper = 0.7, shinFit = true, footTaper = { 0.8, { 1, 0.6 } } } },
	neck = { len = 3.1, w = 0.64, d = 0.66, angle = 12, rise = 0.3, color = "neck", taper = 0.72, angles = { 28, 8, -10 } },
	head = { w = 0.85, h = 0.8, len = 1.05, fwd = 0.25, up = 0.05, color = "head" },
	tail = { len = 1.0, w = 1.5, t = 0.5, angle = 125, rise = 0.5, color = "light", taper = 0.75 },
	add = add,
}
