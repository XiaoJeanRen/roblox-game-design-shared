-- Vulture (v1, 2026-11-27): Biped template. Griffon-style vulture: big hunched dark brown body, bare pink-red neck
-- thrust forward from a white fluffy collar ruff, small bare red head, hooked bill (pale base, dark tip, hook hanging
-- from the tip), big drooping wings with separated dark feather fingers, short dark tail, grey legs, black claws.
local add = { Head = {}, Neck = {}, Leg = {}, Arm = {} }

-- fluffy white collar ruff round the neck base (wrap-around box + tufts)
table.insert(add.Neck, { "box", { 1.6, 0.8, 1.6 }, { 0, -0.6, 0 }, "ruff", rel = "neck", name = "ruff" })
for _, u in { -0.55, 0.55 } do
	table.insert(add.Neck, { "box", { 0.45, 0.45, 0.45 }, on = "ruff", face = "front", uv = { u, -0.2 }, sink = 0.22, rot = { 0, 0, 45 }, color = "ruff" })
end
table.insert(add.Neck, { "box", { 0.5, 0.5, 0.5 }, on = "ruff", face = "top", uv = { 0, -0.6 }, sink = 0.25, rot = { 45, 0, 0 }, color = "ruff" })

-- hooked bill
table.insert(add.Head, { "box", { 0.52, 0.46, 0.6 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "horn", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.42, 0.54, 0.36 }, on = "bill", face = "front", uv = { 0, 0 }, sink = 0.05, color = "tip", mat = "smooth", name = "tip" })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.26 }, on = "tip", face = "bottom", uv = { 0, 0.3 }, sink = 0.06, color = "tip", mat = "smooth" })
-- eyes: pale patch, dark pupil, brow
table.insert(add.Head, { "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.2 }, sink = 0.04, color = "iris", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.17, 0.17, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.14, 0.14 }, on = "skull", face = "right", uv = { 0.3, 0.7 }, sink = 0.07, color = "brow", mirror = true })

-- drooping wing: pale covert bar, separated dark feather fingers hanging off the end
table.insert(add.Arm, { "box", { 2.2, 0.45, 0.14 }, on = "arm", face = "right", uv = { 0, 0.35 }, sink = 0.07, color = "covert" })
for _, u in { -0.7, -0.2, 0.3, 0.75 } do
	table.insert(add.Arm, { "box", { 0.24, 0.3, 0.7 }, on = "arm", face = "bottom", uv = { 0, u }, sink = 0.1, color = "dark" })
end

-- claws
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Leg, { "box", { 0.18, 0.18, 0.28 }, on = "foot", face = "front", uv = { u, -0.15 }, sink = 0.04, color = "black", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Vulture",
	scale = 0.75,
	palette = { base = "3E3028", wing = "33271F", covert = "7A6A58", dark = "1C1612", ruff = "F2EEE6", skin = "D0605A",
		horn = "D8C8A0", tip = "2A2420", iris = "E8C060", black = "0E0E10", brow = "8C3A36", legs = "8A847C" },
	body = { w = 2.8, h = 3.4, d = 2.6, lean = 38, hipAt = 0.2 },
	leg = { len = 2.1, thick = 0.62, x = 0.8, footLen = 1.3, footH = 0.28, color = "legs", foot = "legs" },
	neck = { len = 2.7, w = 0.75, d = 0.75, angle = 50, rise = 0.3, color = "skin" },
	head = { w = 1.05, h = 1.0, len = 1.25, pitch = -10, fwd = 0.25, up = 0.15, color = "skin" },
	arm = { len = 3.0, thick = 0.4, depth = 2.6, at = 0.86, angle = -18, sink = 0.15, color = "wing" },
	tail = { len = 1.4, w = 1.5, t = 0.35, angle = 145, rise = 0.3, color = "dark" },
	add = add,
}
