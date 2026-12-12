-- Zebra (shaped, 2026-11-28 rollout; proportion pass + Patterns v2 + continuous stripes 2026-11-28): horse build,
-- slimmer. Quadruped template.
-- Joints and ends: horse legs (front nearly straight, hind Z: stifle forward, hock back), black sloped hooves;
-- neck clearly narrower than the body (0.6 x body width), tapering to the head; long narrow head pitched
-- nose-down to a dark muzzle; tail set high, a thin tapered stalk in three pieces ending in one flaring black tuft.
-- Reads as itself: an ORDERLY stripe pattern (bold, ~45% black, one even rhythm) where every stripe is ONE band
-- through the animal (owner 2026-11-28: "some stripes end abruptly, they don't connect"): each stripe is a plane in
-- model space, and every part it crosses gets bars cut from that same plane, so a stripe runs side -> over the
-- back -> other side -> under the belly, and from the neck over the mane and on down the shoulder, at one
-- position, angle and width. Neck rings lean back into the mane, the barrel stripes stand nearly upright, the
-- shoulder and rump ones fan between them; stripes that reach a thigh run on over it and narrow out down the leg,
-- then the legs carry even rings down to the hoof. Three face stripes wrap over the nose bridge.
-- Upright brush mane as ONE chunky crest; rounded ears with dark tips. Flat pattern: 0.03 proud, never bevelled.
local scale = 0.7
local B = { len = 4.0, w = 2.1, h = 2.3, tuck = 0.85 }
local L = { len = 2.8, thick = 0.78, depth = 0.9, kneeAt = 0.5, hoofH = 0.45, taper = 0.58, flare = 1.3, shoulder = 0.45, shinTaper = 0.8,
	out = 0.1, inset = 0.2, lean = -4, shinLean = 3, hind = { thick = 1.0, depth = 1.08, lean = 14, hock = 14 } }
local NECK = { len = 3.0, w = 1.25, d = 1.6, taper = 0.68, angle = 32, at = 0.3 }
local HEAD = { w = 1.2, h = 1.4, len = 2.55, pitch = 28, fwd = 0.22, up = 0.1 }
local TAIL = { len = 2.4, thick = 0.32, angle = 30, at = 0.35, segments = 3, curve = 12, taper = 0.5 }
local CR = { w = 0.46, len = 2.4, t = 0.7, y = 0.1, sink = 0.2 } -- mane crest on the neck's back face
local BW = 0.28 -- stripe width (studs, before scale); pitch 0.6 between stripe planes

-- STRIPE PLANES -----------------------------------------------------------------------------------------------
-- A stripe = { p = point, n = unit normal (model space: studs before scale, origin on the ground under the body
-- centre, -z = front), w = width, hosts = { host keys }, clip = optional { { p, n } } half-spaces (keep n.(q-p) >= 0) }.
-- For each host it crosses: if the plane is within WRAPDEV degrees of square to one host axis, ONE box wraps the
-- host's whole section (0.03 proud on every face); otherwise one flat bar per face, each cut from the same plane
-- (0.08 thick, 0.05 sunk = 0.03 proud) and run 0.03 past the face edge, so neighbouring faces meet at the corner.
-- A bar cut short by a clip (not by a face edge) narrows to a point there (the stripe fades instead of stopping).
-- Host frames repeat the Quadruped template's own maths for the numbers above.
local P, T, SK = 0.03, 0.08, 0.05
local WRAPDEV, KMAX, MINLEN, FADE = 13, 0.9, 0.1, 0.15
local function ori(rx) return CFrame.fromOrientation(math.rad(rx), 0, 0) end
local function rotOf(cf)
	local rx, ry, rz = cf:ToOrientation()
	return { math.deg(rx), math.deg(ry), math.deg(rz) }
end
local function vt(H, sx, sy, sz)
	local x, y, z, tp = H.h.X, H.h.Y, H.h.Z, H.tap
	if tp then
		if tp.axis == "z" and sz > 0 then x *= tp.x y *= (sy < 0) and tp.yb or tp.yt
		elseif tp.axis == "y" and sy > 0 then x *= tp.x z *= tp.z
		elseif tp.axis == "-y" and sy < 0 then x *= tp.x z *= tp.z end
	end
	return Vector3.new(sx * x, sy * y, sz * z)
