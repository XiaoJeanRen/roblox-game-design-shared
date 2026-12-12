-- Lemur (shaped, 2026-11-28 rollout): Animals/Lemur.luau with the shaping pass. Biped template, normal walk.
-- Joints and ends: grey body narrowing to the shoulders, pale belly; legs in a crouch (knee forward, ankle back),
-- fitted shins, dark wedge feet with black toes; short arms bent forward at the elbow, black hands; very long tail
-- in two tapered pieces held up behind in a question-mark curve.
-- Reads as itself: the black-and-white ringed tail, the white face mask with black eye patches and orange eyes, the
-- pointed black fox-like muzzle, the pointed ears on a dark crown.
local add = { Head = {}, Body = {}, Shin = {}, Tail = {}, Tail2 = {} }

-- dark crown cap and pointed ears
table.insert(add.Head, { "box", { 1.5, 1.2, 0.16 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.06, color = "dark", name = "cap" })
table.insert(add.Head, { "box", { 0.45, 0.28, 0.6 }, on = "skull", face = "top", uv = { 0.68, -0.35 }, sink = 0.1, color = "base", mirror = true,
	taper = { 0.25, 0.5, axis = "y" } })
-- black eye patches with orange eyes
table.insert(add.Head, { "box", { 0.55, 0.5, 0.12 }, on = "skull", face = "front", uv = { 0.45, 0.2 }, sink = 0.05, color = "black", name = "patch", mirror = true })
table.insert(add.Head, { "box", { 0.32, 0.3, 0.09 }, on = "patch", face = "front", uv = { 0.05, 0.05 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.14, 0.16, 0.06 }, on = "eye", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth", mirror = true })
-- nose tip on the pointed muzzle
table.insert(add.Head, { "box", { 0.3, 0.18, 0.09 }, on = "muzzle", face = "front", uv = { 0, 0.0 }, sink = 0.04, color = "nose", mat = "smooth" })

-- pale belly (front stays flat)
table.insert(add.Body, { "box", { 1.1, 1.5, 0.14 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "white" })

-- black toes
for _, u in { -0.45, 0.45 } do
	table.insert(add.Shin, { "box", { 0.18, 0.14, 0.2 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.05, color = "black", mat = "smooth",
		taper = { 0.6, { 1, 0.5 }, axis = "-z" } })
end

-- black rings around the white tail: width = tail thickness at that point + 0.06
local function rings(list, host, len, t, taper, ys, h)
	for _, y in ys do
		local s = 1 - (1 - taper) * (0.5 - y / len)
		local w = t * s + 0.06
		table.insert(list, { "box", { w, h, w }, { 0, y, 0 }, "black", rel = host })
	end
end
rings(add.Tail, "tail", 3.0, 0.45, 0.9, { 1.0, 0.3, -0.4, -1.1 }, 0.3)
rings(add.Tail2, "tail2", 2.8, 0.4, 0.85, { 0.75, 0.1, -0.55 }, 0.3)
-- black tail tip
rings(add.Tail2, "tail2", 2.8, 0.4, 0.85, { -1.17 }, 0.5)

return {
	archetype = "Biped",
	name = "Lemur",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "6E6862", dark = "3E3A36", white = "F2F0EA", black = "141210", eye = "F2901E", nose = "0A0A0A" },
	body = { w = 1.6, h = 2.0, d = 1.4, lean = 15, hipAt = 0.12, taper = { 0.85, { 1, 0.85 } } },
	leg = { len = 1.5, thick = 0.62, depth = 0.7, out = 0.08, knee = true, kneeAt = 0.55, footLen = 1.2, footH = 0.3, foot = "dark",
		shape = { lean = -12, shinLean = -10, taper = 0.72, flare = 1.35, shinTaper = 0.8, shinFit = true, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 0.6, w = 0.9, d = 0.9, angle = 5 },
	head = { w = 1.75, h = 1.4, len = 1.5, fwd = 0.25, up = 0.2, color = "white",
		muzzle = { w = 0.75, h = 0.6, len = 1.25, v = -0.35, sink = 0.3, color = "black", taper = { 0.6, { 1, 0.6 } } } },
	arm = { len = 0.9, thick = 0.45, depth = 0.5, at = 0.85, angle = 15, sink = 0.08, taper = 0.88,
		elbow = { len = 0.9, angle = 30, thick = 0.92, taper = 0.88 }, hand = { size = 0.55, color = "black" } },
	tail = { len = 3.0, w = 0.45, t = 0.45, angle = 140, rise = 0.5, taper = 0.9, color = "white",
		seg2 = { len = 2.8, w = 0.4, t = 0.4, angle = 205, taper = 0.85, color = "white" } },
	add = add,
}
