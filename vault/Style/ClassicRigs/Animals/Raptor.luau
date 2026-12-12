-- Raptor (v1, 2026-11-27): Biped template. Velociraptor: slim leaning green-brown body with dark back stripes,
-- long stiff two-part tail, long narrow head with jaw and teeth, long clawed arms, big sickle claw on each foot,
-- small feather crest. Much slimmer than the T-rex.
local add = { Body = {}, Neck = {}, Head = {}, Jaw = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly panel
table.insert(add.Body, { "box", { 0.9, 2.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- dark stripes across the back and down the sides
for _, v in { -0.4, -0.02, 0.32, 0.64 } do
	table.insert(add.Body, { "box", { 1.0, 0.28, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07, color = "dark" })
	table.insert(add.Body, { "box", { 0.9, 0.28, 0.14 }, on = "body", face = "right", uv = { -0.35, v }, sink = 0.06, color = "dark", mirror = true })
end
for _, v in { -0.5, 0.0, 0.5 } do
	table.insert(add.Tail, { "box", { 0.75, 0.28, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07, color = "dark" })
end
for _, v in { -0.4, 0.3 } do
	table.insert(add.Tail2, { "box", { 0.45, 0.26, 0.14 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.07, color = "dark" })
end
-- feather crest along the neck back
for _, v in { -0.3, 0.35 } do
	table.insert(add.Neck, { "box", { 0.22, 0.5, 0.5 }, on = "neck", face = "back", uv = { 0, v }, sink = 0.25, rot = { 45, 0, 0 }, color = "crest" })
end

-- head: eyes, brow, nostrils, upper teeth
table.insert(add.Head, { "box", { 0.36, 0.34, 0.08 }, on = "skull", face = "right", uv = { 0.15, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.26, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.7, 0.18 }, on = "skull", face = "top", uv = { 0.55, 0.2 }, sink = 0.06, color = "dark", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.08 }, on = "muzzle", face = "front", uv = { 0.5, 0.5 }, color = "black", mat = "smooth", mirror = true })
for _, v in { 0.7, 0.2, -0.3 } do
	table.insert(add.Head, { "box", { 0.12, 0.14, 0.22 }, on = "muzzle", face = "bottom", uv = { 0.75, v }, sink = 0.06, color = "white", mat = "smooth", mirror = true })
end
-- lower teeth on the jaw
for _, v in { 0.6, 0.1 } do
	table.insert(add.Jaw, { "box", { 0.1, 0.12, 0.16 }, on = "jaw", face = "top", uv = { 0.7, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
end

-- sickle claw raised on the foot, small toe claws in front
table.insert(add.Shin, { "box", { 0.18, 0.26, 0.75 }, on = "foot", face = "top", uv = { 0, 0.2 }, sink = 0.14, rot = { -35, 0, 0 }, color = "claw", mat = "smooth" })
for _, u in { -0.45, 0.45 } do
	table.insert(add.Shin, { "box", { 0.14, 0.14, 0.22 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

-- three-fingered claws on the hands
for _, u in { -0.5, 0.5 } do
	table.insert(add.Arm, { "box", { 0.09, 0.09, 0.32 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Raptor",
	scale = 0.9,
	palette = { base = "5C5230", dark = "2A2416", belly = "D6CC9C", crest = "8C3A22", eye = "F2C230", black = "14161C", white = "FBFBF4", claw = "1E1C18" },
	body = { w = 1.4, h = 3.2, d = 1.6, lean = 72, hipAt = 0.22 },
	leg = { len = 2.9, thick = 0.6, depth = 0.8, out = 0.15, knee = true, kneeAt = 0.55, shin = 0.7, footLen = 1.3, footH = 0.35 },
	neck = { len = 1.7, w = 0.8, d = 0.9, angle = 35, rise = 0.25 },
	head = { w = 0.9, h = 0.8, len = 2.2, pitch = 6, up = 0.2, fwd = 0.35,
		muzzle = { w = 0.7, h = 0.5, len = 1.3, v = 0.25, sink = 0.3 },
		jaw = { w = 0.6, h = 0.3, len = 2.6, fwd = 0.35 } },
	arm = { len = 1.7, thick = 0.36, at = 0.85, angle = 40, hand = { size = 0.42, color = "dark" } },
	tail = { len = 3.0, w = 1.0, t = 1.0, angle = 82, rise = 0.2, seg2 = { len = 3.2, w = 0.6, t = 0.62, angle = 88 } },
	add = add,
}