end
local FACES = {
	right = { { 1, -1, -1 }, { 1, 1, -1 }, { 1, 1, 1 }, { 1, -1, 1 } },
	left = { { -1, -1, -1 }, { -1, -1, 1 }, { -1, 1, 1 }, { -1, 1, -1 } },
	top = { { -1, 1, -1 }, { -1, 1, 1 }, { 1, 1, 1 }, { 1, 1, -1 } },
	bottom = { { -1, -1, -1 }, { 1, -1, -1 }, { 1, -1, 1 }, { -1, -1, 1 } },
	front = { { -1, -1, -1 }, { -1, 1, -1 }, { 1, 1, -1 }, { 1, -1, -1 } },
	back = { { -1, -1, 1 }, { 1, -1, 1 }, { 1, 1, 1 }, { -1, 1, 1 } },
}
local EDGES = {}
for _, sy in { -1, 1 } do for _, sz in { -1, 1 } do table.insert(EDGES, { { -1, sy, sz }, { 1, sy, sz }, 1 }) end end
for _, sx in { -1, 1 } do for _, sz in { -1, 1 } do table.insert(EDGES, { { sx, -1, sz }, { sx, 1, sz }, 2 }) end end
for _, sx in { -1, 1 } do for _, sy in { -1, 1 } do table.insert(EDGES, { { sx, sy, -1 }, { sx, sy, 1 }, 3 }) end end
local function V(H, s) return vt(H, s[1], s[2], s[3]) end

-- one flat bar on one face of host H, from the plane nl.q = c (host space)
local function faceBar(H, fname, nl, c, w, clips, out, color, tag)
	local q = {}
	for i, s in FACES[fname] do q[i] = V(H, s) end
	local cen = (q[1] + q[2] + q[3] + q[4]) / 4
	local a = (q[2] - q[1]):Cross(q[3] - q[1]).Unit
	if a:Dot(cen) < 0 then a = -a end
	local k = nl:Dot(a)
	if math.abs(k) > KMAX then return end
	local d = nl:Cross(a).Unit
	local f = a:Dot(q[1])
	local den = 1 - k * k
	local p0 = nl * ((c - k * f) / den) + a * ((f - k * c) / den)
	local lo, hi, loE, hiE, loF, hiF = -1e9, 1e9, nil, nil, false, false
	local bad = false
	local function con(A, Bv, e, fade) -- A * s >= Bv
		if math.abs(A) < 1e-9 then
			if Bv > 1e-9 then bad = true end
			return
		end
		local s = Bv / A
		if A > 0 then
			if s > lo then lo, loE, loF = s, e, fade end
		elseif s < hi then
			hi, hiE, hiF = s, e, fade
		end
	end
	for i = 1, 4 do
		local A, Bp = q[i], q[i % 4 + 1]
		local e = a:Cross(Bp - A).Unit
		if e:Dot(cen - A) < 0 then e = -e end
		con(e:Dot(d), e:Dot(A - p0), e, false)
	end
	for _, cl in clips do con(cl.n:Dot(d), cl.k - cl.n:Dot(p0), nil, true) end
	if bad or hi - lo < MINLEN then return end
	local wf = w / math.sqrt(den)
	local function ext(e, fade)
		if fade or not e then return 0 end
		local cs = math.abs(e:Dot(d))
		local tn = math.min(2, math.sqrt(math.max(0, 1 - cs * cs)) / math.max(cs, 1e-3))
		return P + 0.5 * (wf / 2) * tn
	end
	local s0, s1 = lo - ext(loE, loF), hi + ext(hiE, hiF)
	local pos = p0 + d * ((s0 + s1) / 2) + a * (T / 2 - SK)
	local part = { "box", { s1 - s0, T, wf }, { pos.X, pos.Y, pos.Z }, color, rel = H.name, rot = rotOf(CFrame.fromMatrix(pos, d, a, d:Cross(a))), name = tag }
	if loF and not hiF then part.taper = { 1, FADE, axis = "-x" } elseif hiF and not loF then part.taper = { 1, FADE, axis = "x" } end
	table.insert(out, part)
