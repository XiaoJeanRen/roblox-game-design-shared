-- Shrimp (v1, 2026-11-27): Insect template. Pink-orange, pale-banded body carried high on four pairs of long thin
-- legs: carapace + head with a long smooth head spike (rostrum) and stalk eyes, abdomen as the template tail
-- curling down (negative curl) in stepped segments with darker rims and little swimmerets underneath, ending in a
-- tail fan. Very long feelers sweeping back over the body plus a short forward pair (raw boxes).
local SEG, W, H, LEN = 6, 1.0, 0.95, 0.7
local tail = {}
for i = 1, SEG do
	local k = 0.92 ^ (i - 1)
	table.insert(tail, { "box", { W * k + 0.1, H * k + 0.1, 0.12 }, { 0, 0, LEN / 2 - 0.16 }, "rim", rel = "tail" .. i })
	table.insert(tail, { "box", { 0.12, 0.12, 0.3 }, { W * k / 2 - 0.15, -H * k / 2 - 0.12, -0.05 }, "light", rel = "tail" .. i, mirror = true })
end
local last = "tail" .. SEG
table.insert(tail, { "box", { 0.45, 0.14, 0.8 }, { 0, -0.05, LEN / 2 + 0.3 }, "base", rel = last, name = "telson" })
table.insert(tail, { "box", { 0.45, 0.12, 0.75 }, { 0.38, -0.05, LEN / 2 + 0.2 }, "light", rel = last, rot = { 0, 28, 0 }, mirror = true })
table.insert(tail, { "box", { 0.35, 0.1, 0.65 }, { 0.58, -0.05, LEN / 2 + 0.05 }, "base", rel = last, rot = { 0, 55, 0 }, mirror = true })

return {
	archetype = "Insect",
	name = "Shrimp",
	scale = 0.85,
	palette = { base = "E8643A", rim = "B23C24", light = "FFB48A", black = "141012", white = "F6F3EA" },
	body = { len = 2.0, w = 1.1, h = 1.1, float = 1.55 },
	head = { len = 0.8, w = 0.9, h = 0.85, up = 0.05 },
	leg = { pairs = 4, up = 0.5, rise = 25, splay = 15, thick = 0.13, yaws = { 30, 10, -10, -30 }, at = { 0.15, 0.4, 0.65, 0.9 },
		hip = 0.2, color = "light" },
	tail = { segs = SEG, len = LEN, w = W, h = H, curl = -9 },
	add = {
		Head = {
			-- head spike
			{ "box", { 0.14, 0.2, 1.5 }, on = "skull", face = "front", uv = { 0, 0.6 }, sink = 0.1, color = "light", mat = "smooth", name = "spike" },
			{ "box", { 0.14, 0.14, 0.3 }, on = "skull", face = "top", uv = { 0.5, 0.45 }, sink = 0.08, color = "base", name = "stalk", mirror = true },
			{ "box", { 0.3, 0.3, 0.3 }, on = "stalk", face = "top", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- long feelers: a short piece forward-out-up, then a very long one sweeping back over the body
			{ "box", { 0.1, 0.1, 0.9 }, { 0.457, 2.307, -1.89 }, "base", rot = { -20.5, 158.1, 0 }, mirror = true },
			{ "box", { 0.07, 0.07, 6.0 }, { 1.36, 2.315, 0.62 }, "light", rot = { 2.9, 14.4, 0 }, mirror = true },
			-- short forward feelers
			{ "box", { 0.08, 0.08, 1.2 }, { 0.27, 2.17, -2.13 }, "light", rot = { -11.5, 168.2, 0 }, mirror = true },
		},
		Body = {
			{ "box", { 0.12, 1.6, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "light" },
			{ "box", { 1.6, 0.12, 0.14 }, on = "body", face = "right", uv = { 0, 0.45 }, sink = 0.07, color = "light", mirror = true },
		},
		Tail = tail,
	},
}
