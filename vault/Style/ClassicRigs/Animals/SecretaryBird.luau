-- SecretaryBird (v1, 2026-11-27): Biped template. Secretary bird: very tall, a grey leaning body high on extremely long
-- legs with knees, thick black feathered thighs ("shorts") over thin pale shins, grey neck and eagle-like head with a
-- bare orange face, a hooked grey beak, a spray of long black quill feathers fanning out behind the head, grey wings
-- with black flight feathers, and long central tail feathers continuing the body line down and back.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- orange bare face, eye on it, hooked beak
table.insert(add.Head, { "box", { 0.75, 0.6, 0.14 }, on = "skull", face = "right", uv = { 0.4, 0.05 }, sink = 0.07, color = "orange", name = "face", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.1 }, on = "face", face = "right", uv = { 0.05, 0.25 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.42, 0.4, 0.6 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.26, 0.38, 0.22 }, on = "beak", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "beak", mat = "smooth" })
-- quill spray behind the head: long thin black boxes fanned at different angles
for _, q in { { -0.4, 0.55, -25, 12 }, { 0.4, 0.55, -25, -12 }, { -0.2, 0.2, -8, 6 }, { 0.2, 0.2, -8, -6 },
	{ -0.45, -0.15, 8, 18 }, { 0.45, -0.15, 8, -18 }, { 0, 0.75, -40, 0 }, { 0, -0.4, 18, 0 } } do
	table.insert(add.Head, { "box", { 0.12, 0.12, 2.0 }, on = "skull", face = "back", uv = { q[1], q[2] }, sink = 0.3, rot = { q[3], q[4], 0 }, color = "black" })
end

-- black flight feathers at the wing tips
table.insert(add.Arm, { "box", { 1.2, 0.9, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = 0.07, color = "black" })

-- black tips on the long central tail feathers
table.insert(add.Tail2, { "box", { 0.5, 0.5, 0.3 }, { 0, -1.1, 0 }, "black", rel = "tail2" })

-- toes on the pale feet
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Shin, { "box", { 0.13, 0.12, 0.3 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "toe", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "SecretaryBird",
	scale = 0.72,
	palette = { base = "6E6862", wing = "54504C", black = "141416", orange = "F08424", eye = "3A1E10", white = "F4F2EC",
		beak = "4A505E", legs = "C8B6A4", toe = "5A4E44" },
	body = { w = 2.0, h = 3.0, d = 1.9, lean = 55, hipAt = 0.3 },
	leg = { len = 5.0, thick = 0.56, x = 0.62, knee = true, kneeAt = 0.5, shin = 0.55, color = "black", shinColor = "legs",
		foot = "legs", footLen = 1.2, footH = 0.2 },
	neck = { len = 1.6, w = 0.8, d = 0.85, angle = 8, rise = 0.2 },
	head = { w = 1.1, h = 1.0, len = 1.3, fwd = 0.25, up = 0.1 },
	arm = { len = 2.6, thick = 0.3, depth = 1.5, at = 0.72, angle = -55, color = "wing" },
	tail = { len = 1.6, w = 1.2, t = 0.3, angle = 60, rise = 0.3, color = "wing",
		seg2 = { len = 2.6, w = 0.44, t = 0.22, angle = 52, color = "wing" } },
	add = add,
}