end

local function paint(stripes, hosts, add, color)
	local AX = { Vector3.xAxis, Vector3.yAxis, Vector3.zAxis }
	for si, s in stripes do
		local tag = "st" .. si
		for _, hk in s.hosts do
			local H = hosts[hk] or error("no host " .. hk)
			add[H.bone] = add[H.bone] or {}
			local out = add[H.bone]
			local nl = H.cf:VectorToObjectSpace(s.n).Unit
			local c = nl:Dot(H.cf:PointToObjectSpace(s.p))
			local w = s.w or BW
			local clips = {}
			for _, cl in s.clip or {} do
				local cn = H.cf:VectorToObjectSpace(cl.n).Unit
				table.insert(clips, { n = cn, k = cn:Dot(H.cf:PointToObjectSpace(cl.p)) })
			end
			local bi, bd = 1, 0
			for i, ax in AX do
				local dd = math.abs(ax:Dot(nl))
				if dd > bd then bi, bd = i, dd end
			end
			-- wrap only when the centre plane cuts all four edges along the ring axis (a full ring) and nothing clips it
			local full = #clips == 0 and bd >= math.cos(math.rad(WRAPDEV))
			if full then
				for _, e in EDGES do
					if e[3] == bi then
						local fa, fb = nl:Dot(V(H, e[1])) - c, nl:Dot(V(H, e[2])) - c
						if fa * fb > 0 then full = false end
					end
				end
			end
			if full then
				local B1 = AX[bi % 3 + 1]
				local e1 = (B1 - nl * B1:Dot(nl)).Unit
				local e2 = nl:Cross(e1)
				local pts = {}
				for _, e in EDGES do
					local A, Bp = V(H, e[1]), V(H, e[2])
					for _, kk in { c - w / 2, c + w / 2 } do
						local fa, fb = nl:Dot(A) - kk, nl:Dot(Bp) - kk
						if fa * fb < 0 then table.insert(pts, A + (Bp - A) * (fa / (fa - fb))) end
					end
				end
				for _, sx in { -1, 1 } do for _, sy in { -1, 1 } do for _, sz in { -1, 1 } do
					local v = vt(H, sx, sy, sz)
					if math.abs(nl:Dot(v) - c) <= w / 2 then table.insert(pts, v) end
				end end end
				local l1, h1, l2, h2 = 1e9, -1e9, 1e9, -1e9
				for _, v in pts do
					l1, h1 = math.min(l1, e1:Dot(v)), math.max(h1, e1:Dot(v))
					l2, h2 = math.min(l2, e2:Dot(v)), math.max(h2, e2:Dot(v))
				end
				local pos = nl * c + e1 * ((l1 + h1) / 2) + e2 * ((l2 + h2) / 2)
				table.insert(out, { "box", { h1 - l1 + 2 * P, h2 - l2 + 2 * P, w }, { pos.X, pos.Y, pos.Z }, color, rel = H.name,
					rot = rotOf(CFrame.fromMatrix(pos, e1, e2, nl)), name = tag })
			else
				for _, fname in H.faces do faceBar(H, fname, nl, c, w, clips, out, color, tag) end
			end
		end
	end
end

