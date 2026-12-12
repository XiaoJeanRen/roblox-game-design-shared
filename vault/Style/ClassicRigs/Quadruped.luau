--!nonstrict
-- Quadruped template (2026-11-26): proportions as numbers -> a full ClassicRig spec.
-- Bones match QuadrupedAnims.luau: Body, Neck, Head, LegF*, LegB*, optional ShinF* / ShinB* (knee), Tail.
-- Named hosts for features (use with `on` / `rel` in add.<Bone>): body, chest, rump | neck | skull, muzzle |
-- leg, sock, shin, hoof | tail.
--
-- def = {
--   archetype = "Quadruped", name, scale, material, palette, bevel = 0.12 (chamfer on the main boxes),
--   body = { len, w, h, color, chest = true, rump = true },
--   leg  = { len (ground to body underside), thick, depth, color, hoofH, hoof = colour, out, inset,
--            knee = true, kneeAt = 0.5, shin = 0.78 (thickness ratio), shinColor,
--            sock = { h, color } (no-knee legs), hind = { thick = 1.05, depth = 1.3, lean = 12 } (multipliers, degrees) },
--   neck = { len, w, d, angle (0 = straight up, 90 = straight forward), at = 0.3, color },
--   head = { w, h, len, pitch (degrees nose-down), color, fwd = 0.22, up = 0.1, muzzle = { w, h, len, color, v = -0.1, sink = 0.5 } },
--   tail = { len, thick, angle (0 = straight down, 90 = straight back, above 90 = raised), color, at = 0.3, tuft = { thick, len, color } },
--   Shaping (added 2026-11-27, all optional; without them the model is plain boxes as before):
--     body.tuck = 0.7            belly height at the rear end (1 = flat belly)
--     neck.taper = 0.75          head end / base
--     neck.inset = 0.1           moves the neck base back from the chest (x body len), so the head sits over the
--                                front of the body instead of out ahead of it
--     head.muzzle.taper = { x, {bottom, top} }   nose end of the muzzle
--     leg.shape = { taper = 0.6 (lower end / top of the upper leg, front-to-back), flare = 1.5 (top depth multiplier),
--                   shoulder = 0.45 (how far the top reaches up the body side, x body h), lean (front upper leg,
--                   + = top forward), shinLean (front shin, + = foot forward), shinTaper = 0.85, hoofSlope = 0.7 }
--                  with shape, the shin's top takes the size of the thigh's lower end (leg.shin is not used)
--                  shape.splay = 40: the thigh tilts outward so the knee stands beside the body (crocodile,
--                  lizard, turtle); needs knee = true
--                  = tapered legs whose wide top lies on the body side like a shoulder / haunch
--     leg.hind.hock = 14         tilts the hind shin (+ = foot forward); with hind.lean it gives the bent hind leg
--     tail.segments = 3, curve = 20 (degrees more per piece, + = curls down), taper = 0.5 (tip / base);
--                  the pieces are named tail, tail2, tail3
--   add = { Body = { parts }, Neck = {...}, Head = {...}, LegF = {...}, ShinF = {...}, LegB = {...}, ShinB = {...}, Tail = {...} },
--   extraBones = { bone tables for extra moving parts (trunk, ears, wings): { name, parent, mirror, pivot = { on = "skull", face, uv }, parts = { ... on = "skull" ... } } },
-- }
local T = {}

local function v3(v) return { v.X, v.Y, v.Z } end

