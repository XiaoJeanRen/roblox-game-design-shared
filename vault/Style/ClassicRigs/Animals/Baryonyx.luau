-- Baryonyx (v1, 2026-11-27): Biped template. Leaning fish-eating dinosaur: long narrow crocodile-like snout with a
-- rosette at the tip and many small teeth, strong arms each with one huge curved thumb claw, a low ridge of small
-- plates along the back, long two-segment tail, olive-brown with a pale belly and dark back stripes.
local add = { Body = {}, Neck = {}, Head = {}, Jaw = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly, dark bars across the back, low ridge of plates (staggered heights)
table.insert(add.Body, { "box", { 0.9, 2.8, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
for i, v in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(add.Body, { "box", { 0.3, 0.36, (i % 2 == 0) and 0.5 or 0.38 }, on = "body", face = "back", uv = { 0, v }, sink = 0.06, color = "ridge" })
end
for _, p in { { -0.4, 0.35 }, { 0.2, 0.0 }, { -0.15, -0.45 } } do
	table.insert(add.Body, { "box", { 0.5, 0.18, 0.12 }, on = "body", face = "right", uv = { p[1], p[2] }, sink = 0.05, color = "dark", mirror = true })
end
for i, v in { -0.5, 0.0, 0.5 } do
	table.insert(add.Tail, { "box", { 0.26, 0.32, (i % 2 == 0) and 0.42 or 0.32 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.06, color = "ridge" })
end
table.insert(add.Neck, { "box", { 0.26, 0.32, 0.24 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.06, color = "ridge" })

-- eyes, nostrils, rosette at the snout tip, rows of small teeth
table.insert(add.Head, { "box", { 0.3, 0.28, 0.08 }, on = "skull", face = "right", uv = { 0.1, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.08 }, on = "muzzle", face = "top", uv = { 0.4, 0.75 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
for _, v in { 0.85, 0.45, 0.05, -0.35 } do
	table.insert(add.Head, { "box", { 0.09, 0.1, 0.18 }, on = "muzzle", face = "bottom", uv = { 0.7, v }, sink = 0.05, color = "white", mat = "smooth", mirror = true })
end
for _, v in { 0.7, 0.3, -0.1 } do
	table.insert(add.Jaw, { "box", { 0.08, 0.1, 0.14 }, on = "jaw", face = "top", uv = { 0.55, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
end

-- toe claws; one huge curved thumb claw per hand (two angled boxes) plus two small fingers
for _, u in { -0.45, 0, 0.45 } do
	table.insert(add.Shin, { "box", { 0.13, 0.13, 0.2 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end
table.insert(add.Arm, { "box", { 0.2, 0.22, 0.8 }, on = "hand", face = "bottom", uv = { -0.4, 0.4 }, sink = 0.05, color = "claw", mat = "smooth", name = "thumb" })
table.insert(add.Arm, { "box", { 0.17, 0.55, 0.18 }, { 0, -0.15, 0.45 }, "claw", rel = "thumb", rot = { -30, 0, 0 }, mat = "smooth" })
table.insert(add.Arm, { "box", { 0.08, 0.08, 0.22 }, on = "hand", face = "bottom", uv = { 0.5, 0.2 }, sink = 0.04, color = "claw", mat = "smooth" })

return {
	archetype = "Biped",
	name = "Baryonyx",
	scale = 0.75,
	palette = { base = "3E3820", dark = "2E2818", belly = "C4B48A", ridge = "6A3A22", eye = "E8C040", black = "14161C", white = "FBFBF4", claw = "1A1814", hand = "3A3220" },
	body = { w = 1.5, h = 3.6, d = 1.7, lean = 76, hipAt = 0.2 },
	leg = { len = 2.8, thick = 0.7, depth = 0.9, out = 0.15, knee = true, kneeAt = 0.55, shin = 0.7, footLen = 1.3, footH = 0.35 },
	neck = { len = 1.6, w = 0.85, d = 0.95, angle = 25, rise = 0.25 },
	head = { w = 0.8, h = 0.75, len = 1.6, pitch = 4, up = 0.2, fwd = 0.35,
		muzzle = { w = 0.5, h = 0.42, len = 2.0, v = 0.1, sink = 0.3 },
		jaw = { w = 0.42, h = 0.26, len = 3.0, fwd = 0.3 } },
	arm = { len = 1.7, thick = 0.48, at = 0.84, angle = 35, hand = { size = 0.5, color = "hand" } },
	tail = { len = 2.8, w = 1.0, t = 1.0, angle = 84, rise = 0.2, seg2 = { len = 3.0, w = 0.6, t = 0.6, angle = 90 } },
	add = add,
}
