-- Lobster (v1, 2026-11-27): Insect template. Long dark-red body: carapace + small head with a rostrum and stalk
-- eyes, abdomen as the template tail laid out straight back (curl -3) so its shrinking segments read as stepped
-- plates, each with a dark rim, ending in a five-blade tail fan. Two big pincers on forearms (`claw.fore`) held
-- forward, long feelers sweeping back past the body (raw-coordinate boxes), four thin leg pairs.
local SEG, W, H, LEN = 6, 1.25, 0.85, 0.66
local tail = {}
for i = 1, SEG do
	local k = 0.92 ^ (i - 1)
	table.insert(tail, { "box", { W * k + 0.1, H * k + 0.1, 0.12 }, { 0, 0, LEN / 2 - 0.16 }, "dark", rel = "tail" .. i })
end
local last = "tail" .. SEG
local kl = 0.92 ^ (SEG - 1)
table.insert(tail, { "box", { 0.5, 0.14, 0.85 }, { 0, -0.05, LEN / 2 + 0.3 }, "base", rel = last, name = "telson" })
table.insert(tail, { "box", { 0.5, 0.12, 0.8 }, { 0.42, -0.05, LEN / 2 + 0.22 }, "base", rel = last, rot = { 0, 28, 0 }, mirror = true })
table.insert(tail, { "box", { 0.4, 0.1, 0.7 }, { 0.62, -0.05, LEN / 2 + 0.05 }, "light", rel = last, rot = { 0, 55, 0 }, mirror = true })
table.insert(tail, { "box", { 0.3, 0.17, 0.2 }, { 0, -0.05, LEN / 2 + 0.68 }, "light", rel = last })

return {
	archetype = "Insect",
	name = "Lobster",
	scale = 0.9,
	palette = { base = "6A120C", dark = "4A0D0A", light = "C8452A", black = "141012", white = "F6F3EA" },
	body = { len = 2.2, w = 1.5, h = 1.1, float = 0.6 },
	head = { len = 1.0, w = 1.15, h = 0.8, up = -0.05 },
	leg = { pairs = 4, up = 0.8, rise = 30, splay = 30, thick = 0.22, yaws = { 25, 8, -10, -28 }, at = { 0.25, 0.45, 0.65, 0.85 },
		hip = 0.3, lowerColor = "light" },
	claw = { len = 1.0, thick = 0.4, yaw = 25, size = { 1.3, 0.85, 1.0 }, tipColor = "dark", fore = { len = 1.3, yaw = 82 } },
	tail = { segs = SEG, len = LEN, w = W, h = H, curl = -3 },
	add = {
		Head = {
			{ "box", { 0.22, 0.2, 0.5 }, on = "skull", face = "front", uv = { 0, 0.55 }, sink = 0.1, color = "base" },
			{ "box", { 0.14, 0.14, 0.3 }, on = "skull", face = "top", uv = { 0.5, 0.35 }, sink = 0.08, color = "base", name = "stalk", mirror = true },
			{ "box", { 0.28, 0.28, 0.28 }, on = "stalk", face = "top", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- feelers: a short piece forward-out-up, then a long one sweeping out and back past the body
			{ "box", { 0.14, 0.14, 1.0 }, { 0.54, 1.535, -2.1 }, "base", rot = { 17.5, -21.5, 0 }, mirror = true },
			{ "box", { 0.12, 0.12, 5.2 }, { 1.843, 1.874, -0.23 }, "light", rot = { -4.6, 26.8, 0 }, mirror = true },
		},
		Tail = tail,
		Body = {
			{ "box", { 1.2, 0.12, 0.14 }, on = "body", face = "top", uv = { 0, 0.25 }, sink = 0.07, color = "dark" },
			{ "box", { 0.12, 1.2, 0.12 }, on = "body", face = "top", uv = { 0, -0.35 }, sink = 0.05, color = "dark" },
		},
	},
}
