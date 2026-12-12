-- VelvetWorm (v1, 2026-11-27): Crawler template, slither. Long soft blue-black worm of even thickness with a pair of
-- short stubby cone legs on every segment (static boxes standing out low on the sides), two thick ringed feelers in
-- front, small pale-ringed eyes, and two rows of small orange dots along the back.
local SEGS, W, H, LEN = 10, 0.9, 0.7, 0.6
local add = {
	Head = {
		{ "box", { 0.2, 0.2, 0.85 }, on = "skull", face = "front", uv = { 0.5, 0.25 }, sink = 0.1, rot = { 45, 20, 0 }, color = "base", name = "feeler", mirror = true },
		{ "box", { 0.26, 0.26, 0.08 }, rel = "feeler", at = { 0, 0, -0.15 }, color = "dot", mirror = true },
		{ "box", { 0.25, 0.25, 0.08 }, on = "skull", face = "right", uv = { 0.45, 0.35 }, sink = 0.04, color = "pale", mat = "smooth", name = "eyep", mirror = true },
		{ "box", { 0.13, 0.13, 0.08 }, on = "eyep", face = "right", uv = { 0.1, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.3, 0.08, 0.08 }, on = "skull", face = "front", uv = { 0, -0.45 }, sink = 0.03, color = "black", mat = "smooth" },
	},
}
for i = 1, SEGS do
	local bone, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[bone] = add[bone] or {}
	local even = (i % 2 == 0)
	-- stubby cone leg: a wide stump low on the side, a narrower foot under it
	table.insert(add[bone], { "box", { even and 0.24 or 0.28, 0.26, 0.26 }, on = host, face = "right", uv = { 0, -0.6 }, sink = 0.05, color = "base", name = "leg", mirror = true })
	table.insert(add[bone], { "box", { even and 0.14 or 0.16, 0.14, 0.16 }, on = "leg", face = "bottom", uv = { 0, 0 }, sink = 0.04, color = "foot", mirror = true })
	-- two rows of orange dots on the back
	local d = even and 0.12 or 0.15
	table.insert(add[bone], { "box", { d, d, 0.1 }, on = host, face = "top", uv = { 0.45, 0 }, sink = 0.05, color = "dot", mat = "smooth", mirror = true })
end
return {
	archetype = "Crawler",
	name = "VelvetWorm",
	scale = 0.95,
	palette = { base = "1C1F38", foot = "3C3A5E", dot = "FF8A2A", pale = "9AA6C8", black = "0A0A12" },
	body = { segs = SEGS, len = LEN, w = W, h = H, overlap = 0.12, taperFrom = 99, lift = 0.15 },
	head = { len = 0.6, w = 0.78, h = 0.6, up = 0.18 },
	add = add,
}