function T.make(d)
	local b, l, n, h, t = d.body, d.leg, d.neck, d.head, d.tail
	local add = d.add or {}
	local function with(list, bone)
		for _, p in add[bone] or {} do table.insert(list, p) end
		return list
	end
	local by = l.len + b.h / 2
	local bones = {}
	local bv = d.bevel -- chamfer size for the main boxes (nil = sharp edges)

	-- Body
	local bc = b.color or "base"
	local body = { { "box", { b.w, b.h, b.len }, { 0, by, 0 }, bc, name = "body", bevel = bv,
		taper = b.tuck and { 1, { b.tuck, 1 }, axis = "z" } or nil } }
	if b.chest then
		table.insert(body, { "box", { b.w + 0.08, b.h * 0.9, b.len * 0.32 }, { 0, by + b.h * 0.12, -b.len * 0.45 }, bc, rot = { 18, 0, 0 }, name = "chest", bevel = bv })
	end
	if b.rump then
		table.insert(body, { "box", { b.w + 0.08, b.h * 0.58, b.len * 0.4 }, { 0, by + b.h * 0.27, b.len * 0.35 }, bc, name = "rump", bevel = bv })
	end
	table.insert(bones, { name = "Body", pivot = { 0, by, 0 }, parts = with(body, "Body") })

	-- Neck
	local na = math.rad(n.angle or 30)
	local nw = (math.abs(n.w - h.w) < 0.04) and (n.w - 0.1) or n.w -- same width as the head would share its side planes
	local ndir = Vector3.new(0, math.cos(na), -math.sin(na))
	local nbase = Vector3.new(0, by + b.h * (n.at or 0.3), -b.len / 2 + n.d * 0.15 + b.len * (n.inset or 0))
	local ncen = nbase + ndir * (n.len / 2 - 0.35)
	local ntop = nbase + ndir * (n.len - 0.35)
	table.insert(bones, { name = "Neck", parent = "Body", pivot = v3(nbase), parts = with({
		{ "box", { nw, n.len, n.d }, v3(ncen), n.color or bc, rot = { -(n.angle or 30), 0, 0 }, name = "neck", bevel = bv,
			taper = n.taper and { n.taper, n.taper } or nil },
	}, "Neck") })

	-- Head
	local hp = math.rad(h.pitch or 0)
	local hf = Vector3.new(0, -math.sin(hp), -math.cos(hp))
	local hu = Vector3.new(0, math.cos(hp), -math.sin(hp))
	local hcen = ntop + hf * (h.len * (h.fwd or 0.22)) + hu * (h.h * (h.up or 0.1))
	local head = { { "box", { h.w, h.h, h.len }, v3(hcen), h.color or bc, rot = { -(h.pitch or 0), 0, 0 }, name = "skull", bevel = bv } }
	if h.muzzle then
		local m = h.muzzle
		table.insert(head, { "box", { m.w, m.h, m.len }, on = "skull", face = "front", uv = { 0, m.v or -0.1 },
			sink = m.len * (m.sink or 0.5), color = m.color or h.color or bc, name = "muzzle", bevel = bv,
			taper = m.taper and { m.taper[1] or 1, m.taper[2] or 1, axis = "-z" } or nil })
	end
	table.insert(bones, { name = "Head", parent = "Neck", pivot = v3(ntop - ndir * 0.3), parts = with(head, "Head") })

	-- Legs
	local tk, dp = l.thick, l.depth or l.thick * 1.15
	local hoofH, out, inset = l.hoofH or 0.45, l.out or 0.1, l.inset or 0.2
	local sh = l.shape -- shaped legs (nil = plain boxes, as before)
	local top = l.len + (sh and b.h * (sh.shoulder or 0.45) or math.min(0.4, b.h * 0.2))
	local lc = l.color or bc
	local hoofCol = l.hoof or ((d.palette and d.palette.hoof) and "hoof") or lc
	local function leg(tag, hind)
		local ltk, ldp = tk * (hind and hind.thick or 1), dp * (hind and hind.depth or 1)
		local leanDeg = (hind and hind.lean) or ((tag == "F") and sh and sh.lean) or 0
		local lean = math.rad(leanDeg)
		local flare = sh and (sh.flare or 1.5) or 1
		local x = b.w / 2 - ltk / 2 + out
		local z = (tag == "F") and (-b.len / 2 + ldp / 2 + inset) or (b.len / 2 - ldp / 2 - inset * 0.5)
		local legTaper = sh and { sh.taperX or 1, sh.taper or 0.6, axis = "-y" } or nil
		local hoofTaper = sh and { 0.9, { sh.hoofSlope or 0.7, 1 } } or nil
		local splayDeg = (l.knee and sh and sh.splay) or 0 -- thigh tilted outward: the knee stands out beside the body
		local sp = math.rad(splayDeg)
		local upv = Vector3.new(-math.sin(sp), math.cos(sp) * math.cos(lean), -math.cos(sp) * math.sin(lean)) -- top leans forward, lower end goes back
		local topP = Vector3.new(x, top, z)
		if l.knee then
			local kneeY = l.len * (l.kneeAt or 0.5)
			local len = (top - kneeY) / (math.cos(lean) * math.cos(sp)) + 0.1
			local cen = topP - upv * (len / 2)
			local knee = topP - upv * (len - 0.15)
			local st = tk * (l.shin or 0.78)
			local shinDeg = (hind and hind.hock) or ((tag == "F") and sh and sh.shinLean) or 0
			local sr = math.rad(shinDeg)
			local down = Vector3.new(0, -math.cos(sr), -math.sin(sr)) -- positive: the foot goes forward
			local sTopP = knee - down * 0.1
			local slen = (sTopP.Y - (hoofH - 0.1)) / math.cos(sr)
			local sCen = sTopP + down * (slen / 2)
			local footZ = (sTopP + down * slen).Z
			local shinTaper = sh and { sh.shinTaper or 0.85, sh.shinTaper or 0.85, axis = "-y" } or nil
			-- shaped legs: the shin starts as wide and deep as the thigh's lower end (a narrower shin under a cut-off
			-- thigh reads as a trouser leg), then thins toward the hoof
			local sw, sd = st, st
			if sh then
				sw = ltk * (sh.taperX or 1) - 0.06
				sd = ldp * flare * (sh.taper or 0.6) - 0.06
				st = math.max(sw, sd) * (sh.shinTaper or 0.85)
			end
			table.insert(bones, { name = "Leg" .. tag, parent = "Body", mirror = true, pivot = { x, l.len + 0.2, z }, parts = with({
				{ "box", { ltk, len, ldp * flare }, v3(cen), lc, rot = { -leanDeg, 0, splayDeg }, name = "leg", bevel = bv, taper = legTaper },
			}, "Leg" .. tag) })
			table.insert(bones, { name = "Shin" .. tag, parent = "Leg" .. tag, mirror = true, pivot = { knee.X, knee.Y, knee.Z }, parts = with({
				{ "box", { sw, slen, sd }, { knee.X, sCen.Y, sCen.Z }, l.shinColor or lc, rot = { shinDeg, 0, 0 }, name = "shin", bevel = bv, taper = shinTaper },
				{ "box", { st + 0.2, hoofH, st + 0.26 }, { knee.X, hoofH / 2, footZ - 0.06 }, hoofCol, name = "hoof", bevel = bv, taper = hoofTaper },
			}, "Shin" .. tag) })
		else
			local bot = hoofH - 0.1
			if not sh then leanDeg, lean, upv = 0, 0, Vector3.new(0, 1, 0) end -- plain single-piece legs always stood straight
			local len = (top - bot) / math.cos(lean)
			local cen = topP - upv * (len / 2)
			local footZ = (topP - upv * len).Z
			local parts = { { "box", { ltk, len, ldp * flare }, v3(cen), lc, rot = (leanDeg ~= 0) and { -leanDeg, 0, 0 } or nil, name = "leg", bevel = bv, taper = legTaper } }
			if l.sock then
				table.insert(parts, { "box", { ltk + 0.08, l.sock.h, ldp + 0.08 }, { x, hoofH + l.sock.h / 2 - 0.05, footZ }, l.sock.color, name = "sock" })
			end
			table.insert(parts, { "box", { ltk + 0.14, hoofH, ldp + 0.14 }, { x, hoofH / 2, footZ }, hoofCol, name = "hoof", bevel = bv, taper = hoofTaper })
			table.insert(bones, { name = "Leg" .. tag, parent = "Body", mirror = true, pivot = { x, l.len + 0.2, z }, parts = with(parts, "Leg" .. tag) })
		end
	end
	leg("F", nil)
	leg("B", l.hind or (sh and {}) or nil)

	-- Tail
	if t then
		local ta = math.rad(t.angle or 20)
		local tdir = Vector3.new(0, -math.cos(ta), math.sin(ta))
		local tbase = Vector3.new(0, by + b.h * (t.at or 0.3), b.len / 2 - 0.1)
		local tail = {}
		local segs = t.segments or 1
		if segs <= 1 then
			table.insert(tail, { "box", { t.thick, t.len, t.thick }, v3(tbase + tdir * (t.len / 2 - 0.25)), t.color or bc, rot = { -(t.angle or 20), 0, 0 }, name = "tail" })
		else
			-- a chain: each piece turns `curve` degrees more than the last (positive = curls down) and thins toward the tip
			local ratio = (t.taper or 1) ^ (1 / segs)
			local pos, thick = tbase, t.thick
			for i = 1, segs do
				local ang = (t.angle or 20) - (t.curve or 0) * (i - 1)
				local ar = math.rad(ang)
				local dir = Vector3.new(0, -math.cos(ar), math.sin(ar))
				local len = t.len / segs + 0.2
				table.insert(tail, { "box", { thick, len, thick }, v3(pos + dir * (len / 2 - 0.1)), t.color or bc, rot = { -ang, 0, 0 },
					name = (i == 1) and "tail" or ("tail" .. i), taper = (ratio < 0.999) and { ratio, ratio, axis = "-y" } or nil })
				pos += dir * (len - 0.2)
				thick *= ratio
			end
		end
		if t.tuft then
			local last = (segs <= 1) and "tail" or ("tail" .. segs)
			local lastLen = (segs <= 1) and t.len or (t.len / segs + 0.2)
			table.insert(tail, { "box", { t.tuft.thick, t.tuft.len, t.tuft.thick }, { 0, -lastLen / 2 + t.tuft.len / 2 - 0.15, 0 }, t.tuft.color or t.color or bc, rel = last })
		end
		table.insert(bones, { name = "Tail", parent = "Body", pivot = v3(tbase), parts = with(tail, "Tail") })
	end

	for _, eb in d.extraBones or {} do table.insert(bones, eb) end
	-- splayed legs get their own walk: Archetype "QuadrupedS" (QuadrupedAnims.sets)
	local arch = (l.knee and l.shape and (l.shape.splay or 0) > 0) and "QuadrupedS" or d.archetype
	return { name = d.name, archetype = arch, material = d.material or "studs", scale = d.scale, palette = d.palette, bones = bones }
end

return T
