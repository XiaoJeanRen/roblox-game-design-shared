-- Kookaburra (v1, 2026-11-27): Biped template. Laughing kookaburra: stocky bird with a very big head and a long
-- heavy beak (dark top, pale bottom), cream head and body, brown wings with a blue patch, dark brown eye stripe,
-- brown barred tail.
local add = { Head = {}, Neck = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- long heavy beak: dark upper, pale lower
table.insert(add.Head, { "box", { 0.6, 0.45, 1.5 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.1, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.5, 0.3, 1.3 }, on = "skull", face = "front", uv = { 0, -0.42 }, sink = 0.14, color = "beakLow", mat = "smooth" })

-- dark eye stripe through the eye, eye on it
table.insert(add.Head, { "box", { 1.6, 0.36, 0.12 }, on = "skull", face = "right", uv = { 0.1, 0.05 }, sink = 0.06, color = "dark", name = "stripe", mirror = true })
table.insert(add.Head, { "box", { 0.36, 0.36, 0.1 }, on = "stripe", face = "right", uv = { 0.35, 0 }, sink = 0.05, color = "white", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
-- brown crown patch
table.insert(add.Head, { "box", { 1.2, 1.2, 0.14 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.07, color = "brown" })

-- brown back
table.insert(add.Body, { "box", { 1.8, 1.8, 0.16 }, on = "body", face = "back", uv = { 0, 0.1 }, sink = 0.07, color = "brown" })

-- blue wing patch
table.insert(add.Arm, { "box", { 0.9, 0.5, 0.14 }, on = "arm", face = "right", uv = { 0, 0.35 }, sink = 0.07, color = "blue" })

-- tail bars
for _, v in { -0.4, 0.2 } do
	table.insert(add.Tail, { "box", { 1.18, 0.2, 0.38 }, on = "tail", face = "front", uv = { 0, v }, sink = 0.15, color = "dark" })
end

-- toes
for _, u in { -0.5, 0.5 } do
	table.insert(add.Leg, { "box", { 0.14, 0.14, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Kookaburra",
	scale = 0.7,
	palette = { base = "CDBC94", brown = "5A3A22", dark = "2E2018", blue = "3A7AB8", beak = "2A2622", beakLow = "C8B898", white = "F4F0E8", black = "0C0C0E", legs = "8A7A60" },
	body = { w = 2.5, h = 2.6, d = 2.5, lean = 20, hipAt = 0.15 },
	leg = { len = 1.5, thick = 0.3, x = 0.55, footLen = 0.75, footH = 0.2, color = "legs", foot = "legs" },
	neck = { len = 0.7, w = 1.8, d = 1.7, angle = 0 },
	head = { w = 2.3, h = 2.0, len = 2.1, fwd = 0.15, up = 0.35 },
	arm = { len = 2.2, thick = 0.32, depth = 1.7, at = 0.8, angle = -12, color = "brown" },
	tail = { len = 2.4, w = 1.1, t = 0.32, angle = 140, rise = 0.8, color = "brown" },
	add = add,
}
