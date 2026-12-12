-- ProboscisMonkey (shaped, 2026-11-28 rollout): Animals/ProboscisMonkey.luau with the shaping pass. Biped template.
-- Joints and ends: fairly upright orange-brown body, narrower at the shoulders, with a big round cream pot belly; grey
-- legs in a slight crouch (knee forward, ankle back), fitted shins, grey wedge feet with dark toes; grey arms bent
-- a little at the elbow; long white tail rising from the rump and hanging down.
-- Reads as itself: the very large hanging pink nose (wider at the bottom, drooping over the mouth), the pot belly,
-- the pale ruff round the neck, the long white tail.
local add = { Head = {}, Body = {}, Neck = {}, Shin = {} }

-- pot belly: a deep cream bulge narrowing toward its front
table.insert(add.Body, { "box", { 1.9, 1.8, 0.8 }, on = "body", face = "front", uv = { 0, -0.15 }, sink = 0.2, color = "cream", name = "belly",
	taper = { 0.8, 0.8, axis = "z" }, bevel = 0.14 })
-- pale ruff round the neck
table.insert(add.Neck, { "box", { 1.5, 0.6, 1.5 }, { 0, 0.05, 0 }, "cream", rel = "neck", bevel = 0.1 })

-- the big hanging nose: on the muzzle front, wider at the bottom, hanging below the chin line
table.insert(add.Head, { "box", { 0.78, 1.1, 0.55 }, on = "muzzle", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "nose", mat = "smooth", name = "nose",
	taper = { 0.6, 0.7, axis = "y" }, bevel = 0.1 })
-- small eyes under a cap brow
table.insert(add.Head, { "box", { 0.26, 0.24, 0.09 }, on = "skull", face = "front", uv = { 0.35, 0.3 }, color = "white", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.14, 0.06 }, on = "eye", face = "front", uv = { -0.2, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.62, 0.3, 0.2 }, on = "skull", face = "front", uv = { 0, 0.68 }, sink = 0.05, color = "base" })
-- cream cheek fur
table.insert(add.Head, { "box", { 0.9, 0.9, 0.14 }, on = "skull", face = "right", uv = { 0.2, -0.3 }, sink = 0.07, color = "cream", mirror = true })

-- dark toes
for _, u in { -0.45, 0.45 } do
	table.insert(add.Shin, { "box", { 0.2, 0.14, 0.18 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.05, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "ProboscisMonkey",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "A8562A", cream = "D8BE88", white = "F4F2EA", tailc = "F0EEE6", face = "D8967A", nose = "D47C66",
		dark = "4A3424", black = "141210", limb = "B4AC9C" },
	body = { w = 2.3, h = 2.7, d = 2.0, lean = 28, hipAt = 0.2, taper = { 0.85, { 1, 0.9 } } },
	leg = { len = 1.9, thick = 0.7, depth = 0.75, out = 0.08, color = "limb", foot = "limb", knee = true, kneeAt = 0.55, footLen = 1.1, footH = 0.3,
		shape = { lean = -10, shinLean = -8, taper = 0.72, flare = 1.35, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.55 } } } },
	neck = { len = 0.8, w = 1.2, d = 1.2, angle = 20, rise = 0.1 },
	head = { w = 1.7, h = 1.5, len = 1.4, fwd = 0.2, up = 0.15,
		muzzle = { w = 1.0, h = 0.8, len = 0.6, v = -0.35, sink = 0.4, color = "face" } },
	arm = { len = 1.3, thick = 0.6, depth = 0.65, at = 0.82, angle = 10, sink = 0.27, taper = 0.88, color = "limb",
		elbow = { len = 1.2, angle = 15, thick = 0.92, taper = 0.88 }, hand = { size = 0.66, color = "limb" } },
	tail = { len = 1.4, w = 0.4, t = 0.4, angle = 125, rise = 0.5, taper = 0.9, color = "tailc",
		seg2 = { len = 2.3, w = 0.36, t = 0.36, angle = 15, taper = 0.8, color = "tailc" } },
	add = add,
}
