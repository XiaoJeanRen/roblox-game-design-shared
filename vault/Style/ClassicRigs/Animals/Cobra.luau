-- Cobra (v1, 2026-11-27): Crawler template, slither. Tan-brown body with darker bands and a pale belly strip low on
-- each side, a tall raised head end (head lifted on a pale throat), a wide flat hood standing up behind the head (one
-- big plate on Body, a smaller one on Seg1) with a pale spectacle mark on its back, black eyes, red forked tongue.
local SEGS, W, H, LEN, TAPER, FROM = 10, 1.0, 0.85, 1.2, 0.84, 5
-- segment sizes, same formula as the template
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
	Body = {
		{ "box", { 2.4, 0.3, 1.6 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.14, color = "base", name = "hood" },
		{ "box", { 1.6, 0.26, 0.3 }, on = "hood", face = "top", uv = { 0, 0 }, sink = 0.05, color = "base" },
		{ "box", { 1.5, 0.9, 0.1 }, on = "hood", face = "front", uv = { 0, 0.15 }, sink = 0.05, color = "belly" },
		{ "box", { 0.5, 0.42, 0.1 }, on = "hood", face = "back", uv = { 0.32, 0.45 }, sink = 0.05, color = "belly", name = "ring", mirror = true },
		{ "box", { 0.22, 0.2, 0.09 }, on = "ring", face = "back", uv = { 0, 0 }, sink = 0.04, color = "mark", mat = "smooth", mirror = true },
		{ "box", { 0.4, 0.12, 0.13 }, on = "hood", face = "back", uv = { 0, 0.36 }, sink = 0.07, color = "belly" },
	},
	Seg1 = {
		{ "box", { 1.7, 0.3, 0.6 }, on = "seg1", face = "top", uv = { 0, 0.6 }, sink = 0.1, color = "base" },
	},
	Head = {
		{ "box", { 0.9, 0.6, 0.75 }, on = "skull", face = "bottom", uv = { 0, -0.5 }, sink = 0.05, color = "belly" },
		{ "box", { 0.28, 0.28, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
		{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.35, 0.35 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		{ "box", { 0.1, 0.1, 0.08 }, on = "snout", face = "front", uv = { 0.45, 0.35 }, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.2, 0.08, 0.7 }, on = "snout", face = "front", uv = { 0, -0.55 }, sink = 0.1, color = "red", mat = "smooth", name = "tongue" },
		{ "box", { 0.1, 0.08, 0.3 }, on = "tongue", face = "front", uv = { 0.75, 0 }, sink = 0.06, rot = { 0, -25, 0 }, color = "red", mat = "smooth" },
		{ "box", { 0.1, 0.08, 0.3 }, on = "tongue", face = "front", uv = { -0.75, 0 }, sink = 0.06, rot = { 0, 25, 0 }, color = "red", mat = "smooth" },
	},
}
-- pale belly strip low on each side of every segment
for i = 1, SEGS do
	local bone, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[bone] = add[bone] or {}
	table.insert(add[bone], { "box", { segs[i].len * 0.85, segs[i].h * 0.26, (i % 2 == 0) and 0.16 or 0.12 }, on = host, face = "right", uv = { 0, -0.6 }, sink = 0.05, color = "belly", mirror = true })
end
return {
	archetype = "Crawler",
	name = "Cobra",
	scale = 0.9,
	palette = { base = "8A5A30", dark = "5E3A1C", belly = "EBDDB4", mark = "2A180B", black = "100C08", white = "F4F4F0", red = "D2283A" },
	body = { segs = SEGS, len = LEN, w = W, h = H, taper = TAPER, taperFrom = FROM, alt = "dark" },
	head = { len = 1.3, w = 1.2, h = 1.0, up = 0.75, snout = { len = 0.6, w = 0.95, h = 0.6, v = 0.05 },
		jaw = { len = 1.1, w = 1.0, h = 0.25, fwd = 0.2, color = "belly" } },
	add = add,
}
