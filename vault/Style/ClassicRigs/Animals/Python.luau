-- Python (v1, 2026-11-27): Crawler template, slither. The biggest crawler: very thick heavy tan body of 11 long
-- segments, big brown saddle patches with dark edges (on the back of even segments, on the sides of odd ones), a pale
-- belly strip low on each side, a small head with a dark arrow mark, amber slit eyes and a pale jaw.
local SEGS, W, H, LEN, TAPER, FROM = 11, 2.1, 1.6, 1.4, 0.88, 7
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
	Head = {
		{ "box", { 0.3, 0.24, 0.1 }, on = "skull", face = "right", uv = { 0.4, 0.4 }, color = "amber", mat = "smooth", name = "eye", mirror = true },
		{ "box", { 0.08, 0.22, 0.09 }, on = "eye", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.3, 0.9, 0.12 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.06, color = "edge", name = "arrow" },
		{ "box", { 0.5, 0.5, 0.12 }, on = "skull", face = "top", uv = { 0, 0.45 }, sink = 0.07, rot = { 0, 45, 0 }, color = "edge" },
		{ "box", { 0.1, 0.1, 0.08 }, on = "snout", face = "front", uv = { 0.5, 0.35 }, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.16, 0.08, 0.5 }, on = "snout", face = "front", uv = { 0, -0.55 }, sink = 0.1, color = "tongue", mat = "smooth", name = "tongue" },
		{ "box", { 0.08, 0.08, 0.24 }, on = "tongue", face = "front", uv = { 0.75, 0 }, sink = 0.06, rot = { 0, -25, 0 }, color = "tongue", mat = "smooth" },
		{ "box", { 0.08, 0.08, 0.24 }, on = "tongue", face = "front", uv = { -0.75, 0 }, sink = 0.06, rot = { 0, 25, 0 }, color = "tongue", mat = "smooth" },
	},
}
for i = 1, SEGS do
	local s = segs[i]
	local b, host = (i == 1) and "Body" or ("Seg" .. (i - 1)), (i == 1) and "body" or ("seg" .. (i - 1))
	add[b] = add[b] or {}
	local list = add[b]
	-- pale belly strip low on each side (alternating thickness so neighbours never share a plane)
	local t = 0.12
	for _, try in { 0.12, 0.16, 0.2, 0.24 } do
		t = try
		local x, clear = s.w / 2 + try - 0.05, true
		for _, j in { i - 1, i + 1 } do
			if segs[j] and math.abs(segs[j].w / 2 - x) < 0.02 then clear = false end
		end
		if clear then break end
	end
	-- strip bottom 0.12 above this segment's underside (never on a neighbour's underside plane)
	local sh = s.h * 0.22
	local v = (-s.h / 2 + 0.12 + sh / 2) / (s.h / 2)
	table.insert(list, { "box", { s.len * 0.85, sh, t }, on = host, face = "right", uv = { 0, v }, sink = 0.05, color = "belly", mirror = true })
	if i % 2 == 0 then
		-- saddle on the back: dark edge with the brown patch on it; its top must not meet a neighbour's top plane
		local top = 0.06 + s.h
		local st = 0.14
		for _, try in { 0.14, 0.2, 0.26 } do
			st = try
			local y, clear = top + try - 0.07, true
			for _, j in { i - 1, i + 1 } do
				if segs[j] and math.abs(segs[j].h - y) < 0.02 then clear = false end
			end
			if clear then break end
		end
		table.insert(list, { "box", { s.w * 0.8, s.len * 0.74, st }, on = host, face = "top", uv = { 0, 0 }, sink = 0.07, color = "edge", name = "sad" })
		table.insert(list, { "box", { s.w * 0.62, s.len * 0.56, 0.1 }, on = "sad", face = "top", uv = { 0, 0 }, sink = 0.05, color = "brown" })
	else
		-- big patch on each side
		table.insert(list, { "box", { s.len * 0.74, s.h * 0.5, 0.14 }, on = host, face = "right", uv = { 0, 0.18 }, sink = 0.07, color = "edge", name = "side", mirror = true })
		table.insert(list, { "box", { s.len * 0.56, s.h * 0.34, 0.1 }, on = "side", face = "right", uv = { 0, 0 }, sink = 0.05, color = "brown", mirror = true })
	end
end
return {
	archetype = "Crawler",
	name = "Python",
	scale = 0.9,
	palette = { base = "8F7040", brown = "5E3414", edge = "1E140A", belly = "EADCB4", amber = "D9A030", black = "120C08", tongue = "3A1A1C" },
	body = { segs = SEGS, len = LEN, w = W, h = H, overlap = 0.35, taper = TAPER, taperFrom = FROM },
	head = { len = 1.3, w = 1.2, h = 0.95, up = 0.12, snout = { len = 0.6, w = 0.9, h = 0.6, v = 0 },
		jaw = { len = 1.2, w = 1.0, h = 0.25, fwd = 0.15, color = "belly" } },
	add = add,
}
