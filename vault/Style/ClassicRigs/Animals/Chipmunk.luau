-- Chipmunk (v1, 2026-11-27): Hopper template, from a description. Small and rufous, bold dark-and-cream stripes
-- along the back and across the face as long proud boxes, stuffed round cheek pouches, cream belly, black bead
-- eyes, thin upright tail with a dark stripe.
local back = {}
-- back stripes on the body top: dark centre, cream pair, dark pair (each a different sink so no shared planes)
local stripes = {
	{ u = 0, w = 0.22, color = "dark", sink = 0.07 },
	{ u = 0.32, w = 0.2, color = "cream", sink = 0.08, mirror = true },
	{ u = 0.62, w = 0.2, color = "dark", sink = 0.09, mirror = true },
}
for _, s in stripes do
	table.insert(back, { "box", { s.w, 2.25, 0.22 }, on = "body", face = "top", uv = { s.u, -0.05 }, sink = s.sink, color = s.color, mirror = s.mirror })
end
table.insert(back, { "box", { 1.0, 1.2, 0.14 }, on = "body", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "cream" })

return {
	archetype = "Hopper",
	name = "Chipmunk",
	scale = 0.55,
	palette = { base = "A8582A", dark = "1E1510", cream = "F4E6C4", cheek = "E2A866", nose = "3A2418", black = "101214", white = "FFFFFF" },
	body = { len = 2.4, w = 1.6, h = 1.5, pitch = 16 },
	neck = { len = 0.6, w = 1.1, d = 1.1, angle = 25 },
	head = { w = 1.5, h = 1.3, len = 1.6, up = 0.25, fwd = 0.25, muzzle = { w = 0.7, h = 0.55, len = 0.6, v = -0.35 } },
	ear = { len = 0.45, w = 0.45, t = 0.18, uv = { 0.55, -0.5 }, inner = "cream" },
	arm = { thick = 0.32, lean = 8, splay = 3, foot = { len = 0.45, h = 0.2, color = "cheek" } },
	leg = { angle = 25, thigh = { len = 1.3, w = 0.6, h = 1.0 }, shin = 0.36, foot = { len = 1.0, w = 0.45, h = 0.24, color = "cheek" } },
	tail = { len = 2.6, w = 0.36, t = 0.3, angle = 168 },
	add = {
		Head = {
			{ "box", { 0.36, 0.38, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.3, 0.22, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, color = "nose", mat = "smooth" },
			-- face stripes across the side of the head: dark through the eye line, cream above it
			{ "box", { 1.65, 0.16, 0.2 }, on = "skull", face = "right", uv = { 0, 0.28 }, sink = 0.07, color = "dark", mirror = true },
			{ "box", { 1.65, 0.2, 0.18 }, on = "skull", face = "right", uv = { 0, 0.58 }, sink = 0.08, color = "cream", mirror = true },
			-- dark stripe from the nose up over the crown
			{ "box", { 0.2, 1.65, 0.2 }, on = "skull", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
			-- stuffed cheek pouches: big puffed blocks low on the sides of the head
			{ "box", { 1.1, 0.8, 0.55 }, on = "skull", face = "right", uv = { 0.25, -0.42 }, sink = 0.1, color = "cheek", name = "cheek", mirror = true },
			{ "box", { 0.7, 0.45, 0.2 }, on = "cheek", face = "right", uv = { 0, 0 }, sink = 0.1, color = "cheek", mirror = true },
		},
		Body = back,
		Tail = {
			{ "box", { 0.18, 2.2, 0.14 }, on = "tail", face = "back", uv = { 0, -0.05 }, sink = 0.07, color = "dark" },
		},
	},
}
