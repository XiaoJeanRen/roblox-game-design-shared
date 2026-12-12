--!nonstrict
-- Insect template (2026-11-27): proportions as numbers -> a full ClassicRig spec. Ant, beetle, ladybug, spider,
-- crab, scorpion: a low body carried on three or four pairs of angled legs.
-- Rest pose: standing; each leg is one rigid bone (an upper piece rising outward from the hip to a knee, a lower
-- piece going down and out to the ground). Origin = on the ground under the middle of the body (thorax).
-- Bones match InsectAnims.luau: Body, LegAR / LegAL (front pair), LegB*, LegC*; optional leaves Head, Abdomen,
-- LegD* (fourth pair), ClawR / ClawL (pincer arms), Tail.
-- Named hosts for features: body | skull | abdomen | upper, lower (in each leg) | arm, claw | tail1, tail2, ... , sting.
--
-- def = {
--   archetype = "Insect", name, scale, material, palette,
--   body = { len, w, h, float = 0.9 (underside above the ground), color },
--   head = { len, w, h, up = 0 (share of body h), color, feelers = { len, t, lean = 35, splay = 20, color } },
--   abdomen = { len, w, h, up = 0, color },
--   leg  = { pairs = 3 (or 4), up (length of the upper piece), rise = 40 (degrees the upper piece climbs), splay = 22
--            (degrees the lower piece leans out), thick, fan = 40 (front pair points this far forward, rear pair back),
--            yaws = { per-pair degrees, + = forward }, at = { per-pair position along the body, 0 = front .. 1 = back },
--            hip = 0.35 (height on the body side, 0 bottom .. 1 top), color, lowerColor },
--   claw = { len (upper arm), thick, yaw = 55 (0 = straight out, 90 = straight forward), size = { len, h, w } (pincer), color, clawColor, tipColor (the two fingers),
--            fore = { len, yaw = 85, color } (forearm after an elbow: use a small arm yaw such as 20 and the pincer ends up in front of the face) },
--   tail = { segs = 5, len, w, h, curl = 45 (degrees each segment bends up and forward; 5 x 45 brings the sting over the back), color, sting = { len, t, color } },
--   add = { Body, Head, Abdomen, LegA, LegB, LegC, LegD, Claw, Tail = { parts } }, extraBones = { ... },
-- }
local T = {}

local function apart(a, b) return (math.abs(a - b) < 0.04) and (a - 0.1) or a end

