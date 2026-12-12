-- Lemur (v1, 2026-11-27): Biped template. Ring-tailed lemur sitting up: grey body with a pale belly, white face
-- with black eye patches and a pointed black muzzle, orange eyes, dark crown, pointed ears, very long
-- black-and-white ringed tail held up behind in a question-mark curve (two segments + ring boxes).
local add = { Head = {}, Body = {}, Leg = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- dark crown cap and pointed ears
table.insert(add.Head, { "box", { 1.6, 0.3, 1.3 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.1, color = "dark", name = "cap" })
table.insert(add.Head, { "box", { 0.56, 0.2, 0.56 }, on = "skull", face = "top", uv = { 0.78, -0.4 }, sink = 0.28, rot = { 0, 0, 45 }, color = "base", mirror = true })
-- black eye patches with orange eyes
table.insert(add.Head, { "box", { 0.55, 0.5, 0.12 }, on = "skull", face = "front", uv = { 0.45, 0.2 }, sink = 0.05, color = "black", name = "patch", mirror = true })
table.insert(add.Head, { "box", { 0.32, 0.3, 0.09 }, on = "patch", face = "front", uv = { 0.05, 0.05 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.14, 0.16, 0.06 }, on = "eye", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth", mirror = true })
-- nose tip
table.insert(add.Head, { "box", { 0.34, 0.2, 0.09 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "nose", mat = "smooth" })

-- pale belly
table.insert(add.Body, { "box", { 1.1, 1.5, 0.14 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "white" })

-- dark hands and feet
for _, u in { -0.45, 0.45 } do
	table.insert(add.Leg, { "box", { 0.2, 0.14, 0.16 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

-- black rings around the white tail (wrap boxes 0.08 bigger than the tail)
for _, y in { 1.0, 0.3, -0.4, -1.1 } do
	table.insert(add.Tail, { "box", { 0.53, 0.32, 0.53 }, { 0, y, 0 }, "black", rel = "tail" })
end
for _, y in { 0.75, 0.1, -0.55 } do
	table.insert(add.Tail2, { "box", { 0.48, 0.3, 0.48 }, { 0, y, 0 }, "black", rel = "tail2" })
end
-- black tail tip
table.insert(add.Tail2, { "box", { 0.5, 0.45, 0.5 }, on = "tail2", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "black" })

return {
	archetype = "Biped",
	name = "Lemur",
	scale = 0.8,
	palette = { base = "6E6862", dark = "3E3A36", white = "F2F0EA", black = "141210", eye = "F2901E", nose = "0A0A0A" },
	body = { w = 1.6, h = 2.0, d = 1.4, lean = 15, hipAt = 0.12 },
	leg = { len = 1.5, thick = 0.62, depth = 0.7, footLen = 1.2, footH = 0.3, foot = "dark" },
	neck = { len = 0.6, w = 0.9, d = 0.9, angle = 5 },
	head = { w = 1.75, h = 1.4, len = 1.5, fwd = 0.25, up = 0.2, color = "white",
		muzzle = { w = 0.75, h = 0.6, len = 1.25, v = -0.35, sink = 0.3, color = "black" } },
	arm = { len = 1.7, thick = 0.45, depth = 0.5, at = 0.85, angle = 10, hand = { size = 0.6, color = "black" } },
	tail = { len = 3.0, w = 0.45, t = 0.45, angle = 140, rise = 0.5, color = "white",
		seg2 = { len = 2.8, w = 0.4, t = 0.4, angle = 205, color = "white" } },
	add = add,
}
