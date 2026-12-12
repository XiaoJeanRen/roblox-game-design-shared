--!nonstrict
-- Crawler template (2026-11-27): proportions as numbers -> a full ClassicRig spec. Snake, caterpillar, worm.
-- Rest pose: a straight chain of segments lying on the ground, head at the front (-Z). Origin = on the ground under
-- the middle of the chain. The shared Idle bends a snake into an S, so the straight rest pose is only seen in edit mode.
-- Bones match CrawlerAnims.luau: Body (first segment) -> Head (-> optional Jaw), Body -> Seg1 -> Seg2 -> ... (up to Seg12).
-- Named hosts for features: body (first segment), seg1, seg2, ... | skull, snout | jaw.
-- `crawl` picks the shared loop: "slither" (default; side-to-side wave, Archetype "Crawler") or "inch" (up-down wave:
-- caterpillar, worm; Archetype "CrawlerV").
--
-- def = {
--   archetype = "Crawler", name, scale, material, palette, crawl = "slither" | "inch",
--   body = { segs = 6 (segments in all, the first is Body), len (of one segment), w, h, overlap = 0.3,
--            taper = 0.9 (size multiplier per segment), taperFrom = 3 (first segment that shrinks), taperLen = false,
--            pulse = 0 (every second segment is this much smaller: caterpillar), lift = 0 (underside above the ground),
--            color, alt = colour of every second segment, colors = { per-segment colour keys } },
--   head = { len, w, h, up = 0.08 (studs above the first segment's underside), color,
--            snout = { len, w, h, v = -0.1, sink = 0.4, color }, jaw = { len, w, h, fwd = 0.1, color } (own bone) },
--   add = { Body, Head, Jaw, Seg1, Seg2, ... = { parts } }, extraBones = { ... },
-- }
-- The file is Luau: legs, stripes or spikes on every segment are a loop that fills add["Seg" .. i].
local T = {}

function T.make(d)
	local b, h = d.body, d.head
	local add = d.add or {}
	local function with(list, bone)
		for _, p in add[bone] or {} do table.insert(list, p) end
		return list
	end
	local bones = {}
	local n, ov, lift = b.segs or 6, b.overlap or 0.3, b.lift or 0

	-- segment sizes: taper toward the tail, optional pulse, and never the same width / height as the neighbour
	local segs = {}
	for i = 1, n do
		local k = (i >= (b.taperFrom or 3)) and (b.taper or 0.9) ^ (i - (b.taperFrom or 3) + 1) or 1
		local pulse = (i % 2 == 0) and -(b.pulse or 0) or 0
		local s = { w = b.w * k + pulse, h = b.h * k + pulse, len = b.len * (b.taperLen and k or 1) }
		if i > 1 then
			if math.abs(s.w - segs[i - 1].w) < 0.04 then s.w -= 0.1 end
			if math.abs(s.h - segs[i - 1].h) < 0.04 then s.h -= 0.1 end
		end
		segs[i] = s
	end
	local total = -ov * (n - 1)
	for _, s in segs do total += s.len end

	-- chain along +Z; every second segment sits 0.06 higher so the undersides do not share a plane
	local z = -total / 2
	local firstY, firstZ
	for i, s in segs do
		local cy = lift + ((i % 2 == 0) and 0.06 or 0) + s.h / 2
		local cz = z + s.len / 2
		local col = (b.colors and b.colors[i]) or ((i % 2 == 0) and b.alt) or b.color or "base"
		if i == 1 then
			firstY, firstZ = cy, z
			table.insert(bones, { name = "Body", pivot = { 0, cy, cz }, parts = with({
				{ "box", { s.w, s.h, s.len }, { 0, cy, cz }, col, name = "body" },
			}, "Body") })
		else
			local bone = "Seg" .. (i - 1)
			table.insert(bones, { name = bone, parent = (i == 2) and "Body" or ("Seg" .. (i - 2)), pivot = { 0, cy, z + ov / 2 }, parts = with({
				{ "box", { s.w, s.h, s.len }, { 0, cy, cz }, col, name = "seg" .. (i - 1) },
			}, bone) })
		end
		z += s.len - ov
	end

	-- Head (+ optional jaw bone), in front of the first segment
	local hw = (math.abs(h.w - segs[1].w) < 0.04) and (h.w - 0.1) or h.w
	local hy = lift + (h.up or 0.08) + h.h / 2
	if math.abs((hy + h.h / 2) - (firstY + segs[1].h / 2)) < 0.04 then hy += 0.08 end
	local hov = math.min(0.4, h.len * 0.3)
	local hz = firstZ - h.len / 2 + hov
	local hc = h.color or b.color or "base"
	local head = { { "box", { hw, h.h, h.len }, { 0, hy, hz }, hc, name = "skull" } }
	if h.snout then
		local s = h.snout
		table.insert(head, { "box", { s.w, s.h, s.len }, on = "skull", face = "front", uv = { 0, s.v or -0.1 },
			sink = s.len * (s.sink or 0.4), color = s.color or hc, name = "snout" })
	end
	-- the head bone goes right after Body so that segments may not hide it in the bone order
	table.insert(bones, 2, { name = "Head", parent = "Body", pivot = { 0, hy, firstZ + 0.1 }, parts = with(head, "Head") })
	if h.jaw then
		local j = h.jaw
		local jy = hy - h.h / 2 - j.h / 2 + 0.15
		local jz = hz - (j.fwd or 0.1) * h.len
		local jw = (math.abs(j.w - hw) < 0.04) and (j.w - 0.1) or j.w
		table.insert(bones, 3, { name = "Jaw", parent = "Head", pivot = { 0, jy + j.h / 2, jz + j.len / 2 - 0.2 }, parts = with({
			{ "box", { jw, j.h, j.len }, { 0, jy, jz }, j.color or hc, name = "jaw" },
		}, "Jaw") })
	end

	for _, eb in d.extraBones or {} do table.insert(bones, eb) end
	return { name = d.name, archetype = (d.crawl == "inch") and "CrawlerV" or "Crawler", material = d.material or "studs",
		scale = d.scale, palette = d.palette, bones = bones }
end

return T
