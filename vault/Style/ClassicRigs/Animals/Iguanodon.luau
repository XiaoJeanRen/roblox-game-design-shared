-- Iguanodon (v1, 2026-11-27): Biped template. Heavy leaning plant-eater: long horse-like head angled down with a smooth
-- beak, big smooth pale thumb spike on each hand, thick tail, grey-green with a pale belly and dark back bands.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly, dark bands across the back
table.insert(add.Body, { "box", { 1.6, 3.6, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
for _, v in { -0.45, -0.05, 0.35 } do
	table.insert(add.Body, { "box", { 1.8, 0.4, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07, color = "dark" })
end
for _, v in { -0.5, 0.0, 0.5 } do
	table.insert(add.Tail, { "box", { 1.2, 0.36, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07, color = "dark" })
end
for _, v in { -0.4, 0.3 } do
	table.insert(add.Tail2, { "box", { 0.7, 0.3, 0.14 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.07, color = "dark" })
end
table.insert(add.Neck, { "box", { 0.9, 0.34, 0.14 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.07, color = "dark" })

-- long head: smooth beak on the front, nasal bump, eyes, nostrils, mouth line
table.insert(add.Head, { "box", { 0.95, 0.75, 0.55 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.7, 1.2, 0.2 }, on = "skull", face = "top", uv = { 0, 0.45 }, sink = 0.05, color = "base" })
table.insert(add.Head, { "box", { 0.36, 0.34, 0.08 }, on = "skull", face = "right", uv = { -0.45, 0.3 }, color = "white", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.3, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.12, 0.08 }, on = "skull", face = "front", uv = { 0.5, 0.45 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.3, 0.08, 0.09 }, on = "skull", face = "right", uv = { 0.35, -0.55 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- thumb spike on each hand (smooth, pale), pointing forward and up
table.insert(add.Arm, { "box", { 0.3, 0.3, 0.6 }, on = "hand", face = "front", uv = { 0, 0.2 }, sink = 0.15, rot = { 25, 0, 0 }, color = "spike", mat = "smooth", name = "thumb" })
table.insert(add.Arm, { "box", { 0.18, 0.18, 0.3 }, on = "thumb", face = "front", uv = { 0, 0 }, sink = 0.05, color = "spike", mat = "smooth" })
-- toe claws
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Shin, { "box", { 0.2, 0.16, 0.2 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Iguanodon",
	scale = 0.82,
	palette = { base = "4A4E36", dark = "22261A", belly = "D2C8A0", beak = "5E5444", spike = "EAE2C8", white = "F4F0E0", black = "14161C", claw = "2A261E" },
	body = { w = 2.4, h = 4.2, d = 2.6, lean = 65, hipAt = 0.2 },
	leg = { len = 2.8, thick = 1.05, depth = 1.2, out = 0.15, knee = true, kneeAt = 0.5, shin = 0.78, footLen = 1.6, footH = 0.4 },
	neck = { len = 2.3, w = 1.1, d = 1.2, angle = 34, rise = 0.3 },
	head = { w = 1.2, h = 1.15, len = 2.6, pitch = 12, fwd = 0.35, up = 0.2 },
	arm = { len = 2.0, thick = 0.6, depth = 0.65, at = 0.85, angle = 25, hand = { size = 0.72 } },
	tail = { len = 3.4, w = 1.6, t = 1.6, angle = 80, rise = 0.2, seg2 = { len = 3.0, w = 1.0, t = 1.0, angle = 88 } },
	add = add,
}
