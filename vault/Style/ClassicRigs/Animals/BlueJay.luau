-- BlueJay (v1, 2026-11-27): Biped template. Blue jay: bright blue back, head and pointed crest swept back and up,
-- white face, throat and belly, a black necklace ring round the white neck and a black line through the eye, blue
-- wings with black bars and a white tip band, a medium blue tail angled down-back with black bars and a white tip.
local add = { Head = {}, Neck = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- white belly panel and pale flanks
table.insert(add.Body, { "box", { 1.6, 1.9, 0.14 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "white" })
-- black necklace across the upper chest, and up round the chest end
table.insert(add.Body, { "box", { 1.7, 0.26, 0.2 }, on = "body", face = "front", uv = { 0, 0.62 }, sink = 0.07, color = "black" })
table.insert(add.Body, { "box", { 0.9, 0.26, 0.16 }, on = "body", face = "right", uv = { 0.42, 0.62 }, sink = 0.07, color = "black", mirror = true })

-- black necklace ring round the white neck
table.insert(add.Neck, { "box", { 1.33, 0.22, 1.33 }, { 0, 0.05, 0 }, "black", rel = "neck" })

-- pointed crest: long box sweeping back and up from the crown, a smaller tip on top of it
table.insert(add.Head, { "box", { 0.6, 0.5, 1.4 }, { 0, 0.8, 0.35 }, "base", rel = "skull", rot = { -25, 0, 0 }, name = "crest" })
table.insert(add.Head, { "box", { 0.36, 0.34, 0.7 }, { 0, 0.25, 0.55 }, "base", rel = "crest", name = "crest2" })
-- white face: cheeks and throat front
table.insert(add.Head, { "box", { 1.1, 0.7, 0.14 }, on = "skull", face = "right", uv = { 0.1, -0.4 }, sink = 0.07, color = "white", name = "cheek", mirror = true })
table.insert(add.Head, { "box", { 1.2, 0.6, 0.14 }, on = "skull", face = "front", uv = { 0, -0.45 }, sink = 0.07, color = "white" })
-- black eye line and eye with a white glint
table.insert(add.Head, { "box", { 0.6, 0.16, 0.16 }, on = "skull", face = "right", uv = { -0.3, 0.2 }, sink = 0.07, color = "black", mirror = true })
table.insert(add.Head, { "box", { 0.36, 0.36, 0.2 }, on = "skull", face = "right", uv = { 0.4, 0.2 }, sink = 0.04, color = "white", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
-- beak
table.insert(add.Head, { "box", { 0.42, 0.36, 0.7 }, on = "skull", face = "front", uv = { 0, 0.05 }, sink = 0.05, color = "black", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.26, 0.2, 0.25 }, on = "beak", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "black", mat = "smooth" })

-- wings: black bars, a white band near the tip
for _, v in { 0.05, 0.45 } do
	table.insert(add.Arm, { "box", { 1.1, 0.12, 0.14 }, on = "arm", face = "right", uv = { 0, v }, sink = 0.07, color = "black" })
end
table.insert(add.Arm, { "box", { 1.1, 0.32, 0.14 }, on = "arm", face = "right", uv = { 0, -0.4 }, sink = 0.07, color = "white" })
table.insert(add.Arm, { "box", { 1.1, 0.12, 0.14 }, on = "arm", face = "right", uv = { 0, -0.72 }, sink = 0.07, color = "black" })

-- tail: black bars on both faces, white tip ring
for _, f in { "front", "back" } do
	for _, v in { -0.4, -0.05, 0.3 } do
		table.insert(add.Tail, { "box", { 0.9, 0.14, 0.12 }, on = "tail", face = f, uv = { 0, v }, sink = 0.06, color = "black" })
	end
end
table.insert(add.Tail, { "box", { 1.18, 0.34, 0.38 }, { 0, -1.05, 0 }, "white", rel = "tail" })

-- toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.14, 0.13, 0.24 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "BlueJay",
	scale = 0.62,
	palette = { base = "2A68D4", white = "F0F2F4", black = "121216", legs = "4A4A52" },
	body = { w = 2.0, h = 2.7, d = 1.9, lean = 35, hipAt = 0.2 },
	leg = { len = 2.0, thick = 0.34, x = 0.5, footLen = 0.9, footH = 0.2, color = "legs", foot = "legs" },
	neck = { len = 1.1, w = 1.25, d = 1.25, angle = 15, rise = 0.1, color = "white" },
	head = { w = 1.6, h = 1.4, len = 1.5, fwd = 0.2, up = 0.2 },
	arm = { len = 2.2, thick = 0.3, depth = 1.4, at = 0.78, angle = -40 },
	tail = { len = 2.6, w = 1.1, t = 0.3, angle = 78, rise = 0.4 },
	add = add,
}
