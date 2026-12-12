-- Turkey (v1, 2026-11-27): Biped template. Dark round tom turkey: leaning barrel body, big upright tail fan in
-- brown / cream bands, bare blue-pink head on a thin neck, red wattle and snood, small smooth beak, bronze wings,
-- pink-grey legs.
local add = { Head = {}, Body = {}, Leg = {}, Tail = {}, Arm = {} }

-- beak, wattle, snood, eyes (smooth, no muzzle)
table.insert(add.Head, { "box", { 0.42, 0.34, 0.5 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.34, 0.3, 0.75 }, on = "skull", face = "bottom", uv = { 0, 0.6 }, sink = 0.05, color = "red", mat = "smooth", name = "wattle" })
table.insert(add.Head, { "box", { 0.22, 0.2, 0.7 }, on = "skull", face = "top", uv = { 0, 0.8 }, sink = 0.6, color = "red", mat = "smooth" })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.08 }, on = "skull", face = "right", uv = { 0.25, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
-- red caruncles down the neck front
table.insert(add.Body, { "box", { 0.6, 0.5, 0.14 }, on = "body", face = "top", uv = { 0, -0.8 }, sink = 0.07, color = "red", mat = "smooth" })

-- breast beard tuft
table.insert(add.Body, { "box", { 0.3, 0.8, 0.2 }, on = "body", face = "front", uv = { 0, 0.55 }, sink = 0.05, color = "black" })

-- bronze wing bars
table.insert(add.Arm, { "box", { 1.6, 0.5, 0.14 }, on = "arm", face = "right", uv = { 0, -0.55 }, sink = 0.07, color = "cream" })

-- toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.16, 0.14, 0.22 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "toe", mat = "smooth" })
end

-- tail fan: rounded top cap, then bands on both faces (cream tip, dark band, rust band)
table.insert(add.Tail, { "box", { 3.9, 0.9, 0.26 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "fan", name = "cap" })
table.insert(add.Tail, { "box", { 2.4, 0.6, 0.24 }, on = "cap", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "fan", name = "cap2" })
for _, f in { "front", "back" } do
	table.insert(add.Tail, { "box", { 4.8, 0.5, 0.14 }, on = "tail", face = f, uv = { 0, -0.62 }, sink = 0.07, color = "cream" })
	table.insert(add.Tail, { "box", { 4.8, 0.45, 0.14 }, on = "tail", face = f, uv = { 0, -0.22 }, sink = 0.06, color = "black" })
	table.insert(add.Tail, { "box", { 4.8, 0.45, 0.14 }, on = "tail", face = f, uv = { 0, 0.18 }, sink = 0.05, color = "rust" })
	table.insert(add.Tail, { "box", { 3.4, 0.4, 0.14 }, on = "cap", face = f, uv = { 0, 0 }, sink = 0.07, color = "cream" })
	table.insert(add.Tail, { "box", { 2.0, 0.36, 0.14 }, on = "cap2", face = f, uv = { 0, 0 }, sink = 0.07, color = "cream" })
end

return {
	archetype = "Biped",
	name = "Turkey",
	scale = 0.75,
	palette = { base = "35261C", fan = "6B4326", rust = "A0522D", cream = "EBD9B0", black = "141210", skin = "8FB4E0",
		red = "D42A2A", beak = "C9B48A", white = "FFFFFF", feet = "C79A94", toe = "8A6A64", wing = "5E4630" },
	body = { w = 3.0, h = 3.2, d = 2.9, lean = 25, hipAt = 0.25 },
	leg = { len = 2.0, thick = 0.45, x = 0.75, footLen = 1.2, footH = 0.22, color = "feet" },
	neck = { len = 1.5, w = 0.75, d = 0.8, angle = 5, rise = 0.1, color = "skin" },
	head = { w = 0.95, h = 1.0, len = 1.15, up = 0.15, fwd = 0.2, color = "skin" },
	arm = { len = 2.4, thick = 0.35, depth = 2.0, at = 0.6, angle = -40, color = "wing" },
	tail = { len = 4.4, w = 5.2, t = 0.3, angle = 172, rise = 0.75, color = "fan" },
	add = add,
}
