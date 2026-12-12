-- Eel (v1, 2026-11-27): Crawler template, slither, hovering (body.lift). A moray: long tall narrow olive-yellow body
-- with dark blotches, a low dark fin ridge along the whole back, a gaping mouth (snout as upper jaw over a long jaw
-- bone, dark mouth inside, white teeth on both), small yellow eyes.
local SEGS = 9
local add = {
	Head = {
		{ "box", { 0.26, 0.26, 0.08 }, on = "skull", face = "right", uv = { 0.45, 0.5 }, sink = 0.03, color = "yellow", mat = "smooth", name = "eye", mirror = true },
		{ "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.62, 0.56, 0.3 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "mouth", mat = "smooth" },
		{ "box", { 0.16, 0.9, 0.22 }, on = "skull", face = "top", uv = { 0, -0.3 }, sink = 0.05, color = "fin" },
	},
	Jaw = {},
}
-- teeth: hanging from the snout, standing on the jaw
for _, v in { 0.15, 0.5, 0.85 } do
	table.insert(add.Head, { "box", { 0.09, 0.09, 0.2 }, on = "snout", face = "bottom", uv = { 0.72, v }, sink = 0.04, color = "tooth", mat = "smooth", mirror = true })
end
for _, v in { 0.4, 0.62, 0.86 } do
	table.insert(add.Jaw, { "box", { 0.09, 0.09, 0.2 }, on = "jaw", face = "top", uv = { 0.72, v }, sink = 0.04, color = "tooth", mat = "smooth", mirror = true })
end
-- blotches (different places on each side) and the fin ridge on every segment
local spots = { { 0.4, 0.3, -0.5, -0.2 }, { -0.3, -0.35, 0.3, 0.4 }, { 0.5, -0.1, -0.4, 0.35 }, { -0.4, 0.4, 0.45, -0.3 } }
local function decorate(bone, host, i, w, len)
	add[bone] = add[bone] or {}
	local s = spots[(i - 1) % #spots + 1]
	table.insert(add[bone], { "box", { 0.4, 0.34, 0.12 }, on = host, face = "right", uv = { s[1], s[2] }, sink = 0.05, color = "dark" })
	table.insert(add[bone], { "box", { 0.4, 0.34, 0.12 }, on = host, face = "left", uv = { s[3], s[4] }, sink = 0.05, color = "dark" })
	table.insert(add[bone], { "box", { (i % 2 == 0) and 0.2 or 0.12, len * 0.85, 0.32 }, on = host, face = "top", uv = { 0, 0 }, sink = 0.05, color = "fin" })
end
decorate("Body", "body", 1, 0.75, 1.1)
for i = 1, SEGS - 1 do decorate("Seg" .. i, "seg" .. i, i + 1, 0.75, 1.1) end
return {
	archetype = "Crawler",
	name = "Eel",
	scale = 0.85,
	palette = { base = "7E7426", dark = "3E3A14", fin = "47411A", yellow = "F2D33A", black = "121208", mouth = "5A1616", tooth = "F4F0DC" },
	body = { segs = SEGS, len = 1.1, w = 0.75, h = 1.3, overlap = 0.3, taper = 0.88, taperFrom = 5, lift = 0.8 },
	head = { len = 1.2, w = 0.9, h = 1.3, up = 0.05,
		snout = { len = 0.8, w = 0.76, h = 0.45, v = 0.35 },
		jaw = { len = 1.6, w = 0.7, h = 0.35, fwd = 0.35 } },
	add = add,
}
