-- HornedViper (v1, 2026-11-27): Crawler template, slither. Short thick sand-coloured snake with a fast taper to the
-- tail, a wide flat triangular head (wide skull, narrow snout, flared cheek plates), a smooth dark horn standing over
-- each eye, dark brown blotches along the back (alternating widths), a pale strip low on each side.
local SEGS, W, H, LEN, TAPER, FROM = 7, 1.1, 0.75, 0.95, 0.78, 5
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
		-- flared cheeks at the back of the skull make the head read as a wide triangle from above
		{ "box", { 0.45, 0.36, 0.3 }, on = "skull", face = "right", uv = { -0.45, -0.1 }, sink = 0.05, color = "base", name = "cheek", mirror = true },
		{ "box", { 0.26, 0.24, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
		{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.35, 0.35 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		{ "box", { 0.16, 0.16, 0.42 }, on = "skull", face = "top", uv = { 0.62, 0.3 }, sink = 0.1, rot = { 0, 0, -18 }, color = "horn", mat = "smooth" },
		{ "box", { 0.16, 0.16, 0.42 }, on = "skull", face = "top", uv = { -0.62, 0.3 }, sink = 0.1, rot = { 0, 0, 18 }, color = "horn", mat = "smooth" },
		{ "box", { 0.5, 0.4, 0.1 }, on = "skull", face = "top", uv = { 0, -0.3 }, sink = 0.05, color = "blotch" },
		{ "box", { 0.08, 0.08, 0.08 }, on = "snout", face = "front", uv = { 0.5, 0.35 }, color = "black", mat = "smooth", mirror = true },
	},
}
for i = 1, SEGS do
	local s = segs[i]
	local bone, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[bone] = add[bone] or {}
	-- dark back blotch, width alternates so neighbours never share a plane
	table.insert(add[bone], { "box", { s.w * ((i % 2 == 0) and 0.5 or 0.62), s.len * 0.5, (i == 6) and 0.17 or 0.12 }, on = host, face = "top", uv = { 0, 0 }, sink = 0.05, color = "blotch" })
	table.insert(add[bone], { "box", { s.len * 0.85, s.h * 0.26, (i == 6) and 0.12 or ((i % 2 == 0) and 0.15 or 0.11) }, on = host, face = "right", uv = { 0, -0.6 }, sink = 0.05, color = "belly", mirror = true })
end
return {
	archetype = "Crawler",
	name = "HornedViper",
	scale = 1,
	palette = { base = "B48C50", blotch = "6E4E2C", belly = "EADBB2", horn = "4A3420", black = "100C08", white = "F4F4F0" },
	body = { segs = SEGS, len = LEN, w = W, h = H, taper = TAPER, taperFrom = FROM },
	head = { len = 1.05, w = 1.5, h = 0.6, up = 0.06, snout = { len = 0.45, w = 0.85, h = 0.42, v = -0.1 } },
	add = add,
}
