-- Baboon (v1, 2026-11-27): Biped template. Hamadryas-style baboon leaning forward on long arms: olive-brown body,
-- heavy pale mane cape over the shoulders, long dog-like grey muzzle with bare pink-red ridges on its sides, small
-- close-set eyes under a brow, tail that rises from the rump and then drops.
local add = { Head = {}, Body = {}, Neck = {}, Leg = {}, Arm = {}, Tail2 = {} }

-- mane cape: wrap box over the chest end of the body, plus fringe triangles along its lower edge
table.insert(add.Body, { "box", { 2.5, 1.4, 2.3 }, { 0, 0.85, 0 }, "mane", rel = "body", name = "cape" })
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Body, { "box", { 0.18, 0.55, 0.55 }, on = "cape", face = "right", uv = { u, -0.95 }, sink = 0.05, rot = { 45, 0, 0 }, color = "mane", mirror = true })
end
-- mane ruff on the neck
table.insert(add.Neck, { "box", { 1.5, 0.7, 1.5 }, { 0, -0.05, 0 }, "mane", rel = "neck" })

-- face: brow, eyes, long grey muzzle with red ridges and dark nose
table.insert(add.Head, { "box", { 1.5, 0.26, 0.2 }, on = "skull", face = "front", uv = { 0, 0.62 }, sink = 0.05, color = "dark", name = "brow" })
table.insert(add.Head, { "box", { 0.34, 0.3, 0.09 }, on = "skull", face = "front", uv = { 0.3, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.14, 0.06 }, on = "eye", face = "front", uv = { -0.2, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.1, 0.3, 0.14 }, on = "muzzle", face = "right", uv = { 0.1, 0.25 }, sink = 0.07, color = "skin", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.9, 0.18, 0.12 }, on = "muzzle", face = "right", uv = { 0.15, -0.3 }, sink = 0.05, color = "skin", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.7, 0.4, 0.09 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 0.6, 0.09, 0.09 }, on = "muzzle", face = "front", uv = { 0, -0.55 }, color = "black", mat = "smooth" })
-- small ears hidden in the mane
table.insert(add.Head, { "box", { 0.3, 0.4, 0.18 }, on = "skull", face = "right", uv = { -0.3, 0.2 }, sink = 0.05, color = "dark", mirror = true })

-- dark hands and feet toes
for _, u in { -0.45, 0.45 } do
	table.insert(add.Leg, { "box", { 0.22, 0.14, 0.16 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "dark", mat = "smooth" })
end

-- dark tail tuft
table.insert(add.Tail2, { "box", { 0.5, 0.6, 0.5 }, on = "tail2", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "dark" })

return {
	archetype = "Biped",
	name = "Baboon",
	scale = 0.9,
	palette = { base = "4A4028", mane = "6E6852", dark = "2E2A22", muzzle = "4E4844", skin = "C8584E", eye = "C8903A", black = "141210" },
	body = { w = 2.2, h = 3.0, d = 2.0, lean = 45, hipAt = 0.2 },
	leg = { len = 2.0, thick = 0.8, depth = 0.85, footLen = 1.3, footH = 0.3, foot = "dark" },
	neck = { len = 0.9, w = 1.2, d = 1.2, angle = 55, rise = 0.3 },
	head = { w = 1.6, h = 1.5, len = 1.5, pitch = 10, fwd = 0.25, up = 0.15,
		muzzle = { w = 1.0, h = 0.85, len = 1.7, v = -0.3, sink = 0.25, color = "muzzle" } },
	arm = { len = 3.3, thick = 0.7, depth = 0.75, at = 0.85, angle = 10, hand = { size = 0.8, color = "dark" } },
	tail = { len = 1.6, w = 0.4, t = 0.4, angle = 145, rise = 0.6,
		seg2 = { len = 1.8, w = 0.36, t = 0.36, angle = 40 } },
	add = add,
}
