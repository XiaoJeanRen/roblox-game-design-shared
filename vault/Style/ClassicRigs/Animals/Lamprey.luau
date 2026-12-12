-- Lamprey (v1, 2026-11-27): Crawler template, slither. Long grey-brown eel body tapering at the rear, a pale strip low on
-- each side, a round pale sucker disc on the front of the head with a dark throat and a ring of yellow teeth, small
-- eyes, a row of seven round gill holes behind each eye, and a low fin along the rear back that wraps the tail tip.
local SEGS, W, H, LEN, TAPER, FROM = 9, 0.75, 0.8, 0.95, 0.8, 7
local segs = {}
for i = 1, SEGS do
	local k = (i >= FROM) and TAPER ^ (i - FROM + 1) or 1
	local s = { w = W * k, h = H * k, len = LEN }
	if i > 1 then
		if math.abs(s.w - segs[i - 1].w) < 0.04 then s.w -= 0.1 end
		if math.abs(s.h - segs[i - 1].h) < 0.04 then s.h -= 0.1 end
	end
	segs[i] = s
end
local add = {
	Head = {
		{ "cyl", { 0.78, 0.14 }, on = "skull", face = "front", uv = { 0, 0 }, sink = 0.05, color = "disc", mat = "smooth" },
		{ "cyl", { 0.42, 0.18 }, on = "skull", face = "front", uv = { 0, 0 }, sink = 0.04, color = "throat", mat = "smooth" },
		{ "box", { 0.2, 0.18, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.4 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
		{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	},
	Body = {},
	Seg1 = {},
}
-- ring of teeth on the disc
for t = 0, 9 do
	local a = math.rad(t * 36)
	table.insert(add.Head, { "box", { 0.08, 0.08, 0.22 }, on = "skull", face = "front", uv = { 0.8 * math.cos(a), 0.8 * math.sin(a) }, sink = 0.05, color = "tooth", mat = "smooth" })
end
-- seven gill holes behind the eye: four on Body, three on Seg1
for g = 0, 3 do
	table.insert(add.Body, { "cyl", { 0.14, 0.1 }, on = "body", face = "right", uv = { 0.55 - g * 0.33, 0.25 }, sink = 0.05, color = "hole", mat = "smooth", mirror = true })
end
for g = 0, 2 do
	table.insert(add.Seg1, { "cyl", { 0.14, 0.1 }, on = "seg1", face = "right", uv = { 0.6 - g * 0.33, 0.25 }, sink = 0.05, color = "hole", mat = "smooth", mirror = true })
end
for i = 1, SEGS do
	local s = segs[i]
	local bone, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[bone] = add[bone] or {}
	table.insert(add[bone], { "box", { s.len * 0.85, s.h * 0.24, (i == SEGS) and 0.18 or ((i % 2 == 0) and 0.14 or 0.1) }, on = host, face = "right", uv = { 0, -0.6 }, sink = 0.05, color = "belly", mirror = true })
	-- low back fin from the sixth segment on
	if i >= 6 then
		table.insert(add[bone], { "box", { (i % 2 == 0) and 0.12 or 0.16, s.len * 0.95, 0.26 }, on = host, face = "top", uv = { 0, 0 }, sink = 0.05, color = "fin" })
	end
end
-- fin wrapping the tail tip
table.insert(add["Seg" .. (SEGS - 1)], { "box", { 0.1, segs[SEGS].h + 0.3, 0.55 }, { 0, 0.05, segs[SEGS].len / 2 + 0.2 }, "fin", rel = "seg" .. (SEGS - 1) })
return {
	archetype = "Crawler",
	name = "Lamprey",
	scale = 1,
	palette = { base = "54483A", belly = "B0A088", fin = "7A6448", disc = "D8B8A0", throat = "4A1E1E", tooth = "F0E08A", hole = "201810", eye = "E8D27A", black = "100C08" },
	body = { segs = SEGS, len = LEN, w = W, h = H, overlap = 0.3, taper = TAPER, taperFrom = FROM, lift = 0.04 },
	head = { len = 0.9, w = 0.68, h = 0.7, up = 0.12 },
	add = add,
}