function T.make(d)
	local b, h, ab, l, c, t = d.body, d.head, d.abdomen, d.leg, d.claw, d.tail
	local add = d.add or {}
	local function with(list, bone)
		for _, p in add[bone] or {} do table.insert(list, p) end
		return list
	end
	local bones = {}
	local bc = b.color or "base"
	local cy = (b.float or 0.9) + b.h / 2

	table.insert(bones, { name = "Body", pivot = { 0, cy, 0 }, parts = with({
		{ "box", { b.w, b.h, b.len }, { 0, cy, 0 }, bc, name = "body" },
	}, "Body") })

	-- Head (optional), with feelers
	if h then
		local hy = cy + (h.up or 0) * b.h
		local hov = math.min(0.35, h.len * 0.3)
		local hc = h.color or bc
		local head = { { "box", { apart(h.w, b.w), apart(h.h, b.h), h.len }, { 0, hy, -(b.len / 2 + h.len / 2 - hov) }, hc, name = "skull" } }
		if h.feelers then
			local f = h.feelers
			table.insert(head, { "box", { f.t, f.t, f.len }, on = "skull", face = "top", uv = { 0.5, 0.6 }, sink = f.t + 0.05,
				rot = { -(f.lean or 35), 0, -(f.splay or 20) }, color = f.color or hc, name = "feeler", mirror = true })
		end
		table.insert(bones, { name = "Head", parent = "Body", pivot = { 0, hy, -b.len / 2 + 0.1 }, parts = with(head, "Head") })
	end

	-- Abdomen (optional)
	if ab then
		local ay = cy + (ab.up or 0) * b.h
		local aov = math.min(0.35, ab.len * 0.2)
		table.insert(bones, { name = "Abdomen", parent = "Body", pivot = { 0, ay, b.len / 2 - 0.1 }, parts = with({
			{ "box", { apart(ab.w, b.w), apart(ab.h, b.h), ab.len }, { 0, ay, b.len / 2 + ab.len / 2 - aov }, ab.color or bc, name = "abdomen" },
		}, "Abdomen") })
	end

	-- Legs: one rigid bone each, written for +X
	local pairs_ = l.pairs or 3
	local rise, splay = math.rad(l.rise or 40), math.rad(l.splay or 22)
	local hipY = (b.float or 0.9) + b.h * (l.hip or 0.35)
	local lc = l.color or bc
	for k = 1, pairs_ do
		local frac = (pairs_ == 1) and 0.5 or (k - 1) / (pairs_ - 1)
		local yawDeg = (l.yaws and l.yaws[k]) or ((l.fan or 40) * (1 - 2 * frac))
		local yaw = math.rad(yawDeg)
		local at = (l.at and l.at[k]) or (0.14 + 0.72 * frac)
		local out = Vector3.new(math.cos(yaw), 0, -math.sin(yaw))
		local hip = Vector3.new(b.w / 2 - 0.1, hipY, -b.len / 2 + at * b.len)
		local knee = hip + out * (l.up * math.cos(rise)) + Vector3.new(0, l.up * math.sin(rise), 0)
		local lowLen = knee.Y / math.cos(splay)
		local foot = knee + out * (lowLen * math.sin(splay)) - Vector3.new(0, knee.Y, 0)
		local uc, lw = (hip + knee) / 2, (knee + foot) / 2
		local bone = "Leg" .. string.char(64 + k)
		table.insert(bones, { name = bone, parent = "Body", mirror = true, pivot = { hip.X, hip.Y, hip.Z }, parts = with({
			{ "box", { l.up + 0.2, l.thick, l.thick }, { uc.X, uc.Y, uc.Z }, lc, rot = { 0, yawDeg, math.deg(rise) }, name = "upper" },
			-- lifted so the box's lower corner stays on the ground instead of dipping under it
			{ "box", { lowLen + 0.1, l.thick * 0.8, l.thick * 0.8 }, { lw.X, lw.Y + 0.05 + 0.4 * l.thick * math.sin(splay), lw.Z }, l.lowerColor or lc,
				rot = { 0, yawDeg, math.deg(splay) - 90 }, name = "lower" },
		}, bone) })
	end

	-- Pincer arms (optional)
	if c then
		local yawDeg = c.yaw or 55
		local yaw = math.rad(yawDeg)
		local out = Vector3.new(math.cos(yaw), 0, -math.sin(yaw))
		local sh = Vector3.new(b.w / 2 - 0.15, cy, -b.len / 2 + 0.25)
		local ac = sh + out * (c.len / 2 - 0.1)
		local s = c.size
		local cc = c.clawColor or c.color or bc
		local tc = c.tipColor or cc
		local parts = { { "box", { c.len, c.thick, c.thick }, { ac.X, ac.Y, ac.Z }, c.color or bc, rot = { 0, yawDeg, 0 }, name = "arm" } }
		local host, hostLen = "arm", c.len
		if c.fore then
			-- elbow: a forearm that turns forward from the end of the upper arm, so the pincer sits in front of the face
			local fo = c.fore
			local fyaw = math.rad(fo.yaw or 85)
			local fout = Vector3.new(math.cos(fyaw), 0, -math.sin(fyaw))
			local elbow = sh + out * (c.len - 0.2)
			local fc = elbow + fout * (fo.len / 2 - 0.1)
			table.insert(parts, { "box", { fo.len, c.thick * 0.9, c.thick * 0.9 }, { fc.X, fc.Y, fc.Z }, fo.color or c.color or bc,
				rot = { 0, fo.yaw or 85, 0 }, name = "fore" })
			host, hostLen = "fore", fo.len
		end
		table.insert(parts, { "box", { s[1], s[2], s[3] }, { hostLen / 2 + s[1] / 2 - 0.25, 0, 0 }, cc, rel = host, name = "claw" })
		table.insert(parts, { "box", { s[1] * 0.6, s[2] * 0.45, s[3] * 0.4 }, { s[1] * 0.75, s[2] * 0.2, -s[3] * 0.22 }, tc, rel = "claw" })
		table.insert(parts, { "box", { s[1] * 0.5, s[2] * 0.4, s[3] * 0.34 }, { s[1] * 0.68, -s[2] * 0.2, s[3] * 0.24 }, tc, rel = "claw" })
		table.insert(bones, { name = "Claw", parent = "Body", mirror = true, pivot = { sh.X, sh.Y, sh.Z }, parts = with(parts, "Claw") })
	end

	-- Tail curling up and forward over the back (optional; one bone on Body, so it does not follow the abdomen's sway)
	if t then
		local n, curl = t.segs or 5, t.curl or 45
		local tw, th = apart(t.w, b.w), apart(t.h, b.h)
		local base = ab and (b.len / 2 + ab.len - math.min(0.35, ab.len * 0.2) - 0.15) or (b.len / 2 - 0.15)
		local by = ab and (cy + (ab.up or 0) * b.h) or cy
		local parts = {}
		local p, ang = Vector3.new(0, by, base), 0
		for i = 1, n do
			ang += (i == 1) and curl * 0.5 or curl
			local a = math.rad(ang)
			local dir = Vector3.new(0, math.sin(a), math.cos(a)) -- starts pointing back (+Z), bends up, then forward
			local k = 0.92 ^ (i - 1)
			local cen = p + dir * (t.len / 2 - 0.12)
			table.insert(parts, { "box", { tw * k, th * k, t.len }, { cen.X, cen.Y, cen.Z }, t.color or bc, rot = { -ang, 0, 0 }, name = "tail" .. i })
			p += dir * (t.len - 0.24)
		end
		if t.sting then
			local a = math.rad(ang + curl)
			local dir = Vector3.new(0, math.sin(a), math.cos(a))
			local cen = p + dir * (t.sting.len / 2 - 0.1)
			table.insert(parts, { "box", { t.sting.t, t.sting.t, t.sting.len }, { cen.X, cen.Y, cen.Z }, t.sting.color or t.color or bc,
				rot = { -(ang + curl), 0, 0 }, mat = "smooth", name = "sting" })
		end
		table.insert(bones, { name = "Tail", parent = "Body", pivot = { 0, by, base }, parts = with(parts, "Tail") })
	end

	for _, eb in d.extraBones or {} do table.insert(bones, eb) end
	return { name = d.name, archetype = "Insect", material = d.material or "studs", scale = d.scale, palette = d.palette, bones = bones }
end

return T
