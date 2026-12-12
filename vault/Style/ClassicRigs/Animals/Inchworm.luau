-- Inchworm (v1, 2026-11-27): Crawler template, inching (crawl = "inch"). Thin bright lime-green looper of many small
-- segments (no taper; every second segment a bit slimmer), a pale yellow line low on each side, three pairs of tiny
-- dark legs under the front segments and two pairs of clasping prolegs under the tail end, a tiny head with black eyes.
local SEGS, W, H, LEN, PULSE = 11, 0.55, 0.5, 0.6, 0.14
local add = {
	Head = {
		{ "box", { 0.14, 0.14, 0.08 }, on = "skull", face = "right", uv = { 0.3, 0.25 }, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.2, 0.06, 0.08 }, on = "skull", face = "front", uv = { 0, -0.4 }, sink = 0.03, color = "dark", mat = "smooth" },
	},
}
for i = 1, SEGS do
	local s = { w = W - ((i % 2 == 0) and PULSE or 0), h = H - ((i % 2 == 0) and PULSE or 0) }
	local bone, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[bone] = add[bone] or {}
	-- pale side line, thickness alternates so neighbours do not share a plane
	table.insert(add[bone], { "box", { LEN * 0.8, 0.08, (i % 2 == 0) and 0.13 or 0.1 }, on = host, face = "right", uv = { 0, -0.35 }, sink = 0.05, color = "line", mirror = true })
	-- legs: true legs under the first three segments, prolegs under the last two
	if i <= 3 or i >= SEGS - 1 then
		local big = i >= SEGS - 1
		table.insert(add[bone], { "box", { big and 0.16 or 0.12, big and 0.22 or 0.14, 0.22 }, on = host, face = "bottom", uv = { 0.62, 0 }, sink = 0.04, color = "dark", mirror = true })
	end
end
return {
	archetype = "Crawler",
	name = "Inchworm",
	crawl = "inch",
	scale = 1,
	palette = { base = "8EE01C", line = "E8F57A", dark = "3E6A12", black = "101408" },
	body = { segs = SEGS, len = LEN, w = W, h = H, overlap = 0.15, taperFrom = 99, pulse = PULSE, lift = 0.16 },
	head = { len = 0.42, w = 0.44, h = 0.4, up = 0.2, color = "base" },
	add = add,
}
