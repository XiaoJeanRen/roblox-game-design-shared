--!nonstrict
-- Swimmer template (2026-11-27): proportions as numbers -> a full ClassicRig spec. Fish, shark, whale, dolphin.
-- Rest pose: body level, floating `float` studs above the ground, no legs. Origin = on the ground under the body centre.
-- Bones match SwimmerAnims.luau: Body, Head, Tail, FinR / FinL; optional leaves Jaw, Tail2.
-- Named hosts for features: body, belly, dorsal | skull, snout | jaw | tail | tail2 | fluke (on the last tail bone) | fin.
-- `swim` picks the shared swim loop: "side" (default; fish, shark: the tail beats left-right, use a vertical fluke)
-- or "updown" (whale, dolphin: the tail beats up-down, use a level fluke). It is stored as the model's Archetype
-- attribute ("Swimmer" / "SwimmerV"), which is how the animation set is chosen.
--
-- def = {
--   archetype = "Swimmer", name, scale, material, palette, swim = "side" | "updown",
--   body = { len, w, h, float = 1.2, color, belly = { color, h = 0.4 (share of the body height) } },
--   head = { len, w, h, up = 0 (centre offset, share of body h), color,
--            snout = { len, w, h, v = -0.1, sink = 0.4, color }, jaw = { len, w, h, fwd = 0.15, color } (own bone) },
--   tail = { len, w, h, up = 0, color, seg2 = { len, w, h, up = 0, color } },
--   fluke = { span, len, t, level = false (true = whale-style, lying flat), fork = 30 (degrees each lobe leans back; 0 = one plate), color },
--   fin  = { len (outward), w (front to back), t, at = 0.3 (along the body, 0 = front), v = -0.5 (-1 bottom .. 1 top),
--            droop = 25, sweep = 25 (degrees down / back), color },
--   dorsal = { h, len, t, at = 0.45, shape = "wedge" | "box", spin = 0 (180 = tall at the front, a sail), color },
--   add = { Body, Head, Jaw, Tail, Tail2, Fin = { parts } }, extraBones = { ... },
-- }
local T = {}

local function v3(v) return { v.X, v.Y, v.Z } end
-- two bones must not share a face plane: nudge a size that matches its neighbour's
local function apart(a, b) return (math.abs(a - b) < 0.04) and (a - 0.1) or a end

