-- ProboscisMonkey (v1, 2026-11-27): Biped template. Fairly upright pot-bellied monkey: orange-brown back and cap,
-- cream limbs, cream bulging belly, pale ruff round the neck, pink face with a very large hanging nose, small eyes,
-- long white tail rising from the rump and hanging down.
local add = { Head = {}, Body = {}, Neck = {}, Leg = {}, Arm = {}, Tail2 = {} }

-- pot belly: deep cream box bulging off the belly side
table.insert(add.Body, { "box", { 1.8, 1.7, 0.75 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.2, color = "cream", name = "belly" })
-- pale ruff round the neck
table.insert(add.Neck, { "box", { 1.5, 0.6, 1.5 }, { 0, 0.05, 0 }, "cream", rel = "neck" })

-- the big hanging nose
table.insert(add.Head, { "box", { 0.62, 0.7, 0.55 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.08, color = "nose", mat = "smooth", name = "nose" })
table.insert(add.Head, { "box", { 0.72, 0.6, 0.6 }, on = "nose", face = "bottom", uv = { 0, 0.15 }, sink = 0.1, color = "nose", mat = "smooth", name = "droop" })
table.insert(add.Head, { "box", { 0.4, 0.09, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.7 }, sink = 0.04, color = "black", mat = "smooth" })
-- small eyes under a cap brow
table.insert(add.Head, { "box", { 0.26, 0.24, 0.09 }, on = "skull", face = "front", uv = { 0.35, 0.3 }, color = "white", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.14, 0.06 }, on = "eye", face = "front", uv = { -0.2, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.62, 0.3, 0.2 }, on = "skull", face = "front", uv = { 0, 0.68 }, sink = 0.05, color = "base" })
-- cream cheek fur
table.insert(add.Head, { "box", { 0.9, 0.9, 0.14 }, on = "skull", face = "right", uv = { 0.2, -0.3 }, sink = 0.07, color = "cream", mirror = true })

-- dark fingers and toes
for _, u in { -0.45, 0.45 } do
	table.insert(add.Leg, { "box", { 0.2, 0.13, 0.16 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "ProboscisMonkey",
	scale = 0.8,
	palette = { base = "A8562A", cream = "D8BE88", white = "F4F2EA", tailc = "F0EEE6", face = "D8967A", nose = "D47C66",
		dark = "4A3424", black = "141210" },
	body = { w = 2.3, h = 2.7, d = 2.0, lean = 28, hipAt = 0.2 },
	leg = { len = 1.9, thick = 0.7, depth = 0.75, footLen = 1.1, footH = 0.3, color = "cream", foot = "cream" },
	neck = { len = 0.8, w = 1.2, d = 1.2, angle = 20, rise = 0.1 },
	head = { w = 1.7, h = 1.5, len = 1.4, fwd = 0.2, up = 0.15,
		muzzle = { w = 1.0, h = 0.8, len = 0.6, v = -0.35, sink = 0.4, color = "face" } },
	arm = { len = 2.4, thick = 0.6, depth = 0.65, at = 0.82, angle = 8, color = "cream", hand = { size = 0.7, color = "cream" } },
	tail = { len = 1.4, w = 0.4, t = 0.4, angle = 125, rise = 0.5, color = "tailc",
		seg2 = { len = 2.3, w = 0.34, t = 0.34, angle = 15, color = "tailc" } },
	add = add,
}
