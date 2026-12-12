-- Silkworm (v1, 2026-11-27): Crawler template, inching (crawl = "inch"). Fat chalk-white grub: every second segment
-- slimmer so the segment rings read as deep grooves, small dark spots low on each side, tiny brown legs under the
-- front, stubby white prolegs under the rear, a little brown horn standing up on the tail end, a tiny brown head.
local SEGS, W, H, LEN, PULSE, TAPER, FROM = 8, 1.2, 1.0, 0.75, 0.14, 0.8, 7
local segs = {}
for i = 1, SEGS do
	local k = (i >= FROM) and TAPER ^ (i - FROM + 1) or 1
	local p = (i % 2 == 0) and PULSE or 0
	segs[i] = { w = W * k - p, h = H * k - p }
end
local add = {
	Head = {
		{ "box", { 0.1, 0.1, 0.08 }, on = "skull", face = "right", uv = { 0.4, 0.2 }, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.3, 0.12, 0.1 }, on = "skull", face = "front", uv = { 0, -0.5 }, sink = 0.04, color = "white", mat = "smooth" },
	},
}
for i = 1, SEGS do
	local s = segs[i]
	local bone, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[bone] = add[bone] or {}
	-- one dark spot low on each side (alternating sizes so neighbours never share a plane)
	if i < SEGS then
		local sz = (i % 2 == 0) and 0.16 or 0.2
		table.insert(add[bone], { "box", { sz, sz, 0.1 }, on = host, face = "right", uv = { 0, -0.25 }, sink = 0.05, color = "spot", mat = "smooth", mirror = true })
	end
	if i <= 3 then
		table.insert(add[bone], { "box", { 0.12, 0.14, 0.16 }, on = host, face = "bottom", uv = { 0.55, 0 }, sink = 0.04, color = "brown", mat = "smooth", mirror = true })
	elseif i >= 5 then
		table.insert(add[bone], { "box", { 0.22, 0.3, 0.18 }, on = host, face = "bottom", uv = { 0.55, 0 }, sink = 0.04, color = "base", mirror = true })
	end
end
-- tail horn on the last segment, leaning back
table.insert(add["Seg" .. (SEGS - 1)], { "box", { 0.17, 0.17, 0.65 }, on = "seg" .. (SEGS - 1), face = "top", uv = { 0, -0.3 }, sink = 0.1, rot = { 30, 0, 0 }, color = "brown", mat = "smooth" })
return {
	archetype = "Crawler",
	name = "Silkworm",
	crawl = "inch",
	scale = 1,
	palette = { base = "F2EFE6", spot = "3A2E2A", brown = "7A4A26", black = "120C08", white = "F2EFE6" },
	body = { segs = SEGS, len = LEN, w = W, h = H, overlap = 0.12, taper = TAPER, taperFrom = FROM, pulse = PULSE, lift = 0.14 },
	head = { len = 0.5, w = 0.62, h = 0.55, up = 0.18, color = "brown" },
	add = add,
}
