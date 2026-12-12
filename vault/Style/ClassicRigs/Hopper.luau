--!nonstrict
-- Hopper template (2026-11-27): sitting animals that move by hopping (frog, rabbit, squirrel). Proportions as
-- numbers -> a full ClassicRig spec. Origin = on the ground under the middle of the body.
-- Rest pose: sitting, body tilted nose-up, front legs straight down, hind legs folded (thigh forward and up from
-- the hip, shin back down to the ankle, long foot flat on the ground).
-- Bones match HopperAnims.luau: Body, Neck, Head, LegFR / LegFL, LegBR / LegBL -> ShinBR / ShinBL -> FootBR / FootBL;
-- optional leaves EarR / EarL, Tail.
-- Named hosts for features: body | neck | skull, muzzle | arm, hand | thigh | shin | foot | ear | tail.
--
-- def = {
--   archetype = "Hopper", name, scale, material, palette, bevel,
--   body = { len, w, h, pitch = 20 (degrees nose-up), clear = 0.15 (gap under the rump), color },
--   neck = { len, w, d, angle = 20 (0 = straight up), color },                -- may be short and hidden
--   head = { w, h, len, pitch, color, fwd = 0.22, up = 0.1, muzzle = { w, h, len, color, v, sink } },
--   arm  = { thick, depth, x, at = 0.15 (along the body from the front), lean = 10, splay = 5, color,
--            foot = { len, w, h, color }, toes = { n = 3, w, len, color } },   -- front legs
--   leg  = { x, hipAt = 0.25 (along the body from the rear), angle = 30 (thigh above level), color,
--            thigh = { len, w, h }, shin = 0.7 (thickness), ankleBack = 0.35,
--            foot = { len, w, h, out = 0.2, color }, toes = { n = 3, w, len, color } },  -- hind legs
--   ear  = { len, w, t, uv = {0.5, -0.4} (on the skull top), color, inner = colour, rot },  -- own bones EarR / EarL
--   tail = { len, w, t, angle (0 = down, 90 = back, 180 = up), color },
--   add = { Body, Neck, Head, LegF, LegB, ShinB, FootB, Ear, Tail = { parts } }, extraBones = { ... },
-- }
local T = {}

local function v3(v) return { v.X, v.Y, v.Z } end

