-- Mandrill (v1, 2026-11-27): Biped template. Stocky forward-leaning monkey with olive-brown fur and no mane, the
-- famous face: long dark muzzle with a bright red stripe down its top ending in a red nose, ridged blue cheek
-- panels on both sides, a yellow beard under the chin, amber eyes under a heavy brow, short stub tail.
local add = { Head = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- muzzle: red stripe on top, red nose on the front, blue ridged cheeks
table.insert(add.Head, { "box", { 0.34, 1.3, 0.14 }, on = "muzzle", face = "top", uv = { 0, 0.05 }, sink = 0.07, color = "red", mat = "smooth" })
table.insert(add.Head, { "box", { 0.5, 0.3, 0.1 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "red", mat = "smooth" })
table.insert(add.Head, { "box", { 0.5, 0.1, 0.09 }, on = "muzzle", face = "front", uv = { 0, -0.5 }, sink = 0.04, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 1.25, 0.7, 0.12 }, on = "muzzle", face = "right", uv = { 0.05, 0.1 }, sink = 0.06, color = "blue", mat = "smooth", name = "cheek", mirror = true })
for _, v in { -0.55, 0, 0.55 } do
	table.insert(add.Head, { "box", { 1.1, 0.12, 0.12 }, on = "cheek", face = "right", uv = { 0, v }, sink = 0.04, color = "blue2", mat = "smooth", mirror = true })
end
-- yellow beard under the chin
table.insert(add.Head, { "box", { 1.42, 0.9, 0.6 }, on = "skull", face = "bottom", uv = { 0, 0.55 }, sink = 0.15, color = "beard", name = "beard" })
table.insert(add.Head, { "box", { 0.8, 0.5, 0.35 }, on = "beard", face = "bottom", uv = { 0, 0.2 }, sink = 0.08, color = "beard" })

-- heavy brow, amber eyes
table.insert(add.Head, { "box", { 1.62, 0.26, 0.22 }, on = "skull", face = "front", uv = { 0, 0.66 }, sink = 0.05, color = "dark", name = "brow" })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.09 }, on = "skull", face = "front", uv = { 0.75, 0.38 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.14, 0.06 }, on = "eye", face = "front", uv = { -0.2, 0 }, color = "black", mat = "smooth", mirror = true })
-- small ears and a pointed crown tuft
table.insert(add.Head, { "box", { 0.28, 0.36, 0.16 }, on = "skull", face = "right", uv = { -0.3, 0.25 }, sink = 0.05, color = "dark", mirror = true })
table.insert(add.Head, { "box", { 0.6, 0.6, 0.6 }, on = "skull", face = "top", uv = { 0, -0.3 }, sink = 0.3, rot = { 0, 0, 45 }, color = "base" })

-- pale chest fur, dark hands and toes
table.insert(add.Body, { "box", { 1.4, 1.6, 0.14 }, on = "body", face = "front", uv = { 0, 0.15 }, sink = 0.07, color = "belly" })
for _, u in { -0.45, 0.45 } do
	table.insert(add.Leg, { "box", { 0.22, 0.14, 0.16 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Mandrill",
	scale = 0.85,
	palette = { base = "4C4228", belly = "84785A", dark = "2E2A20", muzzle = "302C2A", red = "D82828", blue = "3E6EC8",
		blue2 = "5A8EE6", beard = "D8B038", eye = "D89A30", black = "121210" },
	body = { w = 2.4, h = 2.6, d = 2.2, lean = 50, hipAt = 0.2 },
	leg = { len = 1.8, thick = 0.85, depth = 0.9, footLen = 1.2, footH = 0.3, foot = "dark" },
	neck = { len = 0.8, w = 1.3, d = 1.3, angle = 50, rise = 0.25 },
	head = { w = 1.8, h = 1.6, len = 1.5, pitch = 5, fwd = 0.25, up = 0.15,
		muzzle = { w = 1.1, h = 0.95, len = 1.5, v = -0.25, sink = 0.25, color = "muzzle" } },
	arm = { len = 2.6, thick = 0.75, depth = 0.8, at = 0.85, angle = 12, hand = { size = 0.85, color = "dark" } },
	tail = { len = 0.8, w = 0.35, t = 0.35, angle = 125, rise = 0.5 },
	add = add,
}
