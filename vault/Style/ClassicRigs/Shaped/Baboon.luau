-- Baboon (shaped, 2026-11-28 rollout): Animals/Baboon.luau with the shaping pass. Biped template, normal walk.
-- Joints and ends: body leaning well forward, narrower toward the hips; legs in a slight crouch (knee forward, ankle
-- back), fitted shins, dark feet with toe grooves; long arms in two pieces (upper arm forward, forearm straight down)
-- reaching close to the ground, flat dark palms with finger grooves; tail rising from the rump in an arch and dropping.
-- Reads as itself: the long dog-like muzzle sloping down to the nose (flat sides with red-pink ridges), the pale
-- mane cape over the shoulders, the bare pink rump pads, the arched tail with a dark tuft.
local add = { Head = {}, Body = {}, Neck = {}, Shin = {}, Arm = {}, Tail2 = {} }

-- mane cape: ONE mass over the shoulders, narrowing toward the hips so it runs into the body line (no rows of
-- locks), and one ruff round the neck narrowing toward the head
table.insert(add.Body, { "box", { 2.5, 1.7, 2.3 }, { 0, 0.7, 0 }, "mane", rel = "body", name = "cape", bevel = 0.14,
	taper = { 0.86, 0.86, axis = "-y" } })
table.insert(add.Neck, { "box", { 1.6, 0.9, 1.6 }, { 0, -0.05, 0 }, "mane", rel = "neck", bevel = 0.12, taper = { 0.85, 0.85, axis = "y" } })
-- bare pink rump pads on the rear end
for _, u in { -0.32, 0.32 } do
	table.insert(add.Body, { "box", { 0.7, 0.9, 0.16 }, on = "body", face = "bottom", uv = { u, 0.1 }, sink = 0.08, color = "rump", mat = "smooth", bevel = 0.05 })
end

-- face: brow, close-set eyes, long grey muzzle with red ridges on its flat sides, dark nose and mouth line
table.insert(add.Head, { "box", { 1.5, 0.26, 0.22 }, on = "skull", face = "front", uv = { 0, 0.62 }, sink = 0.05, color = "dark", name = "brow" })
table.insert(add.Head, { "box", { 0.34, 0.3, 0.09 }, on = "skull", face = "front", uv = { 0.3, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.14, 0.06 }, on = "eye", face = "front", uv = { -0.2, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.1, 0.24, 0.14 }, on = "muzzle", face = "right", uv = { 0.05, 0.2 }, sink = 0.07, color = "skin", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.9, 0.16, 0.12 }, on = "muzzle", face = "right", uv = { 0.1, -0.3 }, sink = 0.06, color = "skin", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.62, 0.36, 0.1 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 0.6, 0.09, 0.09 }, on = "muzzle", face = "front", uv = { 0, -0.6 }, sink = 0.04, color = "black", mat = "smooth" })
-- small ears half hidden in the mane
table.insert(add.Head, { "box", { 0.3, 0.4, 0.18 }, on = "skull", face = "right", uv = { -0.3, 0.2 }, sink = 0.05, color = "dark", mirror = true })

-- hands and feet (2026-11-28 end-piece pilot): dark-skinned palms that continue the wrist, flattened and rounded,
-- with short finger splits as black groove lines over the front edge; no separate nail sticks
table.insert(add.Arm, { "box", { 0.62, 0.3, 0.84 }, { 0, -0.86, -0.13 }, "dark", rel = "forearm", name = "palm", bevel = 0.08 })
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Arm, { "box", { 0.05, 0.2, 0.06 }, on = "palm", face = "front", uv = { u, 0 }, sink = 0.04, color = "black", mat = "smooth" })
	table.insert(add.Arm, { "box", { 0.05, 0.3, 0.06 }, on = "palm", face = "top", uv = { u, 0.62 }, sink = 0.04, color = "black", mat = "smooth" })
end
for _, u in { -0.45, 0, 0.45 } do
	table.insert(add.Shin, { "box", { 0.05, 0.2, 0.06 }, on = "foot", face = "front", uv = { u, -0.25 }, sink = 0.04, color = "black", mat = "smooth" })
	table.insert(add.Shin, { "box", { 0.05, 0.06, 0.3 }, { u * 0.39, 0.1, -0.5 }, "black", rel = "foot", mat = "smooth" })
end

-- dark tail tuft hanging from the tip
table.insert(add.Tail2, { "box", { 0.5, 0.8, 0.5 }, on = "tail2", face = "bottom", uv = { 0, 0 }, sink = 0.3, color = "dark", taper = { 0.6, 0.6, axis = "-y" } })

return {
	archetype = "Biped",
	name = "Baboon",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "4A4028", mane = "6E6852", dark = "2E2A22", muzzle = "4E4844", skin = "C8584E", eye = "C8903A", black = "141210",
		rump = "D8707A" },
	body = { w = 2.2, h = 3.0, d = 2.0, lean = 45, hipAt = 0.2, taper = { 0.9, 1 } },
	leg = { len = 2.0, thick = 0.8, depth = 0.85, out = 0.08, knee = true, kneeAt = 0.5, footLen = 1.3, footH = 0.32, foot = "dark",
		shape = { lean = -10, shinLean = -8, taper = 0.72, flare = 1.35, shinTaper = 0.8, shinFit = true, footTaper = { 0.9, { 1, 0.8 } } } },
	neck = { len = 0.9, w = 1.2, d = 1.2, angle = 55, rise = 0.3, taper = 0.85 },
	head = { w = 1.6, h = 1.5, len = 1.5, pitch = 10, fwd = 0.25, up = 0.15,
		muzzle = { w = 1.0, h = 0.85, len = 1.7, v = -0.3, sink = 0.25, color = "muzzle", taper = { 1, { 1, 0.7 } } } },
	arm = { len = 1.8, thick = 0.7, depth = 0.75, at = 0.85, angle = 15, sink = 0.2, taper = 0.88,
		elbow = { len = 1.6, angle = 0, thick = 0.92, taper = 0.88 } },
	tail = { len = 1.6, w = 0.42, t = 0.42, angle = 145, rise = 0.6, taper = 0.88,
		seg2 = { len = 1.8, w = 0.36, t = 0.36, angle = 40, taper = 0.8 } },
	add = add,
}
