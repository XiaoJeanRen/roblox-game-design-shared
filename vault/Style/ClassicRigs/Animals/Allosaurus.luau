-- Allosaurus (v1, 2026-11-27): Biped template. Big leaning predator: long low head with two small horns above the
-- eyes, three-fingered arms clearly longer than a T-rex's, long two-segment tail, tan with dark stripes across the
-- back and tail, pale belly.
local add = { Body = {}, Neck = {}, Head = {}, Jaw = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly
table.insert(add.Body, { "box", { 1.0, 3.0, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- dark stripes across the back (alternating sinks)
for i, v in { -0.7, -0.35, 0, 0.35, 0.7 } do
	table.insert(add.Body, { "box", { 1.5, 0.4, 0.12 + (i % 2) * 0.04 }, on = "body", face = "back", uv = { 0, v }, sink = 0.06 + (i % 2) * 0.02, color = "dark" })
end
for i, v in { -0.5, 0.1, 0.65 } do
	table.insert(add.Tail, { "box", { 0.95, 0.32, 0.12 + (i % 2) * 0.04 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.06 + (i % 2) * 0.02, color = "dark" })
end
for _, v in { -0.4, 0.4 } do
	table.insert(add.Tail2, { "box", { 0.5, 0.3, 0.12 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.06, color = "dark" })
end
table.insert(add.Neck, { "box", { 0.9, 0.3, 0.12 }, on = "neck", face = "back", uv = { 0, 0 }, sink = 0.06, color = "dark" })

-- two small horns just above the eyes, near the front of the skull top
table.insert(add.Head, { "box", { 0.28, 0.32, 0.4 }, on = "skull", face = "top", uv = { 0.6, 0.3 }, sink = 0.12, color = "horn", mat = "smooth", mirror = true })
-- low ridge between horns and nose
table.insert(add.Head, { "box", { 0.22, 0.9, 0.16 }, on = "skull", face = "top", uv = { 0.6, -0.35 }, sink = 0.07, color = "dark", mirror = true })

-- eyes under the horns, nostrils, teeth
table.insert(add.Head, { "box", { 0.34, 0.3, 0.08 }, on = "skull", face = "right", uv = { 0.3, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.13, 0.08 }, on = "muzzle", face = "front", uv = { 0.5, 0.5 }, color = "black", mat = "smooth", mirror = true })
for _, v in { 0.7, 0.1 } do
	table.insert(add.Head, { "box", { 0.11, 0.13, 0.22 }, on = "muzzle", face = "bottom", uv = { 0.7, v }, sink = 0.06, color = "white", mat = "smooth", mirror = true })
end
for _, v in { 0.6, 0.0, -0.5 } do
	table.insert(add.Jaw, { "box", { 0.1, 0.12, 0.16 }, on = "jaw", face = "top", uv = { 0.62, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
end

-- three fingers with claws on each hand
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Arm, { "box", { 0.1, 0.1, 0.24 }, on = "hand", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

-- toe claws
for _, u in { -0.45, 0, 0.45 } do
	table.insert(add.Shin, { "box", { 0.14, 0.14, 0.24 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Allosaurus",
	scale = 0.9,
	palette = { base = "7A5630", dark = "2E1C0C", belly = "D2BE94", horn = "E2D2AA", eye = "E8A020", black = "14120E",
		white = "FBFBF4", claw = "1E1A16" },
	body = { w = 1.8, h = 3.8, d = 1.9, lean = 72, hipAt = 0.25 },
	leg = { len = 3.0, thick = 0.75, depth = 0.95, out = 0.15, knee = true, kneeAt = 0.55, shin = 0.7, footLen = 1.5, footH = 0.35 },
	neck = { len = 1.3, w = 1.15, d = 1.2, angle = 38, rise = 0.3 },
	head = { w = 1.35, h = 1.25, len = 2.2, pitch = 2, up = 0.2, fwd = 0.35,
		muzzle = { w = 1.05, h = 0.75, len = 0.7, v = 0.2, sink = 0.3 },
		jaw = { w = 0.95, h = 0.4, len = 2.0, fwd = 0.3 } },
	arm = { len = 1.35, thick = 0.3, depth = 0.34, at = 0.84, angle = 30, hand = { size = 0.42 } },
	tail = { len = 3.2, w = 1.1, t = 1.1, angle = 82, rise = 0.2, seg2 = { len = 3.6, w = 0.66, t = 0.66, angle = 90 } },
	add = add,
}
