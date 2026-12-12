-- Dilophosaurus (v1, 2026-11-27): Biped template. Slim leaning hunter: two thin tall parallel crests along the top of
-- the head, long jaw with teeth and a notch near the snout tip, long two-segment tail, green with yellow markings.
local add = { Body = {}, Neck = {}, Head = {}, Jaw = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- yellow belly, yellow bars across the back, yellow spots on the sides
table.insert(add.Body, { "box", { 0.85, 2.8, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "yellow" })
for _, v in { -0.45, -0.05, 0.35, 0.7 } do
	table.insert(add.Body, { "box", { 0.9, 0.24, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07, color = "yellow" })
end
for _, p in { { -0.45, 0.4 }, { 0.15, 0.1 }, { -0.1, -0.35 }, { 0.4, -0.5 } } do
	table.insert(add.Body, { "box", { 0.32, 0.32, 0.14 }, on = "body", face = "right", uv = { p[1], p[2] }, sink = 0.06, color = "yellow", mirror = true })
end
for _, v in { -0.5, 0.0, 0.5 } do
	table.insert(add.Tail, { "box", { 0.7, 0.24, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07, color = "yellow" })
end
for _, v in { -0.5, 0.0, 0.5 } do
	table.insert(add.Tail2, { "box", { 0.4, 0.22, 0.14 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.07, color = "yellow" })
end
table.insert(add.Neck, { "box", { 0.5, 0.24, 0.14 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.07, color = "yellow" })

-- two thin tall parallel crests along the skull top, with a dark band near the top edge
for _, u in { -0.78, 0.78 } do
	table.insert(add.Head, { "box", { 0.1, 1.7, 0.75 }, on = "skull", face = "top", uv = { u, -0.05 }, sink = 0.05, color = "crest", name = u < 0 and "crestL" or "crestR" })
end
table.insert(add.Head, { "box", { 1.4, 0.16, 0.06 }, on = "crestR", face = "right", uv = { 0, 0.55 }, color = "dark", mat = "smooth" })
table.insert(add.Head, { "box", { 1.4, 0.16, 0.06 }, on = "crestL", face = "left", uv = { 0, 0.55 }, color = "dark", mat = "smooth" })

-- eyes, nostrils, the notch near the snout tip, upper teeth
table.insert(add.Head, { "box", { 0.34, 0.32, 0.08 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.24, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.08 }, on = "muzzle", face = "front", uv = { 0.5, 0.5 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.26, 0.08 }, on = "muzzle", face = "right", uv = { 0.5, -0.55 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
for _, v in { 0.85, 0.05, -0.3 } do
	table.insert(add.Head, { "box", { 0.11, 0.13, 0.22 }, on = "muzzle", face = "bottom", uv = { 0.72, v }, sink = 0.06, color = "white", mat = "smooth", mirror = true })
end
for _, v in { 0.55, 0.05, -0.4 } do
	table.insert(add.Jaw, { "box", { 0.1, 0.12, 0.16 }, on = "jaw", face = "top", uv = { 0.58, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
end

-- toe claws, three-fingered hands
for _, u in { -0.45, 0, 0.45 } do
	table.insert(add.Shin, { "box", { 0.13, 0.13, 0.2 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end
for _, u in { -0.5, 0.5 } do
	table.insert(add.Arm, { "box", { 0.09, 0.09, 0.3 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Dilophosaurus",
	scale = 0.85,
	palette = { base = "264216", dark = "16260E", yellow = "E2BC34", crest = "C24A26", eye = "F2D040", black = "14161C", white = "FBFBF4", claw = "1E1C18" },
	body = { w = 1.3, h = 3.4, d = 1.5, lean = 74, hipAt = 0.2 },
	leg = { len = 3.0, thick = 0.6, depth = 0.8, out = 0.15, knee = true, kneeAt = 0.55, shin = 0.7, footLen = 1.3, footH = 0.35 },
	neck = { len = 2.0, w = 0.75, d = 0.85, angle = 32, rise = 0.25 },
	head = { w = 0.86, h = 0.8, len = 2.0, pitch = 6, up = 0.2, fwd = 0.35,
		muzzle = { w = 0.66, h = 0.5, len = 1.3, v = 0.2, sink = 0.3 },
		jaw = { w = 0.56, h = 0.3, len = 2.5, fwd = 0.3 } },
	arm = { len = 1.5, thick = 0.32, at = 0.86, angle = 38, hand = { size = 0.4, color = "dark" } },
	tail = { len = 3.0, w = 0.9, t = 0.9, angle = 84, rise = 0.2, seg2 = { len = 3.4, w = 0.55, t = 0.56, angle = 90 } },
	add = add,
}
