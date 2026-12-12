-- Okapi (shaped, 2026-11-28 rollout; Patterns v2 + continuous stripes 2026-11-28): Animals/Okapi.luau with the
-- shaping pass. Quadruped template.
-- Joints and ends: giraffe-family legs (front nearly straight, hind Z: stifle forward, hock back), small dark
-- sloped hooves; long neck held forward-up, tapering to the head; long giraffe-like head, pale face narrowing to a
-- dark nose; thin tail in two pieces with a dark tuft.
-- Reads as itself: dark chocolate body with clean white stripes on the haunch, rump and upper legs only (not all
-- over like a zebra). Every stripe is ONE band (owner 2026-11-28: "some stripes end abruptly, they don't connect"):
-- seven parallel planes rising 12 deg toward the tail at one pitch (0.36); each runs from where it narrows out on
-- the haunch, round the rump (rear face) to the other side, and the lower ones on round the hind thighs as rings at
-- the same height, so side, rump and thigh line up. The front thighs carry three level rings at the same pitch.
-- White lower legs with a dark ring above the hoof; pale cream face with a darker forehead and two short
-- skin-covered ossicones; very big ears out to the sides.
-- Flat pattern: every marking 0.03 proud, no bevel.
local scale = 0.9
local B = { len = 4.0, w = 1.9, h = 1.8, tuck = 0.84 }
local L = { len = 2.4, thick = 0.66, depth = 0.78, kneeAt = 0.5, hoofH = 0.4, taper = 0.55, flare = 1.45, shoulder = 0.45, shinTaper = 0.8,
	out = 0.08, inset = 0.3, lean = -3, shinLean = 2, hind = { thick = 1.06, depth = 1.12, lean = 12, hock = 14 } }
local BW = 0.13 -- white stripe width (studs, before scale); pitch 0.36 between stripe planes
local PITCH = 0.36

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
local hosts = {}
local function host(key, name, bone, cf, size, tap, faces)
	hosts[key] = { name = name, bone = bone, cf = cf, h = size / 2, tap = tap, faces = faces }
end
host("body", "body", "Body", CFrame.new(0, by, 0), Vector3.new(B.w, B.h, B.len), { axis = "z", x = 1, yb = B.tuck, yt = 1 }, { "right", "left", "back" })
host("rump", "body", "Body", hosts.body.cf, hosts.body.h * 2, hosts.body.tap, { "back" })
local top = L.len + B.h * L.shoulder
local geo = {}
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
	geo[tag] = { sw = ltk - 0.06, sd = ldp * L.flare * L.taper - 0.06, slen = (sTop.Y - (L.hoofH - 0.1)) / math.cos(sr) }
end

-- THE STRIPES ---------------------------------------------------------------------------------------------------
local stripes = {}
-- haunch / rump / hind thigh: planes rising 12 deg toward the tail, crossing the rear face at height yr.
-- The hind thigh leans 12 deg too, so on it they are square rings. On the flank each narrows out going forward
-- (lower ones start further back, following the haunch's curve).
local r12 = math.rad(12)
for i = 1, 7 do
	local yr = by + 0.72 - (i - 1) * PITCH
	local zs = ({ 0.8, 0.95, 1.1 })[i] or 1.2
	local n = Vector3.new(0, math.cos(r12), -math.sin(r12))
	local p = Vector3.new(0, yr, B.len / 2)
	local clip = { { p = Vector3.new(0, 0, zs), n = Vector3.new(0, 0, 1) } }
	-- below the thigh's top the flank is behind the thigh: only the rear face (between the thighs) shows
	if yr > by - B.h / 2 * B.tuck then table.insert(stripes, { p = p, n = n, hosts = { (yr < top) and "rump" or "body" }, clip = clip }) end
	if yr < top + 0.2 then table.insert(stripes, { p = p, n = n, hosts = { "legB" }, w = BW - 0.01 }) end
end
-- front thighs: three level rings at the same pitch
for _, y in { 0, -PITCH, -PITCH * 2 } do
	local cf = hosts.legF.cf * CFrame.new(0, y, 0)
	table.insert(stripes, { p = cf.Position, n = cf.UpVector, hosts = { "legF" } })
end

local function garter(g)
	-- dark ring just above the hoof (0.03 proud)
	local y = -g.slen / 2 + 0.32
	local f = 1 - (1 - L.shinTaper) * (0.5 - y / g.slen)
	return { { "box", { g.sw * f + 0.06, 0.16, g.sd * f + 0.06 }, { 0, y, 0 }, "base", rel = "shin" } }
end
local add = {
	Body = {},
	LegF = {},
	LegB = {},
	ShinF = garter(geo.F),
	ShinB = garter(geo.B),
	Head = {
		-- dark nose, darker forehead
		{ "box", { 0.7, 0.45, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "black", mat = "smooth" },
		{ "box", { 0.85, 1.1, 0.08 }, on = "skull", face = "top", uv = { 0, -0.15 }, sink = 0.05, color = "fore" }, -- flat patch, 0.03 proud
		-- eyes on the sides of the head
		{ "box", { 0.36, 0.36, 0.1 }, on = "skull", face = "right", uv = { 0.15, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
		{ "box", { 0.12, 0.12, 0.08 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
		-- very big ears out to the sides, pale inside
		{ "box", { 0.5, 0.7, 1.0 }, on = "skull", face = "right", uv = { -0.55, 0.55 }, sink = 0.1, rot = { 0, 0, 22 }, color = "ear", name = "ear", mirror = true,
			taper = { 0.6, 0.55, axis = "x" } },
		{ "box", { 0.3, 0.42, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.09, color = "face", mirror = true },
		-- two short ossicones, skin-covered, darker tip
		{ "box", { 0.26, 0.26, 0.5 }, on = "skull", face = "top", uv = { 0.45, -0.45 }, sink = 0.08, color = "fore", name = "ossicone", mirror = true,
			taper = { 0.7, 0.7, axis = "y" } },
		{ "box", { 0.2, 0.2, 0.12 }, on = "ossicone", face = "top", uv = { 0, 0 }, sink = 0.06, color = "base", mirror = true },
	},
}
paint(stripes, hosts, add, "white")

return {
	archetype = "Quadruped",
	name = "Okapi",
	scale = scale,
	bevel = 0.12,
	palette = { base = "2A160C", white = "F2ECE0", face = "D2B48A", black = "120D0A", hoof = "2A2018", ear = "4A2A18", fore = "6A3A1E" },
	body = B,
	leg = { len = L.len, thick = L.thick, depth = L.depth, knee = true, kneeAt = L.kneeAt, hoofH = L.hoofH, out = L.out, inset = L.inset, shinColor = "white",
		shape = { taper = L.taper, flare = L.flare, shoulder = L.shoulder, lean = L.lean, shinLean = L.shinLean, shinTaper = L.shinTaper, hoofSlope = 0.7 },
		hind = L.hind },
	neck = { len = 2.5, w = 1.1, d = 1.3, angle = 36, at = 0.32, inset = 0.02, taper = 0.72 },
	head = { w = 1.25, h = 1.25, len = 1.9, pitch = 30, up = 0.15, fwd = 0.3, color = "face",
		muzzle = { w = 0.95, h = 0.85, len = 0.8, v = -0.2, sink = 0.3, taper = { 0.8, { 1, 0.75 } } } },
	tail = { len = 1.3, thick = 0.24, angle = 15, at = 0.3, segments = 2, curve = -5, taper = 0.8, tuft = { thick = 0.38, len = 0.45, color = "black" } },
	add = add,
}