function T.make(d)
	local b, h, t, f, fl, ds = d.body, d.head, d.tail, d.fin, d.fluke, d.dorsal
	local add = d.add or {}
	local function with(list, bone)
		for _, p in add[bone] or {} do table.insert(list, p) end
		return list
	end
	local bones = {}
	local bc = b.color or "base"
	local cy = (b.float or 1.2) + b.h / 2

	-- Body (+ belly panel, dorsal fin)
	local body = { { "box", { b.w, b.h, b.len }, { 0, cy, 0 }, bc, name = "body" } }
	if b.belly then
		local bh = b.h * (b.belly.h or 0.4)
		table.insert(body, { "box", { b.w + 0.08, bh, b.len - 0.3 }, { 0, cy - b.h / 2 + bh / 2 - 0.04, 0 }, b.belly.color, name = "belly" })
	end
	if ds then
		table.insert(body, { ds.shape or "wedge", { ds.t, ds.len, ds.h }, on = "body", face = "top", uv = { 0, 1 - 2 * (ds.at or 0.45) },
			sink = 0.06, spin = ds.spin, color = ds.color or bc, name = "dorsal" })
	end
	table.insert(bones, { name = "Body", pivot = { 0, cy, 0 }, parts = with(body, "Body") })

	-- Head (+ optional jaw bone)
	local hw, hh = apart(h.w, b.w), apart(h.h, b.h)
	local hy = cy + (h.up or 0) * b.h
	local hov = math.min(0.4, h.len * 0.3)
	local hz = -(b.len / 2 + h.len / 2 - hov)
	local head = { { "box", { hw, hh, h.len }, { 0, hy, hz }, h.color or bc, name = "skull" } }
	if h.snout then
		local s = h.snout
		table.insert(head, { "box", { s.w, s.h, s.len }, on = "skull", face = "front", uv = { 0, s.v or -0.1 },
			sink = s.len * (s.sink or 0.4), color = s.color or h.color or bc, name = "snout" })
	end
	table.insert(bones, { name = "Head", parent = "Body", pivot = { 0, hy, -b.len / 2 + 0.1 }, parts = with(head, "Head") })
	if h.jaw then
		local j = h.jaw
		local jy = hy - hh / 2 - j.h / 2 + 0.15
		local jz = hz - (j.fwd or 0.15) * h.len
		table.insert(bones, { name = "Jaw", parent = "Head", pivot = { 0, jy + j.h / 2, jz + j.len / 2 - 0.2 }, parts = with({
			{ "box", { apart(j.w, hw), j.h, j.len }, { 0, jy, jz }, j.color or h.color or bc, name = "jaw" },
		}, "Jaw") })
	end

	-- Tail (+ optional second segment); the fluke sits on the last one
	local tw, th = apart(t.w, b.w), apart(t.h, b.h)
	local ty = cy + (t.up or 0) * b.h
	local tov = math.min(0.4, t.len * 0.3)
	local tz = b.len / 2 + t.len / 2 - tov
	local tail = { { "box", { tw, th, t.len }, { 0, ty, tz }, t.color or bc, name = "tail" } }
	local last, lastHost, endZ, endY, lastCol = tail, "tail", tz + t.len / 2, ty, t.color or bc
	local tail2
	if t.seg2 then
		local s = t.seg2
		local sy = ty + (s.up or 0) * b.h
		local sov = math.min(0.35, s.len * 0.3)
		local sz = endZ + s.len / 2 - sov
		tail2 = { { "box", { apart(s.w, tw), apart(s.h, th), s.len }, { 0, sy, sz }, s.color or t.color or bc, name = "tail2" } }
		last, lastHost, endZ, endY, lastCol = tail2, "tail2", sz + s.len / 2, sy, s.color or t.color or bc
	end
	if fl then
		local fork, col = fl.fork or 30, fl.color or lastCol
		local z = endZ + fl.len / 2 - 0.3
		if fork == 0 then
			local size = fl.level and { fl.span, fl.t, fl.len } or { fl.t, fl.span, fl.len }
			table.insert(last, { "box", size, { 0, endY, z }, col, name = "fluke" })
		else
			-- two lobes leaning back from the tail end; "fluke" names the first one
			local half = fl.span / 2 + 0.2
			local off = half / 2 - 0.25
			local back = math.sin(math.rad(fork)) * half / 2
			if fl.level then
				table.insert(last, { "box", { half, fl.t, fl.len }, { off, endY, z + back }, col, rot = { 0, -fork, 0 }, name = "fluke", mirror = true })
			else
				table.insert(last, { "box", { fl.t, half, fl.len }, { 0, endY + off, z + back }, col, rot = { fork, 0, 0 }, name = "fluke" })
				table.insert(last, { "box", { fl.t, half, fl.len }, { 0, endY - off, z + back }, col, rot = { -fork, 0, 0 }, name = "fluke2" })
			end
		end
	end
	table.insert(bones, { name = "Tail", parent = "Body", pivot = { 0, ty, b.len / 2 - 0.1 }, parts = with(tail, "Tail") })
	if tail2 then
		table.insert(bones, { name = "Tail2", parent = "Tail", pivot = { 0, ty, tz + t.len / 2 - 0.1 }, parts = with(tail2, "Tail2") })
	end

	-- Side fins (one bone a side)
	if f then
		local sweep, droop = f.sweep or 25, f.droop or 25
		local px, py, pz = b.w / 2 - 0.05, cy + (f.v or -0.5) * b.h / 2, -b.len / 2 + (f.at or 0.3) * b.len
		local dir = CFrame.fromOrientation(0, math.rad(-sweep), math.rad(-droop)):VectorToWorldSpace(Vector3.new(f.len / 2 - 0.15, 0, 0))
		table.insert(bones, { name = "Fin", parent = "Body", mirror = true, pivot = { px, py, pz }, parts = with({
			{ "box", { f.len, f.t, f.w }, { px + dir.X, py + dir.Y, pz + dir.Z }, f.color or bc, rot = { 0, -sweep, -droop }, name = "fin" },
		}, "Fin") })
	end

	for _, eb in d.extraBones or {} do table.insert(bones, eb) end
	return { name = d.name, archetype = (d.swim == "updown") and "SwimmerV" or "Swimmer", material = d.material or "studs",
		scale = d.scale, palette = d.palette, bones = bones }
end

return T
