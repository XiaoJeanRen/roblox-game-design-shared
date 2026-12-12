-- Flatworm (v1, 2026-11-27): Crawler template, slithering. Very flat, wide ribbon body tapering to a rounded tail,
-- pale brown with a dark middle stripe down the back, an arrow-shaped head (wide back corners as side flaps) with
-- two cross-eyed dark eye spots on pale patches.
local SEGS = 7
local add = {
	Head = {
		-- arrow head: two side flaps angled backward make the barbs, a small tip box makes the point
		{ "box", { 0.7, 0.18, 0.5 }, on = "skull", face = "right", uv = { 0.15, 0 }, sink = 0.08, rot = { 0, -30, 0 }, color = "base", name = "barb", mirror = true },
		{ "box", { 0.6, 0.16, 0.4 }, on = "skull", face = "front", uv = { 0, 0 }, sink = 0.06, color = "base" },
		{ "box", { 0.3, 0.3, 0.08 }, on = "skull", face = "top", uv = { 0.3, 0.15 }, sink = 0.03, color = "pale", mat = "smooth", name = "patch", mirror = true },
		{ "box", { 0.15, 0.15, 0.08 }, on = "patch", face = "top", uv = { -0.3, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	},
}
-- dark middle stripe on top of every segment
for i = 1, SEGS do
	local bone, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[bone] = add[bone] or {}
	table.insert(add[bone], { "box", { 0.32, 0.62, 0.07 + (i % 2) * 0.03 }, on = host, face = "top", uv = { 0, (i == 1) and -0.32 or 0 }, sink = 0.02, color = "stripe" })
end
return {
	archetype = "Crawler",
	name = "Flatworm",
	scale = 1,
	palette = { base = "6A4C34", stripe = "2E2016", pale = "E8DCC4", black = "100C08" },
	body = { segs = SEGS, len = 0.85, w = 1.8, h = 0.22, overlap = 0.2, taper = 0.85, taperFrom = 4, lift = 0 },
	head = { len = 0.9, w = 1.5, h = 0.2, up = 0.02 },
	add = add,
}
