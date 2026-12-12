-- Millipede (v1, 2026-11-27): Crawler template, slither, lifted on its legs (body.lift). Thirteen short, tall, even
-- dark-brown segments (no taper: very regular), each with a smooth glossy cap on top, a pale ring at its back edge and
-- two pairs of tiny pale legs angled down and out. Blunt round head with a smooth cap, tiny eyes, short feelers.
local SEGS, W, H, LEN = 13, 0.85, 0.75, 0.65
-- segment sizes, same formula as the template (no taper: neighbours alternate 0.1 smaller)
local segs = {}
for i = 1, SEGS do
	local s = { w = W, h = H, len = LEN }
	if i > 1 then
		if math.abs(s.w - segs[i - 1].w) < 0.04 then s.w -= 0.1 end
		if math.abs(s.h - segs[i - 1].h) < 0.04 then s.h -= 0.1 end
	end
	segs[i] = s
end
local add = {
	Head = {
		{ "box", { 0.5, 0.42, 0.12 }, on = "skull", face = "front", uv = { 0, 0.1 }, sink = 0.05, color = "base", mat = "smooth" },
		{ "box", { 0.13, 0.13, 0.08 }, on = "skull", face = "right", uv = { 0.45, 0.35 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.3, 0.12, 0.1 }, on = "skull", face = "front", uv = { 0, -0.6 }, sink = 0.04, color = "pale", mat = "smooth" },
		{ "box", { 0.08, 0.08, 0.5 }, on = "skull", face = "front", uv = { 0.75, 0.45 }, sink = 0.1, rot = { 15, 28, 0 }, color = "pale" },
		{ "box", { 0.08, 0.08, 0.5 }, on = "skull", face = "front", uv = { -0.75, 0.45 }, sink = 0.1, rot = { 15, -28, 0 }, color = "pale" },
	},
}
for i = 1, SEGS do
	local s = segs[i]
	local b, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[b] = add[b] or {}
	local list = add[b]
	-- glossy cap on the front part of the top, pale ring around the back edge
	table.insert(list, { "box", { s.w * 0.7, s.len * 0.42, 0.12 }, on = host, face = "top", uv = { 0, 0.4 }, sink = 0.05, color = "base", mat = "smooth" })
	table.insert(list, { "box", { s.w + 0.08, s.h + 0.08, 0.07 }, { 0, 0, s.len / 2 - 0.19 }, "pale", rel = host })
	-- two pairs of tiny legs, down and out
	for _, u in { 0.5, 0.1 } do
		table.insert(list, { "box", { 0.1, 0.1, 0.6 }, on = host, face = "right", uv = { u, -0.7 }, sink = 0.15, rot = { 0, 0, -50 }, color = "leg", mirror = true })
	end
end
return {
	archetype = "Crawler",
	name = "Millipede",
	scale = 0.8,
	palette = { base = "3B2416", pale = "CFA87C", leg = "8E6A48", black = "100A06" },
	body = { segs = SEGS, len = LEN, w = W, h = H, overlap = 0.12, taperFrom = 99, lift = 0.22 },
	head = { len = 0.6, w = 0.7, h = 0.62, up = 0.05 },
	add = add,
}
