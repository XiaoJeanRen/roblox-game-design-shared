-- SpermWhale (v1, 2026-11-27): Swimmer template, up-down swim. Enormous square blunt head (about a third of the
-- whale), a narrow thin lower jaw under it with a row of white teeth on each side, wrinkled dark grey body (thin
-- dark wrinkle lines), small eye low at the back of the head, blowhole at the front left of the head top, a tiny
-- dorsal hump far back, small flippers and a wide level fluke.
local body, tail, jaw = {}, {}, {}
-- wrinkles: staggered thin dark lines on the body and tail sides
for i, p in { { -0.55, 0.45 }, { 0.15, 0.55 }, { -0.2, 0.05 }, { 0.5, 0.15 }, { -0.5, -0.4 }, { 0.2, -0.35 } } do
	table.insert(body, { "box", { 1.1, 0.12, 0.12 }, on = "body", face = "right", uv = p, sink = 0.05, color = "wrinkle", mirror = true })
end
for _, p in { { -0.3, 0.35 }, { 0.3, -0.25 } } do
	table.insert(tail, { "box", { 0.9, 0.12, 0.12 }, on = "tail", face = "right", uv = p, sink = 0.05, color = "wrinkle", mirror = true })
end
-- teeth: white squares along the top edge of both jaw sides
for _, u in { 0.85, 0.55, 0.25, -0.05, -0.35 } do
	table.insert(jaw, { "box", { 0.18, 0.16, 0.1 }, on = "jaw", face = "right", uv = { u, 0.1 }, color = "tooth", mat = "smooth", mirror = true })
end
return {
	archetype = "Swimmer",
	name = "SpermWhale",
	scale = 0.88,
	swim = "updown",
	palette = { base = "4A4643", wrinkle = "282624", jawc = "8A847C", tooth = "F7F4EC", black = "0D0C0B", patch = "8E8880", shine = "FFFFFF" },
	body = { len = 4.4, w = 2.6, h = 2.7, float = 1.6 },
	head = { len = 4.2, w = 3.0, h = 3.3, up = 0.08,
		jaw = { len = 3.3, w = 0.8, h = 0.8, fwd = 0.02, color = "jawc" } },
	tail = { len = 2.6, w = 2.0, h = 2.1, seg2 = { len = 1.6, w = 1.4, h = 1.4 } },
	fluke = { span = 4.2, len = 1.3, t = 0.3, level = true, fork = 20 },
	fin = { len = 1.2, w = 0.7, t = 0.22, at = 0.1, v = -0.6, droop = 30, sweep = 30 },
	dorsal = { h = 0.5, len = 1.1, t = 0.9, at = 0.8, shape = "box" },
	add = {
		Body = body,
		Tail = tail,
		Jaw = jaw,
		Head = {
			-- small eye low at the back of the head, on a pale patch so it reads on the dark skin
			{ "box", { 0.5, 0.45, 0.1 }, on = "skull", face = "right", uv = { -0.62, -0.5 }, color = "patch", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.26, 0.26, 0.09 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "shine", mat = "smooth", mirror = true },
			-- blowhole at the front left of the head top
			{ "box", { 0.5, 0.35, 0.1 }, on = "skull", face = "top", uv = { -0.55, 0.8 }, color = "black", mat = "smooth" },
			-- wrinkles on the head sides
			{ "box", { 1.4, 0.12, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.4 }, sink = 0.05, color = "wrinkle", mirror = true },
			{ "box", { 1.0, 0.12, 0.12 }, on = "skull", face = "right", uv = { -0.15, -0.05 }, sink = 0.05, color = "wrinkle", mirror = true },
		},
	},
}
