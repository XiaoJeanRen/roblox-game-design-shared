-- MantisShrimp (v1, 2026-11-27): Insect template. Long low armoured body in bright green: carapace + head with stalk
-- eyes, two big orange club arms folded in front (static boxes on the body front), a long straight segmented tail
-- (template tail, slight curl) with dark rims, ending in a blue-and-orange tail fan. Short orange walking legs.
local SEG, W, H, LEN = 6, 1.3, 0.8, 0.65
local tail = {}
for i = 1, SEG do
	local k = 0.95 ^ (i - 1)
	table.insert(tail, { "box", { W * k + 0.1, H * k + 0.1, 0.12 }, { 0, 0, LEN / 2 - 0.16 }, "rim", rel = "tail" .. i })
end
local last = "tail" .. SEG
table.insert(tail, { "box", { 0.5, 0.16, 0.8 }, { 0, -0.05, LEN / 2 + 0.3 }, "orange", rel = last, name = "telson" })
table.insert(tail, { "box", { 0.45, 0.12, 0.75 }, { 0.4, -0.05, LEN / 2 + 0.2 }, "blue", rel = last, rot = { 0, 28, 0 }, mirror = true })
table.insert(tail, { "box", { 0.35, 0.1, 0.65 }, { 0.62, -0.05, LEN / 2 + 0.05 }, "orange", rel = last, rot = { 0, 55, 0 }, mirror = true })

return {
	archetype = "Insect",
	name = "MantisShrimp",
	scale = 1.0,
	palette = { base = "2E9A3A", rim = "15501E", orange = "D8601A", blue = "2A6AD0", black = "141012", white = "F6F3EA" },
	body = { len = 1.8, w = 1.4, h = 0.85, float = 0.45 },
	head = { len = 0.7, w = 1.0, h = 0.6, up = 0.05 },
	leg = { pairs = 3, up = 0.35, rise = 20, splay = 25, thick = 0.15, hip = 0.25, color = "orange" },
	tail = { segs = SEG, len = LEN, w = W, h = H, curl = -2 },
	add = {
		Head = {
			{ "box", { 0.16, 0.16, 0.45 }, on = "skull", face = "top", uv = { 0.45, 0.5 }, sink = 0.08, color = "orange", name = "stalk", mirror = true },
			{ "box", { 0.34, 0.34, 0.3 }, on = "stalk", face = "top", uv = { 0, 0 }, sink = 0.05, color = "blue", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.5, 0.3, 0.2 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.08, color = "orange" },
		},
		Body = {
			-- folded club arms: upper arm down the body front, club folded up under the head
			{ "box", { 0.35, 0.9, 0.4 }, on = "body", face = "front", uv = { 0.33, -0.2 }, sink = 0.1, color = "orange", name = "arm", mirror = true },
			{ "box", { 0.42, 0.45, 0.55 }, on = "arm", face = "front", uv = { 0, -0.15 }, sink = 0.1, color = "orange", mat = "smooth", name = "club", mirror = true },
			{ "box", { 0.2, 0.2, 0.12 }, on = "club", face = "front", uv = { 0, 0 }, sink = 0.04, color = "blue", mat = "smooth", mirror = true },
			-- armour band
			{ "box", { 0.12, 1.4, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "rim" },
		},
		Tail = tail,
	},
}
