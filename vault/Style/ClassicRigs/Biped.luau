--!nonstrict
-- Biped template (2026-11-26): proportions as numbers -> a full ClassicRig spec. Origin = on the ground under the hips.
-- Bones match BipedAnims.luau: Body, Neck, Head, LegR / LegL; optional leaves ShinR / ShinL (knee), ArmR / ArmL
-- (arms, wings, flippers), Jaw, Tail, Tail2.
-- Named hosts for features: body | neck | skull, muzzle | jaw | leg, shin, foot | arm, hand | tail | tail2.
-- The body box is {w, h along the spine, d}. With lean > 0 its faces turn with it: at lean ~70-90 (bird, dinosaur)
-- body "back" = the animal's back (faces up), "front" = belly, "top" = chest end, "bottom" = rear end.
-- The tail box is turned too: its "top" face is the base (inside the body), its "bottom" face is the free tip, and
-- on its front / back faces v = -1 is the tip.
--
-- def = {
--   archetype = "Biped", name, scale, material, palette, gait = "hop" (both legs together: Archetype BipedH, hop walk), bevel = 0.12 (chamfer on the main boxes),
--   body = { w, h, d, lean (0 = upright, 90 = spine level, head end forward), hipAt = 0.15 (hip position along the spine, 0 = rear end), color },
--   leg  = { len (hip height above ground; for a leaning body keep it above d / 2), thick, depth, x, out, color,
--            knee = true, kneeAt = 0.5, shin = 0.78, shinColor, footLen, footH, foot = colour },
--   neck = { len, w, d, angle (0 = straight up), rise = 0 (0..1, moves the base toward the body's back face), color },
--   head = { w, h, len, pitch, color, fwd = 0.22, up = 0.1, muzzle = { w, h, len, color, v, sink },
--            jaw = { w, h, len, fwd = 0.2, color } (own bone) },
--   arm  = { len, thick, depth, at = 0.8 (along the spine), angle (0 = straight down, + forward, - back), sink = 0.1, color, hand = { size, color } },
--   tail = { len, w, t, angle (0 = straight down, 90 = straight back, 135 = up and back), rise = 0, color, seg2 = { len, w, t, angle, color } },
--   Shaping (added 2026-11-27, all optional; without them the model is plain boxes as before):
--     neck.taper = 0.7           head end / base
--     neck.angles = { 25, -10, -30 }   a chain of pieces, each at its own angle from straight up (+ = forward): an
--                                S-curve or an arch; the pieces are named neck, neck2, neck3 (`angle` then only places the base)
--     leg.shape = { taper = 0.6 (lower end / top of the thigh, front-to-back), flare = 1.5 (top depth multiplier),
--                   lean (thigh, + = top forward so the knee goes back), shinLean (+ = foot forward), shinTaper = 0.85 }
--                  needs knee = true; lean + shinLean give the bent bird or dinosaur leg (both negative: knee
--                  forward, ankle back = kangaroo)
--                  shinFit = true: the shin starts at the size of the thigh's lower end (no step at the knee);
--                  footTaper = { x, { bottom, top } }: toe end of the foot, e.g. { 0.75, { 1, 0.4 } } = a wedge
--                  that is tall at the heel and low and narrow at the toes, flat sole
--     body.taper = { x, z }      head end of the body box (a pair { front, back } keeps one side flat: sloped back,
--                                flat belly); head.muzzle.taper = { x, { bottom, top } } nose end
--     arm.taper = 0.8 (lower end), arm.elbow = { len, angle = 60, thick = 0.9, taper = 0.85 } forearm piece at its
--                                own angle (host "forearm"; the hand moves to its end)
--     tail.taper, tail.seg2.taper   tip end / base of that piece
--   add = { Body, Neck, Head, Jaw, Leg, Shin, Arm, Tail, Tail2 = { parts } }, extraBones = { bone tables for extra moving parts: { name, parent, mirror, pivot = { on = "skull", face, uv }, parts = { ... } } },
-- }
local T = {}

local function v3(v) return { v.X, v.Y, v.Z } end

function T.make(d)
	local b, l, n, h, a, t = d.body, d.leg, d.neck, d.head, d.arm, d.tail
	local add = d.add or {}
	local function with(list, bone)
		for _, p in add[bone] or {} do table.insert(list, p) end
		return list
	end
	local bones = {}
	local bc = b.color or "base"

	-- Body
	local leanDeg = b.lean or 0
	local lean = math.rad(leanDeg)
	local spine = Vector3.new(0, math.cos(lean), -math.sin(lean))
	local backN = Vector3.new(0, math.sin(lean), math.cos(lean))
	local hip = Vector3.new(0, l.len, 0)
	local bcen = hip + spine * ((0.5 - (b.hipAt or 0.15)) * b.h)
	table.insert(bones, { name = "Body", pivot = v3(hip), parts = with({
		{ "box", { b.w, b.h, b.d }, v3(bcen), bc, rot = { -leanDeg, 0, 0 }, name = "body", taper = b.taper },
	}, "Body") })

	-- Neck
	local na = math.rad(n.angle or 0)
	local nw = (math.abs(n.w - h.w) < 0.04) and (n.w - 0.1) or n.w -- same width as the head would share its side planes
	local ndir = Vector3.new(0, math.cos(na), -math.sin(na))
	local nbase = bcen + spine * (b.h / 2 - math.min(0.4, b.h * 0.15)) + backN * ((n.rise or 0) * b.d / 2)
	local ntop = nbase + ndir * (n.len - 0.3)
	local neck = {}
	if n.angles then
		-- a chain of pieces, each at its own angle from straight up (+ = leaning forward): S-curved and arched necks
		local count = #n.angles
		local ratio = (n.taper or 1) ^ (1 / count)
		local pos, w, dd = nbase - ndir * 0.3, nw, n.d
		for i, ang in n.angles do
			local ar = math.rad(ang)
			local dir = Vector3.new(0, math.cos(ar), -math.sin(ar))
			local len = n.len / count + 0.2
			table.insert(neck, { "box", { w, len, dd }, v3(pos + dir * (len / 2 - 0.1)), n.color or bc, rot = { -ang, 0, 0 },
				name = (i == 1) and "neck" or ("neck" .. i), taper = (ratio < 0.999) and { ratio, ratio } or nil })
			pos += dir * (len - 0.2)
			w, dd = w * ratio, dd * ratio
			ndir = dir
		end
		ntop = pos
	else
		table.insert(neck, { "box", { nw, n.len, n.d }, v3(nbase + ndir * (n.len / 2 - 0.3)), n.color or bc, rot = { -(n.angle or 0), 0, 0 }, name = "neck",
			taper = n.taper and { n.taper, n.taper } or nil })
	end
	table.insert(bones, { name = "Neck", parent = "Body", pivot = v3(nbase), parts = with(neck, "Neck") })

	-- Head (+ optional jaw bone)
	local hp = math.rad(h.pitch or 0)
	local hf = Vector3.new(0, -math.sin(hp), -math.cos(hp))
	local hu = Vector3.new(0, math.cos(hp), -math.sin(hp))
	local hcen = ntop + hf * (h.len * (h.fwd or 0.22)) + hu * (h.h * (h.up or 0.1))
	local head = { { "box", { h.w, h.h, h.len }, v3(hcen), h.color or bc, rot = { -(h.pitch or 0), 0, 0 }, name = "skull" } }
	if h.muzzle then
		local m = h.muzzle
		table.insert(head, { "box", { m.w, m.h, m.len }, on = "skull", face = "front", uv = { 0, m.v or -0.1 },
			sink = m.len * (m.sink or 0.5), color = m.color or h.color or bc, name = "muzzle",
				taper = m.taper and { m.taper[1] or 1, m.taper[2] or 1, axis = "-z" } or nil })
	end
	table.insert(bones, { name = "Head", parent = "Neck", pivot = v3(ntop - ndir * 0.25), parts = with(head, "Head") })
	if h.jaw then
		local j = h.jaw
		local jcen = hcen - hu * (h.h / 2 + j.h / 2 - 0.15) + hf * ((j.fwd or 0.2) * h.len)
		table.insert(bones, { name = "Jaw", parent = "Head", pivot = v3(jcen - hf * (j.len / 2 - 0.2) + hu * (j.h / 2)), parts = with({
			{ "box", { j.w, j.h, j.len }, v3(jcen), j.color or h.color or bc, rot = { -(h.pitch or 0), 0, 0 }, name = "jaw" },
		}, "Jaw") })
	end

	-- Legs
	local tk, dp = l.thick, l.depth or l.thick
	local footH, footLen = l.footH or 0.4, l.footLen or dp * 1.6
	local x = l.x or (b.w / 2 - tk / 2 + (l.out or 0.06)) -- never flush with the body side
	local top = l.len + 0.35
	local lc = l.color or bc
	local sh = l.shape
	if l.knee and sh then
		-- shaped legs: tapered thigh with a wide top, tilted thigh and shin (lean + shinLean give the bent bird leg)
		local kneeY = l.len * (l.kneeAt or 0.5)
		local st = tk * (l.shin or 0.78)
		local leanDeg, shinDeg = sh.lean or 0, sh.shinLean or 0
		local lean, sr = math.rad(leanDeg), math.rad(shinDeg)
		local upv = Vector3.new(0, math.cos(lean), -math.sin(lean)) -- + = top forward, knee goes back
		local topP = Vector3.new(x, top, 0)
		local len = (top - kneeY) / math.cos(lean) + 0.1
		local knee = topP - upv * (len - 0.15)
		local down = Vector3.new(0, -math.cos(sr), -math.sin(sr)) -- + = foot goes forward
		local sTopP = knee - down * 0.1
		local slen = (sTopP.Y - (footH - 0.1)) / math.cos(sr)
		local sCen = sTopP + down * (slen / 2)
		local footZ = (sTopP + down * slen).Z
			local stp = sh.shinTaper or 0.85
		local sw, sd = st, st
		if sh.shinFit then -- the shin starts at the size of the thigh's lower end and thins to the ankle
			sw, sd = tk * (sh.taperX or 1) - 0.06, dp * (sh.flare or 1.5) * (sh.taper or 0.6) - 0.06
			st = math.max(sw, sd) * stp
		end
		local ft = sh.footTaper
		table.insert(bones, { name = "Leg", parent = "Body", mirror = true, pivot = { x, l.len, 0 }, parts = with({
			{ "box", { tk, len, dp * (sh.flare or 1.5) }, v3(topP - upv * (len / 2)), lc, rot = { -leanDeg, 0, 0 }, name = "leg",
				taper = { sh.taperX or 1, sh.taper or 0.6, axis = "-y" } },
		}, "Leg") })
		table.insert(bones, { name = "Shin", parent = "Leg", mirror = true, pivot = { x, knee.Y, knee.Z }, parts = with({
			{ "box", { sw, slen, sd }, { x, sCen.Y, sCen.Z }, l.shinColor or lc, rot = { shinDeg, 0, 0 }, name = "shin", taper = { stp, stp, axis = "-y" } },
			{ "box", { st + 0.25, footH, footLen }, { x, footH / 2, footZ - (footLen - st) * 0.4 }, l.foot or lc, name = "foot",
				taper = ft and { ft[1] or 1, ft[2] or 1, axis = "-z" } or nil },
		}, "Shin") })
	elseif l.knee then
		local kneeY = l.len * (l.kneeAt or 0.5)
		local st = tk * (l.shin or 0.78)
		table.insert(bones, { name = "Leg", parent = "Body", mirror = true, pivot = { x, l.len, 0 }, parts = with({
			{ "box", { tk, top - kneeY + 0.1, dp }, { x, (top + kneeY - 0.1) / 2, 0 }, lc, name = "leg" },
		}, "Leg") })
		table.insert(bones, { name = "Shin", parent = "Leg", mirror = true, pivot = { x, kneeY, 0 }, parts = with({
			{ "box", { st, kneeY + 0.1 - (footH - 0.1), st }, { x, (kneeY + footH) / 2, 0 }, l.shinColor or lc, name = "shin" },
			{ "box", { st + 0.25, footH, footLen }, { x, footH / 2, -(footLen - st) * 0.4 }, l.foot or lc, name = "foot" },
		}, "Shin") })
	else
		table.insert(bones, { name = "Leg", parent = "Body", mirror = true, pivot = { x, l.len, 0 }, parts = with({
			{ "box", { tk, top - (footH - 0.1), dp }, { x, (top + footH - 0.1) / 2, 0 }, lc, name = "leg" },
			{ "box", { tk + 0.25, footH, footLen }, { x, footH / 2, -(footLen - dp) * 0.4 }, l.foot or lc, name = "foot" },
		}, "Leg") })
	end

	-- Arms / wings / flippers
	if a then
		local aa = math.rad(a.angle or 0)
		local adir = Vector3.new(0, -math.cos(aa), -math.sin(aa))
		local sh = bcen + spine * (((a.at or 0.8) - 0.5) * b.h)
		local ax = b.w / 2 + a.thick / 2 - (a.sink or 0.1)
		local acen = sh + adir * (a.len / 2 - 0.25)
		local arm = { { "box", { a.thick, a.len, a.depth or a.thick }, { ax, acen.Y, acen.Z }, a.color or bc, rot = { a.angle or 0, 0, 0 }, name = "arm",
				taper = a.taper and { a.taper, a.taper, axis = "-y" } or nil } }
		local handOn, handLen = "arm", a.len
		if a.elbow then
			-- forearm: a second piece from the end of the upper arm at its own angle (same bone, a fixed bend)
			local e = a.elbow
			local ea = math.rad(e.angle or 60)
			local edir = Vector3.new(0, -math.cos(ea), -math.sin(ea))
			local k = (a.taper or 1) * (e.thick or 0.9)
			local fcen = sh + adir * (a.len - 0.4) + edir * (e.len / 2 - 0.1)
			table.insert(arm, { "box", { a.thick * k, e.len, (a.depth or a.thick) * k }, { ax, fcen.Y, fcen.Z }, a.color or bc, rot = { e.angle or 60, 0, 0 },
				name = "forearm", taper = { e.taper or 0.85, e.taper or 0.85, axis = "-y" } })
			handOn, handLen = "forearm", e.len
		end
		if a.hand then
			local s = a.hand.size
			table.insert(arm, { "box", { s, s, s }, { 0, -handLen / 2, 0 }, a.hand.color or a.color or bc, rel = handOn, name = "hand" })
		end
		table.insert(bones, { name = "Arm", parent = "Body", mirror = true, pivot = { ax, sh.Y, sh.Z }, parts = with(arm, "Arm") })
	end

	-- Tail (+ optional second segment)
	if t then
		local ta = math.rad(t.angle or 60)
		local tdir = Vector3.new(0, -math.cos(ta), math.sin(ta))
		local tbase = bcen - spine * (b.h / 2 - 0.35) + backN * ((t.rise or 0) * b.d / 2)
		table.insert(bones, { name = "Tail", parent = "Body", pivot = v3(tbase), parts = with({
			{ "box", { t.w, t.len, t.t }, v3(tbase + tdir * (t.len / 2 - 0.3)), t.color or bc, rot = { -(t.angle or 60), 0, 0 }, name = "tail",
				taper = t.taper and { t.taper, t.taper, axis = "-y" } or nil },
		}, "Tail") })
		if t.seg2 then
			local s = t.seg2
			local sa = math.rad(s.angle or t.angle or 60)
			local sdir = Vector3.new(0, -math.cos(sa), math.sin(sa))
			local sbase = tbase + tdir * (t.len - 0.55)
			table.insert(bones, { name = "Tail2", parent = "Tail", pivot = v3(sbase), parts = with({
				{ "box", { s.w, s.len, s.t }, v3(sbase + sdir * (s.len / 2 - 0.2)), s.color or t.color or bc, rot = { -(s.angle or t.angle or 60), 0, 0 }, name = "tail2",
					taper = s.taper and { s.taper, s.taper, axis = "-y" } or nil },
			}, "Tail2") })
		end
	end

	if d.bevel then -- chamfer the main masses (features from add keep their own setting)
		local main = { body = true, skull = true, muzzle = true, jaw = true, leg = true, shin = true, foot = true, arm = true, forearm = true, tail = true, tail2 = true }
		for _, bone in bones do
			for _, p in bone.parts do
				if p.name and (main[p.name] or p.name:match("^neck%d*$")) and p.bevel == nil then p.bevel = d.bevel end
			end
		end
	end
	for _, eb in d.extraBones or {} do table.insert(bones, eb) end
	-- gait = "hop": both legs together (kangaroo); Archetype "BipedH" (BipedAnims.sets)
	return { name = d.name, archetype = (d.gait == "hop") and "BipedH" or d.archetype, material = d.material or "studs", scale = d.scale, palette = d.palette, bones = bones }
end

return T
