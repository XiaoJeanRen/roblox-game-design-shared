-- ThornyDevil (v1, 2026-11-27, Opus batch): Quadruped template. Thorny devil: a small squat desert lizard, wide
-- flat sand body with rust-brown blotches, covered in well-spaced cone spikes (a rust base box with a pale smaller
-- tip box stacked on it, staggered rows), two larger horn cones over the eyes, short sprawled legs, short tail.
local body, head, tail = {}, {}, {}

-- cone = base box on a top face + smaller tip box rel to it
local n = 0
local function cone(list, host, uv, s, h)
	n += 1
	local nm = "cone" .. n
	table.insert(list, { "box", { s, s, h }, on = host, face = "top", uv = uv, sink = 0.05, color = "spike", mat = "smooth", name = nm })
	table.insert(list, { "box", { s * 0.5, h * 0.9, s * 0.5 }, { 0, h * 0.7, 0 }, "tip", mat = "smooth", rel = nm })
end

-- back spikes: staggered rows (v = forward on a top face)
local rows = { { 0.75, { -0.6, 0, 0.6 } }, { 0.25, { -0.3, 0.3 } }, { -0.25, { -0.6, 0, 0.6 } }, { -0.75, { -0.3, 0.3 } } }
for _, r in rows do
	for _, u in r[2] do cone(body, "body", { u, r[1] }, 0.38, 0.3) end
end
-- rust blotches on the back in the gaps between the cones
for _, p in { { 0.68, 0.25 }, { -0.68, 0.25 }, { 0, 0.02 }, { 0.68, -0.75 }, { -0.68, -0.75 } } do
	table.insert(body, { "box", { 0.34, 0.36, 0.14 }, on = "body", face = "top", uv = p, sink = 0.07, color = "rust" })
end
-- small spikes along each flank (side face: u = forward)
for _, u in { -0.6, 0, 0.6 } do
	table.insert(body, { "box", { 0.24, 0.24, 0.26 }, on = "body", face = "right", uv = { u, 0.45 }, sink = 0.05, color = "spike", mat = "smooth", mirror = true })
end
-- rust blotches low on the flanks, between the spikes
for _, u in { -0.32, 0.32 } do
	table.insert(body, { "box", { 0.5, 0.3, 0.14 }, on = "body", face = "right", uv = { u, -0.15 }, sink = 0.07, color = "rust", mirror = true })
end
table.insert(body, { "box", { 0.3, 0.3, 0.14 }, on = "body", face = "right", uv = { -0.75, -0.3 }, sink = 0.07, color = "rust", mirror = true })

-- head: eyes on a pale patch, big horn cones over the eyes, rust stripe down the face
table.insert(head, { "box", { 0.32, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.3 }, sink = 0.04, color = "pale", name = "eyepatch", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.1 }, on = "eyepatch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.06, 0.06, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.5, 0.06, 0.09 }, on = "skull", face = "front", uv = { 0, -0.45 }, sink = 0.03, color = "black", mat = "smooth" })
table.insert(head, { "box", { 0.2, 0.5, 0.14 }, on = "skull", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "rust" })
cone(head, "skull", { 0.58, 0.45 }, 0.32, 0.42)
cone(head, "skull", { -0.58, 0.45 }, 0.32, 0.42)
cone(head, "skull", { 0, -0.35 }, 0.26, 0.2)

-- short tail: spikes on top (face "back" = up on a level tail), a rust band
for _, v in { 0.4, -0.25 } do
	table.insert(tail, { "box", { 0.22, 0.22, 0.24 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.05, color = "spike", mat = "smooth" })
end
table.insert(tail, { "box", { 0.58, 0.22, 0.58 }, { 0, 0.05, 0 }, "rust", rel = "tail" })

return {
	archetype = "Quadruped",
	name = "ThornyDevil",
	scale = 0.9,
	palette = { base = "C48F4C", rust = "6E2E14", spike = "8E4824", tip = "E8CC96", pale = "F2E2C0", black = "140D08", white = "FFFFFF", hoof = "9C6A38" },
	body = { len = 2.4, w = 1.8, h = 0.85 },
	leg = { len = 0.45, thick = 0.42, depth = 0.46, hoofH = 0.2, out = 0.42, inset = 0.25 },
	neck = { len = 0.6, w = 0.95, d = 0.7, angle = 88, at = 0.05 },
	head = { w = 1.15, h = 0.8, len = 0.9, pitch = 0, up = 0.2, fwd = 0.3 },
	tail = { len = 1.0, thick = 0.5, angle = 100, at = 0.1 },
	add = { Body = body, Head = head, Tail = tail },
}
