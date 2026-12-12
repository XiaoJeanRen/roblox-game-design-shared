-- Carnotaurus (v1, 2026-11-27): Biped template. Lean level-backed meat-eater: short deep boxy head with two thick
-- pale horns sticking up and out above the eyes, absurdly tiny arms, long two-segment tail, red-brown with a pale
-- belly and two staggered rows of dark bumps down the back and tail.
local add = { Body = {}, Neck = {}, Head = {}, Jaw = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly
table.insert(add.Body, { "box", { 0.95, 2.9, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- dark bumps along the back: two staggered rows
for i, v in { -0.75, -0.45, -0.15, 0.15, 0.45, 0.75 } do
	local u = (i % 2 == 0) and 0.4 or -0.4
	table.insert(add.Body, { "box", { 0.3, 0.3, 0.3 }, on = "body", face = "back", uv = { u, v }, sink = 0.15, rot = { 45, 0, 0 }, color = "dark" })
end
for i, v in { -0.6, 0, 0.6 } do
	local u = (i % 2 == 0) and 0.4 or -0.4
	table.insert(add.Tail, { "box", { 0.26, 0.26, 0.26 }, on = "tail", face = "back", uv = { u, v }, sink = 0.13, rot = { 45, 0, 0 }, color = "dark" })
end
table.insert(add.Neck, { "box", { 0.28, 0.28, 0.28 }, on = "neck", face = "back", uv = { 0, 0 }, sink = 0.14, rot = { 45, 0, 0 }, color = "dark" })

-- two thick horns above the eyes, tilted outward
table.insert(add.Head, { "box", { 0.38, 0.4, 0.7 }, on = "skull", face = "top", uv = { 0.62, 0.0 }, sink = 0.2, rot = { 0, 0, -32 }, color = "horn", mat = "smooth" })
table.insert(add.Head, { "box", { 0.38, 0.4, 0.7 }, on = "skull", face = "top", uv = { -0.62, 0.0 }, sink = 0.2, rot = { 0, 0, 32 }, color = "horn", mat = "smooth" })

-- eyes under the horns, nostrils, teeth
table.insert(add.Head, { "box", { 0.34, 0.3, 0.08 }, on = "skull", face = "right", uv = { 0.15, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.13, 0.08 }, on = "muzzle", face = "front", uv = { 0.5, 0.5 }, color = "black", mat = "smooth", mirror = true })
for _, v in { 0.7, 0.0 } do
	table.insert(add.Head, { "box", { 0.11, 0.13, 0.22 }, on = "muzzle", face = "bottom", uv = { 0.7, v }, sink = 0.06, color = "white", mat = "smooth", mirror = true })
end
for _, v in { 0.6, 0.0, -0.5 } do
	table.insert(add.Jaw, { "box", { 0.1, 0.12, 0.16 }, on = "jaw", face = "top", uv = { 0.62, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
end

-- toe claws
for _, u in { -0.45, 0, 0.45 } do
	table.insert(add.Shin, { "box", { 0.14, 0.14, 0.22 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Carnotaurus",
	scale = 0.85,
	palette = { base = "723020", dark = "2E140C", belly = "D09A6C", horn = "E2D2AA", eye = "F2C030", black = "14120E",
		white = "FBFBF4", claw = "1E1A16" },
	body = { w = 1.6, h = 3.6, d = 1.7, lean = 80, hipAt = 0.25 },
	leg = { len = 3.1, thick = 0.7, depth = 0.9, out = 0.15, knee = true, kneeAt = 0.55, shin = 0.72, footLen = 1.4, footH = 0.35 },
	neck = { len = 1.3, w = 1.05, d = 1.15, angle = 42, rise = 0.3 },
	head = { w = 1.25, h = 1.35, len = 1.5, pitch = 4, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.0, h = 0.8, len = 0.6, v = 0.2, sink = 0.3 },
		jaw = { w = 0.9, h = 0.4, len = 1.5, fwd = 0.3 } },
	arm = { len = 0.55, thick = 0.24, depth = 0.26, at = 0.86, angle = 25, hand = { size = 0.34, color = "dark" } },
	tail = { len = 3.0, w = 1.0, t = 1.0, angle = 84, rise = 0.2, seg2 = { len = 3.6, w = 0.6, t = 0.6, angle = 92 } },
	add = add,
}