function T.make(d)
	local b, n, h, a, l, t, e = d.body, d.neck, d.head, d.arm, d.leg, d.tail, d.ear
	local add = d.add or {}
	local function with(list, bone)
		for _, p in add[bone] or {} do table.insert(list, p) end
		return list
	end
	local bones = {}
	local bc = b.color or "base"
	local bv = d.bevel

	-- Body: tilted box resting on its rear lower edge
	local pitch = b.pitch or 20
	local pr = math.rad(pitch)
	local R = CFrame.fromOrientation(pr, 0, 0)
	local bcen = Vector3.new(0, (b.clear or 0.15) + b.h / 2 * math.cos(pr) + b.len / 2 * math.sin(pr), 0)
	local function onBody(x, y, z) return bcen + R:VectorToWorldSpace(Vector3.new(x, y, z)) end
	table.insert(bones, { name = "Body", pivot = v3(onBody(0, -b.h * 0.3, b.len * 0.3)), parts = with({
		{ "box", { b.w, b.h, b.len }, v3(bcen), bc, rot = { pitch, 0, 0 }, name = "body", bevel = bv },
	}, "Body") })

	-- Neck
	local na = math.rad(n.angle or 20)
	local ndir = Vector3.new(0, math.cos(na), -math.sin(na))
	local nbase = onBody(0, b.h * 0.25, -b.len / 2 + 0.3)
	local ntop = nbase + ndir * (n.len - 0.3)
	local nw = (math.abs(n.w - h.w) < 0.04) and (n.w - 0.1) or n.w
	table.insert(bones, { name = "Neck", parent = "Body", pivot = v3(nbase), parts = with({
		{ "box", { nw, n.len, n.d }, v3(nbase + ndir * (n.len / 2 - 0.3)), n.color or bc, rot = { -(n.angle or 20), 0, 0 }, name = "neck", bevel = bv },
	}, "Neck") })

	-- Head
	local hp = math.rad(h.pitch or 0)
	local hf = Vector3.new(0, -math.sin(hp), -math.cos(hp))
	local hu = Vector3.new(0, math.cos(hp), -math.sin(hp))
	local hcen = ntop + hf * (h.len * (h.fwd or 0.22)) + hu * (h.h * (h.up or 0.1))
	local hw = (math.abs(h.w - b.w) < 0.04) and (h.w + 0.1) or h.w -- same width as the body would share its side planes
	local head = { { "box", { hw, h.h, h.len }, v3(hcen), h.color or bc, rot = { -(h.pitch or 0), 0, 0 }, name = "skull", bevel = bv } }
	if h.muzzle then
		local m = h.muzzle
		table.insert(head, { "box", { m.w, m.h, m.len }, on = "skull", face = "front", uv = { 0, m.v or -0.1 },
			sink = m.len * (m.sink or 0.5), color = m.color or h.color or bc, name = "muzzle", bevel = bv })
	end
	table.insert(bones, { name = "Head", parent = "Neck", pivot = v3(ntop - ndir * 0.25), parts = with(head, "Head") })

	-- Front legs: straight from the chest to the ground
	do
		local tk, dp = a.thick, a.depth or a.thick
		local ac = a.color or bc
		local ax = a.x or (b.w / 2 - tk / 2 - 0.15)
		local sh = onBody(0, -b.h * 0.1, -b.len / 2 + b.len * (a.at or 0.15))
		local lean, splay = a.lean or 10, a.splay or 5
		local down = CFrame.fromOrientation(math.rad(lean), 0, math.rad(splay)):VectorToWorldSpace(Vector3.new(0, -1, 0))
		local f = a.foot
		local footH = f and f.h or 0.3
		local topP = Vector3.new(ax, sh.Y, sh.Z) - down * 0.3
		local len = (topP.Y - (footH - 0.1)) / -down.Y
		local bot = topP + down * len
		local parts = { { "box", { tk, len, dp }, v3(topP + down * (len / 2)), ac, rot = { lean, 0, splay }, name = "arm", bevel = bv } }
		if f then
			table.insert(parts, { "box", { f.w or (tk + 0.25), footH, f.len }, { bot.X, footH / 2, bot.Z - (f.len - dp) * 0.4 }, f.color or ac, name = "hand" })
			local toes = a.toes
			if toes then
				local count = toes.n or 3
				for i = 1, count do
					local u = (count == 1) and 0 or (-0.6 + 1.2 * (i - 1) / (count - 1))
					table.insert(parts, { "box", { toes.w or 0.26, footH * 0.8, toes.len or 0.4 }, on = "hand", face = "front", uv = { u, -0.1 }, sink = 0.1, color = toes.color or f.color or ac })
				end
			end
		end
		table.insert(bones, { name = "LegF", parent = "Body", mirror = true, pivot = { ax, sh.Y, sh.Z }, parts = with(parts, "LegF") })
	end

	-- Hind legs: folded thigh -> shin -> flat foot, three bones a side
	do
		local th, ft = l.thigh, l.foot
		local lc = l.color or bc
		local lx = l.x or (b.w / 2 + th.w / 2 - 0.1)
		local hb = onBody(0, -b.h * 0.1, b.len / 2 - b.len * (l.hipAt or 0.25))
		local ang = l.angle or 30
		local d1 = Vector3.new(0, math.sin(math.rad(ang)), -math.cos(math.rad(ang)))
		local hip = Vector3.new(lx, hb.Y, hb.Z)
		local tcen = hip + d1 * (th.len * 0.15)
		local knee = tcen + d1 * (th.len / 2 - 0.3)
		local ankle = Vector3.new(lx, ft.h + 0.1, hip.Z + (l.ankleBack or 0.35)) -- shin stays centred under the thigh
		local fx = lx + (ft.out or 0.2) -- the foot sits a little outside, so its sides never share the shin's planes
		local sv = knee - ankle
		local st = l.shin or 0.7
		table.insert(bones, { name = "LegB", parent = "Body", mirror = true, pivot = v3(hip), parts = with({
			{ "box", { th.w, th.h, th.len }, v3(tcen), lc, rot = { ang, 0, 0 }, name = "thigh", bevel = bv },
		}, "LegB") })
		table.insert(bones, { name = "ShinB", parent = "LegB", mirror = true, pivot = v3(knee), parts = with({
			{ "box", { st, sv.Magnitude + 0.3, st }, v3((knee + ankle) / 2), lc, rot = { math.deg(math.atan2(sv.Z, sv.Y)), 0, 0 }, name = "shin" },
		}, "ShinB") })
		local foot = { { "box", { ft.w, ft.h, ft.len }, { fx, ft.h / 2, ankle.Z - ft.len / 2 + 0.3 }, ft.color or lc, name = "foot" } }
		local toes = l.toes
		if toes then
			local count = toes.n or 3
			for i = 1, count do
				local u = (count == 1) and 0 or (-0.6 + 1.2 * (i - 1) / (count - 1))
				table.insert(foot, { "box", { toes.w or 0.28, ft.h * 0.8, toes.len or 0.4 }, on = "foot", face = "front", uv = { u, -0.1 }, sink = 0.1, color = toes.color or ft.color or lc })
			end
		end
		table.insert(bones, { name = "FootB", parent = "ShinB", mirror = true, pivot = v3(ankle), parts = with(foot, "FootB") })
	end

	-- Ears (own bones, so the hop can flop them)
	if e then
		local uv = e.uv or { 0.5, -0.4 }
		local ear = { { "box", { e.w, e.t, e.len }, on = "skull", face = "top", uv = uv, sink = 0.15, rot = e.rot, color = e.color or h.color or bc, name = "ear" } }
		if e.inner then
			table.insert(ear, { "box", { e.w * 0.55, e.len * 0.7, 0.08 }, on = "ear", face = "front", uv = { 0, -0.05 }, sink = 0.04, color = e.inner })
		end
		table.insert(bones, { name = "Ear", parent = "Head", mirror = true, pivot = { on = "skull", face = "top", uv = uv }, parts = with(ear, "Ear") })
	end

	-- Tail
	if t then
		local ta = math.rad(t.angle or 120)
		local tdir = Vector3.new(0, -math.cos(ta), math.sin(ta))
		local tbase = onBody(0, b.h * 0.2, b.len / 2 - 0.2)
		table.insert(bones, { name = "Tail", parent = "Body", pivot = v3(tbase), parts = with({
			{ "box", { t.w, t.len, t.t }, v3(tbase + tdir * (t.len / 2 - 0.25)), t.color or bc, rot = { -(t.angle or 120), 0, 0 }, name = "tail" },
		}, "Tail") })
	end

	for _, eb in d.extraBones or {} do table.insert(bones, eb) end
	return { name = d.name, archetype = d.archetype, material = d.material or "studs", scale = d.scale, palette = d.palette, bones = bones }
end

return T
