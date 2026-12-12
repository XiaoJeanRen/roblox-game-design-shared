-- Shoebill (v1, 2026-11-27): Biped template. Tall blue-grey stork-like bird standing fairly upright on long dark
-- legs, big head carrying an enormous wide clog-shaped pale bill with a dark hooked tip and a seam line, stern pale
-- eyes under a brow, small crest tuft at the back of the head, darker grey wings.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {} }

-- the clog bill: wide deep smooth box, a narrower lower layer, dark seam, hooked tip
table.insert(add.Head, { "box", { 1.3, 0.75, 1.9 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.1, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 1.1, 1.6, 0.3 }, on = "bill", face = "bottom", uv = { 0, -0.05 }, sink = 0.05, color = "bill2", mat = "smooth", name = "lower" })
table.insert(add.Head, { "box", { 1.5, 0.08, 0.1 }, on = "bill", face = "right", uv = { 0, -0.75 }, sink = 0.04, color = "dark", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.45, 0.35, 0.3 }, on = "bill", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "dark", mat = "smooth", name = "hook" })
table.insert(add.Head, { "box", { 0.3, 0.32, 0.2 }, on = "hook", face = "bottom", uv = { 0, -0.2 }, sink = 0.04, color = "dark", mat = "smooth" })
-- ridge along the bill top
table.insert(add.Head, { "box", { 0.3, 1.6, 0.12 }, on = "bill", face = "top", uv = { 0, 0.05 }, sink = 0.06, color = "bill2", mat = "smooth" })

-- stern pale eyes with a dark brow above
table.insert(add.Head, { "box", { 0.36, 0.36, 0.14 }, on = "skull", face = "right", uv = { 0.5, 0.15 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "right", uv = { 0.25, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.6, 0.14, 0.18 }, on = "skull", face = "right", uv = { 0.45, 0.6 }, sink = 0.07, color = "wing", mirror = true })

-- crest tuft at the back of the head
table.insert(add.Head, { "box", { 0.5, 0.5, 0.5 }, on = "skull", face = "back", uv = { 0, 0.55 }, sink = 0.25, rot = { 45, 0, 0 }, color = "wing", name = "tuft" })
table.insert(add.Head, { "box", { 0.35, 0.35, 0.35 }, on = "skull", face = "top", uv = { 0, -0.75 }, sink = 0.17, rot = { 45, 0, 0 }, color = "wing" })

-- darker flight feathers at the wing ends
table.insert(add.Arm, { "box", { 1.0, 0.8, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = 0.07, color = "dark" })

-- toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.13, 0.12, 0.35 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Shoebill",
	scale = 0.8,
	palette = { base = "56636E", wing = "3A444E", dark = "26292E", bill = "D2BE92", bill2 = "B49E72", eye = "ECE6C4",
		black = "121214", legs = "2E2E32" },
	body = { w = 2.0, h = 3.0, d = 1.9, lean = 32, hipAt = 0.25 },
	leg = { len = 3.7, thick = 0.42, x = 0.55, knee = true, kneeAt = 0.5, shin = 0.8, color = "legs", foot = "legs", footLen = 1.3, footH = 0.22 },
	neck = { len = 1.3, w = 1.0, d = 1.0, angle = 10, rise = 0.1 },
	head = { w = 1.7, h = 1.5, len = 1.5, fwd = 0.25, up = 0.15 },
	arm = { len = 2.4, thick = 0.3, depth = 1.3, at = 0.75, angle = -18, color = "wing" },
	tail = { len = 1.0, w = 1.0, t = 0.3, angle = 30, rise = 0.3, color = "dark" },
	add = add,
}