-- HOST FRAMES (the template's maths) ----------------------------------------------------------------------------
local by = L.len + B.h / 2
local SIDES = { "right", "left", "front", "back" }
local hosts = {}
local function host(key, name, bone, cf, size, tap, faces)
	hosts[key] = { name = name, bone = bone, cf = cf, h = size / 2, tap = tap, faces = faces }
end
host("body", "body", "Body", CFrame.new(0, by, 0), Vector3.new(B.w, B.h, B.len), { axis = "z", x = 1, yb = B.tuck, yt = 1 },
	{ "right", "left", "top", "bottom", "front", "back" })
local ndir = Vector3.new(0, math.cos(math.rad(NECK.angle)), -math.sin(math.rad(NECK.angle)))
local nbase = Vector3.new(0, by + B.h * NECK.at, -B.len / 2 + NECK.d * 0.15)
local ntop = nbase + ndir * (NECK.len - 0.35)
local neckCF = CFrame.new(nbase + ndir * (NECK.len / 2 - 0.35)) * ori(-NECK.angle)
host("neck", "neck", "Neck", neckCF, Vector3.new(NECK.w, NECK.len, NECK.d), { axis = "y", x = NECK.taper, z = NECK.taper }, SIDES)
local zs = NECK.d / 2 * (1 - (1 - NECK.taper) * (CR.y / NECK.len + 0.5))
local ctilt = -math.deg(math.atan(NECK.d / 2 * (1 - NECK.taper) / NECK.len))
local crestAt = Vector3.new(0, CR.y, zs + CR.t / 2 - CR.sink)
host("crest", "crest", "Neck", neckCF * CFrame.new(crestAt) * ori(ctilt), Vector3.new(CR.w, CR.len, CR.t), nil, { "right", "left", "back" })
local hp = math.rad(HEAD.pitch)
local hcen = ntop + Vector3.new(0, -math.sin(hp), -math.cos(hp)) * (HEAD.len * HEAD.fwd) + Vector3.new(0, math.cos(hp), -math.sin(hp)) * (HEAD.h * HEAD.up)
local skullCF = CFrame.new(hcen) * ori(-HEAD.pitch)
host("skull", "skull", "Head", skullCF, Vector3.new(HEAD.w, HEAD.h, HEAD.len), nil, { "right", "left", "top", "bottom" })
-- legs (right side; the leg bones are mirrored by the compiler, the stripe planes are symmetric in x)
local top = L.len + B.h * L.shoulder
local legs = {}
for _, tag in { "F", "B" } do
	local hd = (tag == "B") and L.hind or nil
	local ltk, ldp = L.thick * (hd and hd.thick or 1), L.depth * (hd and hd.depth or 1)
	local leanDeg = hd and hd.lean or L.lean
	local lean = math.rad(leanDeg)
	local x = B.w / 2 - ltk / 2 + L.out
	local z = (tag == "F") and (-B.len / 2 + ldp / 2 + L.inset) or (B.len / 2 - ldp / 2 - L.inset * 0.5)
	local upv = Vector3.new(0, math.cos(lean), -math.sin(lean))
	local topP = Vector3.new(x, top, z)
	local len = (top - L.len * L.kneeAt) / math.cos(lean) + 0.1
	local knee = topP - upv * (len - 0.15)
	host("leg" .. tag, "leg", "Leg" .. tag, CFrame.new(topP - upv * (len / 2)) * ori(-leanDeg), Vector3.new(ltk, len, ldp * L.flare),
		{ axis = "-y", x = 1, z = L.taper }, { "right", "left", "front", "back", "top" })
	local shinDeg = hd and hd.hock or L.shinLean
	local sr = math.rad(shinDeg)
	local down = Vector3.new(0, -math.cos(sr), -math.sin(sr))
	local sTop = knee - down * 0.1
	local slen = (sTop.Y - (L.hoofH - 0.1)) / math.cos(sr)
	local sCen = sTop + down * (slen / 2)
	host("shin" .. tag, "shin", "Shin" .. tag, CFrame.new(knee.X, sCen.Y, sCen.Z) * ori(shinDeg), Vector3.new(ltk - 0.06, slen, ldp * L.flare * L.taper - 0.06),
		{ axis = "-y", x = L.shinTaper, z = L.shinTaper }, SIDES)
	legs[tag] = { len = len, slen = slen }
end
do -- tail chain
	local ratio = TAIL.taper ^ (1 / TAIL.segments)
	local pos, thick = Vector3.new(0, by + B.h * TAIL.at, B.len / 2 - 0.1), TAIL.thick
	for i = 1, TAIL.segments do
		local ang = TAIL.angle - TAIL.curve * (i - 1)
		local dir = Vector3.new(0, -math.cos(math.rad(ang)), math.sin(math.rad(ang)))
		local len = TAIL.len / TAIL.segments + 0.2
		local nm = (i == 1) and "tail" or ("tail" .. i)
		host(nm, nm, "Tail", CFrame.new(pos + dir * (len / 2 - 0.1)) * ori(-ang), Vector3.new(thick, len, thick), { axis = "-y", x = ratio, z = ratio }, SIDES)
		pos += dir * (len - 0.2)
		thick *= ratio
	end
end

-- THE STRIPES ---------------------------------------------------------------------------------------------------
local YTOP = by + B.h / 2
-- a body stripe: crosses the back at z = zt, leaning `tilt` degrees from upright (+ = top toward the rear)
local function bodyStripe(zt, tilt, hostsList, clip)
	local t = math.rad(tilt)
	return { p = Vector3.new(0, YTOP, zt), n = Vector3.new(0, -math.sin(t), math.cos(t)), hosts = hostsList, clip = clip }
end
-- a ring square to a host's long axis at host-local y, turned `tilt` degrees about x (+ = rear end up)
local function ring(hk, y, w, tilt, hostsList)
	local cf = hosts[hk].cf * CFrame.new(0, y, 0) * ori(tilt or 0)
	return { p = cf.Position, n = cf.UpVector, w = w, hosts = hostsList or { hk } }
end
-- below this height a stripe that runs onto a thigh narrows out (it does not run down the leg lengthwise)
local function above(y) return { { p = Vector3.new(0, y, 0), n = Vector3.new(0, 1, 0) } } end
local stripes = {}
local function add1(s) table.insert(stripes, s) end
-- neck: four rings leaning back into the mane (8 deg off square to the neck), the lowest one reaching the withers
for _, t in { 0.45, 1.05, 1.65, 2.25 } do
	local r = math.rad(50)
	add1({ p = nbase + ndir * t, n = Vector3.new(0, -math.sin(r), math.cos(r)), hosts = { "neck", "crest", "body" } })
end
-- body: six stripes at one pitch (0.6 along the back), fanning from the neck's lean to upright on the barrel and
-- back a little over the rump; each is a full ring (side, back, other side, belly)
-- { z over the back, tilt, thigh it runs onto, height where it has narrowed out on that thigh }
for _, b in {
	{ -1.22, 40 },              -- collar: neck base, withers, round the chest
	{ -0.68, 28, "legF", 3.2 }, -- shoulder: on over the front thigh's top
	{ -0.06, 16 },              -- passes behind the front thigh
	{ 0.55, 12 },               -- barrel
	{ 1.15, 10, "legB", 3.05 }, -- onto the hind thigh's top
	{ 1.75, 14, "legB", 2.95 }, -- rump, on over the haunch
} do
	add1(bodyStripe(b[1], b[2], (b[1] < -1) and { "body", "neck", "crest" } or { "body" }))
	-- the same plane on the thigh, narrowing out below b[4] (the body bars stay whole: the clip is per host list);
	-- 0.02 narrower so its edge faces do not share a plane with the body bar's (zscan ZFIGHT)
	if b[3] then
		local s = bodyStripe(b[1], b[2], { b[3] }, above(b[4]))
		s.w = BW - 0.02
		add1(s)
	end
end
-- leg rings: front thigh square to the leg, hind thigh rising toward the rear (follows the haunch), shins square
add1(ring("legF", -0.15, 0.24))
add1(ring("legF", -0.67, 0.22))
add1(ring("legB", -0.05, 0.24, 20))
add1(ring("legB", -0.62, 0.22, 20))
for _, r in { { 0.5, 0.18 }, { 0.08, 0.17 }, { -0.34, 0.15 } } do add1(ring("shinF", r[1], r[2])) end
for _, r in { { 0.52, 0.18 }, { 0.1, 0.17 }, { -0.32, 0.15 } } do add1(ring("shinB", r[1], r[2])) end
-- tail: two thin rings on the stalk
add1(ring("tail", -0.12, 0.18))
add1(ring("tail2", 0.05, 0.16))
-- face: three stripes over the nose bridge, a little more angled toward the nose (skull-local z at the top, tilt)
for _, h in { { 0.5, 12 }, { -0.05, 16 }, { -0.6, 20 } } do
	local t = math.rad(h[2])
	local zc = h[1] - HEAD.h / 2 * math.tan(t)
	add1({ p = skullCF:PointToWorldSpace(Vector3.new(0, 0, zc)), n = skullCF:VectorToWorldSpace(Vector3.new(0, -math.sin(t), math.cos(t))), w = 0.22, hosts = { "skull" } })
end

-- BONE LISTS --------------------------------------------------------------------------------------------------
local add = { Body = {}, Head = {}, LegF = {}, LegB = {}, ShinF = {}, ShinB = {} }
-- the crest must come before the bars that use it as `rel`
add.Neck = { { "box", { CR.w, CR.len, CR.t }, { 0, crestAt.Y, crestAt.Z }, "base", rel = "neck", rot = { ctilt, 0, 0 }, name = "crest", bevel = 0.1 } }
-- tail: a thin tapered stalk ending in one black tuft that grows out of the tip and flares (narrow top = the stalk
-- end, blunt bevelled bottom); the last stalk piece is len / 3 + 0.2 = 1.0 long, its tip at y = -0.5
add.Tail = { { "box", { 0.46, 1.05, 0.42 }, { 0, -0.58, 0 }, "black", rel = "tail3", bevel = 0.1, taper = { 0.5, 0.55, axis = "y" } } }
paint(stripes, hosts, add, "black")
for _, p in {
	-- nostrils on the dark muzzle
	{ "box", { 0.2, 0.22, 0.1 }, on = "muzzle", face = "front", uv = { 0.55, 0.3 }, color = "black", mat = "smooth", mirror = true },
	-- eyes (top face: head pitched nose-down)
	{ "box", { 0.36, 0.54, 0.1 }, on = "skull", face = "top", uv = { 0.62, 0.1 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.13, 0.15, 0.08 }, on = "eye", face = "top", uv = { 0.4, 0.5 }, color = "white", mat = "smooth", mirror = true },
	-- mane ends in a black tuft between the ears
	{ "box", { 0.36, 0.42, 0.42 }, on = "skull", face = "top", uv = { 0, -0.82 }, sink = 0.1, color = "black", taper = { 0.8, 0.7, axis = "y" } },
	-- rounded upright ears with a dark tip
	{ "box", { 0.36, 0.36, 0.8 }, on = "skull", face = "top", uv = { 0.62, -0.72 }, sink = 0.13, color = "base", name = "ear", mirror = true,
		taper = { 0.6, 0.65, axis = "y" } },
	{ "box", { 0.24, 0.26, 0.22 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.12, color = "black", mirror = true, taper = { 0.7, 0.7, axis = "y" } },
} do
	table.insert(add.Head, p)
end

return {
	archetype = "Quadruped",
	name = "Zebra",
	scale = scale,
	bevel = 0.12,
	palette = { base = "E8F1FB", black = "15171C", hoof = "15171C", muzzle = "262A33", white = "FFFFFF", eye = "15171C" },
	body = B,
	leg = { len = L.len, thick = L.thick, depth = L.depth, knee = true, kneeAt = L.kneeAt, hoofH = L.hoofH, out = L.out, inset = L.inset,
		shape = { taper = L.taper, flare = L.flare, shoulder = L.shoulder, lean = L.lean, shinLean = L.shinLean, shinTaper = L.shinTaper, hoofSlope = 0.72 },
		hind = L.hind },
	neck = { len = NECK.len, w = NECK.w, d = NECK.d, angle = NECK.angle, at = NECK.at, taper = NECK.taper },
	head = { w = HEAD.w, h = HEAD.h, len = HEAD.len, pitch = HEAD.pitch, fwd = HEAD.fwd, up = HEAD.up,
		muzzle = { w = 1.0, h = 1.1, len = 1.0, color = "muzzle", taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = TAIL.len, thick = TAIL.thick, angle = TAIL.angle, at = TAIL.at, segments = TAIL.segments, curve = TAIL.curve, taper = TAIL.taper, color = "base" },
	add = add,
}
