-- Kraken archetype (2026-12-06, first built for a kraken boss). Fixed bone names and hierarchy
-- + animations. Published 2026-12-07 (smooth copies, owner's yes).
-- Bones: Body (root) -> Head -> Jaw (lower beak, built 20 degrees open: -rx opens), Abdomen (a ship-hull hood
-- leaning 27 degrees back, top 34 up), six ground tentacles of three bones each lying on the ground in an S
-- (LegAL -> LegAL2 -> LegAL3, LegBL.., LegCL.., right side mirrored), two raised tentacles ending in a hooked club
-- (ClawL -> ClawL2 -> ClawL3, ClawR..). Every joint frame is level at rest (model axes).
-- Pose = {rx, ry, rz, px, py, pz}: +rx = nose up / a raised thing tips back, +ry = turn left, +rz = tip to the
-- creature's left; py up, pz: - = forward. Mirrored bones (Claw, Leg) flip ry and rz per side.
-- Ground tentacles are written with helpers: yaw in degrees toward the front (mirrored per side), lift in degrees up
-- about the bone's own sideways axis. The first bone of each tentacle undoes the Body's motion, so the tentacles
-- stay on the floor while the Body lifts, dips and rocks.
-- Tuned on that kraken (41 wide, Body sits on the floor, pivot 3.0 up). Joint gaps stay closed up to 30
-- degrees of yaw and 20 of lift per tentacle joint. Sequences in the place: Kraken<Name> (smooth copies).
local V = Vector3.new
local rad, deg = math.rad, math.deg

local BODY = V(0, 3.0, 0) -- Body pivot (Roblox model axes, y above the floor)
-- left chains: pivot 1, pivot 2, pivot 3, tip (x, -forward); pivot 1 is 1.96 up
local CH = {
	A = { V(-5.6, 0, -2.6), V(-10.4, 0, -5.6), V(-15.0, 0, -7.2), V(-18.6, 0, -10.6) },
	B = { V(-6.0, 0, 1.6), V(-11.8, 0, 1.6), V(-16.6, 0, 3.4), V(-20.2, 0, 2.2) },
	C = { V(-3.1, 0, 5.4), V(-6.4, 0, 10.4), V(-10.6, 0, 14.2), V(-11.4, 0, 19.2) },
}
local PAIRS, SIDES = { "A", "B", "C" }, { "L", "R" }
local SIGN = { L = -1, R = 1 } -- forward yaw -> ry
local function phi(d) return math.atan2(-d.Z, d.X) end
local function wrap(a)
	while a > math.pi do a -= 2 * math.pi end
	while a < -math.pi do a += 2 * math.pi end
	return a
end
-- per tentacle bone: rest direction, the yaw that straightens it onto the bone before, the yaw that curls it in
local INFO = {}
for pair, c0 in CH do
	for _, side in SIDES do
		local c = {}
		for i, v in c0 do c[i] = if side == "R" then V(-v.X, 0, v.Z) else v end
		for k = 1, 3 do
			local function tipAfter(ry) return c[k] + CFrame.Angles(0, rad(ry), 0):VectorToWorldSpace(c[4] - c[k]) end
			local inward = if tipAfter(30).Magnitude < tipAfter(-30).Magnitude then 1 else -1
			local bend = if k > 1 then deg(wrap(phi(c[k + 1] - c[k]) - phi(c[k] - c[k - 1]))) else 0
			INFO["Leg" .. pair .. side .. (if k > 1 then tostring(k) else "")] = {
				dir = (c[k + 1] - c[k]).Unit, straight = -bend * SIGN[side], inward = inward * SIGN[side],
				pivot = V(c[k].X, 1.96, c[k].Z),
			}
		end
	end
end

local function cfOf(a)
	a = a or { 0 }
	return CFrame.new(a[4] or 0, a[5] or 0, a[6] or 0) * CFrame.fromOrientation(rad(a[1] or 0), rad(a[2] or 0), rad(a[3] or 0))
end
local function r3(x) return math.floor(x * 1000 + 0.5) / 1000 end
local function poseOf(cf)
	local rx, ry, rz = cf:ToOrientation()
	return { r3(deg(rx)), r3(deg(ry)), r3(deg(rz)), r3(cf.X), r3(cf.Y), r3(cf.Z) }
end
local function boneRot(name, side, yaw, lift)
	local i = INFO[name]
	return CFrame.Angles(0, rad(yaw * SIGN[side]), 0) * CFrame.fromAxisAngle(i.dir:Cross(Vector3.yAxis).Unit, rad(lift))
end
-- Fills the 18 tentacle bones of key k. tents(pair, side, info) returns y1, l1, y2, l2, y3, l3 (forward yaw, lift).
local function K(k, tents)
	local body = cfOf(k.Body)
	for _, pair in PAIRS do
		for _, side in SIDES do
			local n = "Leg" .. pair .. side
			local y1, l1, y2, l2, y3, l3 = tents(pair, side, INFO[n .. "2"], INFO[n .. "3"])
			local p = CFrame.new(INFO[n].pivot - BODY)
			k[n] = poseOf(p:Inverse() * body:Inverse() * p * boneRot(n, side, y1 or 0, l1 or 0))
			k[n .. "2"] = poseOf(boneRot(n .. "2", side, y2 or 0, l2 or 0))
			k[n .. "3"] = poseOf(boneRot(n .. "3", side, y3 or 0, l3 or 0))
		end
	end
	return k
end
local function still() return 0, 0, 0, 0, 0, 0 end
-- the raised tentacles: same rx both sides, rz given for the left (outward +) and mirrored
local function claws(k, a, b, c, rollA, rollB, rollC)
	k.ClawL, k.ClawL2, k.ClawL3 = { a, 0, rollA or 0 }, { b, 0, rollB or 0 }, { c, 0, rollC or 0 }
	k.ClawR, k.ClawR2, k.ClawR3 = { a, 0, -(rollA or 0) }, { b, 0, -(rollB or 0) }, { c, 0, -(rollC or 0) }
	return k
end

-- AttackSlam: the club pose on the hit frame (measured on the model: clubs flat on the floor, not below it)
-- (root -52 put the clubs 0.7-1.0 below the floor, -48 1.0 above; the clubs land 25 ahead of the Body)
local SLAM = { root = -50, c2 = -10, c3 = -16, bodyY = 0.55 }
-- Summoned: raised tentacles folded forward-down at the start (-60 with the body sunk 2: clubs 0.6 below);
-- Downed: where they fall (-56: clubs 0.06 above the floor) and how far the hull rolls (it never reaches the
-- floor: its lowest point stays 1.7+ up at any roll, so the roll is chosen by eye)
local FOLD = { root = -58, c2 = 0, c3 = 0 }
local DOWN = { root = -56, c2 = -6, c3 = -10, roll = 45 }

-- Idle (3.2 s): every ground tentacle carries a slow travelling wave, the raised ones sway like kelp, the hull
-- sways, the beak opens once, the body breathes.
local IDLE_T = 3.2
local function idleKey(t)
	local u = t / IDLE_T
	local w = 2 * math.pi * u
	local s = math.sin
	local k = { t = t, Body = { 0, 0, 0, 0, 0.125 * (1 - math.cos(w)), 0 }, Head = { 0 },
		Jaw = { -6 * math.max(0, 1 - math.abs(t - 1.6) / 0.4) }, Abdomen = { 2 * math.cos(w), 0, 3 * s(w) } }
	-- left and right opposite: when the left leans out the right leans in (mirrored rz with the same value)
	claws(k, 0, 0, 0, 4 * s(w), 6 * s(w - math.pi / 4), 8 * s(w - math.pi / 2))
	k.ClawR[3], k.ClawR2[3], k.ClawR3[3] = k.ClawL[3], k.ClawL2[3], k.ClawL3[3]
	return K(k, function(pair, side)
		local ph = ({ A = 0, B = 1 / 3, C = 2 / 3 })[pair] + (if side == "R" then 0.5 else 0)
		local a = 2 * math.pi * (u - ph)
		return 5 * s(a), 0, 8 * s(a - math.pi / 2), 0, 12 * s(a - math.pi), 3 * (1 - math.cos(a - math.pi))
	end)
end

-- Walk (1.2 s): a crawl in two groups. Phase 0-0.5 planted: the tip pulls straight back along the floor at a
-- steady pace, HALF studs a half loop (bone 1 goes about 14 forward -> 14 back, bones 2 and 3 bend so the tip
-- keeps a straight line: a plain yaw sweep slid the back tentacles' tips sideways); 0.5-1 lifted 10, reaching
-- forward with bones 2 and 3 straightening.
local WALK_T = 1.2
local HALF = 4.6 -- studs a planted tip pulls back per half loop: stride = 2 * HALF (the back pair reaches no further
-- with its joints within 30 degrees)
local GROUP = { AL = 0, BR = 0, CL = 0, AR = 0.5, BL = 0.5, CR = 0.5 }
local function chainOf(pair, side)
	local c = {}
	for i, v in CH[pair] do c[i] = if side == "R" then V(-v.X, 0, v.Z) else v end
	return c
end
-- tip of a tentacle for forward yaws y1, y2, y3 (planar: lift ignored)
local function tipOf(c, side, y1, y2, y3)
	local function rot(y, v) return CFrame.Angles(0, rad(y * SIGN[side]), 0):VectorToWorldSpace(v) end
	return c[1] + rot(y1, (c[2] - c[1]) + rot(y2, (c[3] - c[2]) + rot(y3, c[4] - c[3])))
end
-- yaws that put the tip on `target`, close to bone 1 at `y1nom` and bones 2, 3 straight; joints kept within 30
local function solve(c, side, target, y1nom)
	local y = { y1nom, 0, 0 }
	local function cost(a)
		local d = tipOf(c, side, a[1], a[2], a[3]) - target
		return d.X * d.X + d.Z * d.Z + 0.0004 * ((a[1] - y1nom) ^ 2 + a[2] ^ 2 + a[3] ^ 2)
	end
	local step = 4
	for _ = 1, 400 do
		local moved = false
		for i = 1, 3 do
			for _, dir in { 1, -1 } do
				local b = table.clone(y)
				b[i] = math.clamp(b[i] + dir * step, -30, 30)
				if cost(b) < cost(y) then y, moved = b, true end
			end
		end
		if not moved then
			step /= 2
			if step < 0.01 then break end
		end
	end
	return y
end
local PLANT = {} -- [pair..side][w*10] = { y1, y2, y3 }: planted poses from front (w = 0) to back (w = 1)
for _, pair in PAIRS do
	for _, side in SIDES do
		local c = chainOf(pair, side)
		-- the line each tip pulls along, centred where its joints can reach both ends (front pair a little back,
		-- back pair a little forward; a grid search left 0.4 / 0.7 studs of error at worst)
		local mid = tipOf(c, side, 0, 0, 0) + V(0, 0, ({ A = 1.4, B = 0, C = -1.0 })[pair])
		local list = {}
		for i = 0, 10 do
			local w = i / 10
			list[i] = solve(c, side, mid + V(0, 0, -HALF / 2 + HALF * w), 14 - 28 * w)
		end
		PLANT[pair .. side] = list
	end
end
local function planted(name, w)
	local list = PLANT[name]
	local f = math.clamp(w, 0, 1) * 10
	local i = math.min(math.floor(f), 9)
	local a, b, r = list[i], list[i + 1], f - i
	return a[1] + (b[1] - a[1]) * r, a[2] + (b[2] - a[2]) * r, a[3] + (b[3] - a[3]) * r
end
local function walkKey(t)
	local u = t / WALK_T
	local s = math.sin
	local k = { t = t, Body = { 0, 0, 2 * s(2 * math.pi * u), 0, 0.2 * (1 - math.cos(4 * math.pi * u)), 0 }, Head = { 0 },
		Jaw = { 0 }, Abdomen = { -4 * math.cos(4 * math.pi * (u - 0.125)) } }
	claws(k, 4, 2, 0, 6 * s(2 * math.pi * u), 3 * s(2 * math.pi * u - 1), 0)
	k.ClawR[3], k.ClawR2[3] = k.ClawL[3], k.ClawL2[3]
	return K(k, function(pair, side, i2, i3)
		local name = pair .. side
		local v = (u + GROUP[name]) % 1
		if v < 0.5 then
			local y1, y2, y3 = planted(name, v / 0.5)
			return y1, 0, y2, 0, y3, 0
		end
		-- swing: from the back pose to the front pose, lifted, bones 2 and 3 straightening on the way
		local q = (v - 0.5) / 0.5
		local e = (1 - math.cos(math.pi * q)) / 2
		local b1, b2, b3 = planted(name, 1)
		local f1, f2, f3 = planted(name, 0)
		local up = math.sin(math.pi * q)
		return b1 + (f1 - b1) * e, 10 * up, math.clamp(b2 + (f2 - b2) * e + 0.6 * up * i2.straight, -30, 30), 0,
			math.clamp(b3 + (f3 - b3) * e + 0.6 * up * i3.straight, -30, 30), 0
	end)
end

local function sample(fn, length, step)
	local keys = {}
	local n = math.floor(length / step + 0.5)
	for i = 0, n do table.insert(keys, fn(i * length / n)) end
	return keys
end

-- splay outward: front pair forward, back pair back, middle pair straightens
local function splay(a)
	return function(pair, side, i2, i3)
		if pair == "A" then return a, 0, 0, 0, 0, 0 end
		if pair == "C" then return -a, 0, 0, 0, 0, 0 end
		return 0, 0, a / 6 * 0.15 * i2.straight, 0, a / 6 * 0.15 * i3.straight, 0
	end
end
-- coiled in toward the body (bone 2 and bone 3 at the 30-degree joint limit), c = 1 coiled .. 0 unfurled
local function coil(cA, cB, cC)
	return function(pair, side, i2, i3)
		local c = ({ A = cA, B = cB, C = cC })[pair]
		return 0, 0, 30 * c * i2.inward, 0, 30 * c * i3.inward, 0
	end
end

return {
	-- Asset ids are per creator: publish these animations under your own account or group (the roblox-classic-rig /
	-- roblox-plate-creatures skills explain how) and paste the ids here. "" = not published yet.
	assets = { Idle = "", Walk = "",
		AttackSlam = "", Summoned = "",
		Downed = "", FidgetLook = "" },
	hierarchy = {
		Body = "RootPart", Head = "Body", Jaw = "Head", Abdomen = "Body",
		ClawL = "Body", ClawL2 = "ClawL", ClawL3 = "ClawL2", ClawR = "Body", ClawR2 = "ClawR", ClawR3 = "ClawR2",
		LegAL = "Body", LegAL2 = "LegAL", LegAL3 = "LegAL2", LegAR = "Body", LegAR2 = "LegAR", LegAR3 = "LegAR2",
		LegBL = "Body", LegBL2 = "LegBL", LegBL3 = "LegBL2", LegBR = "Body", LegBR2 = "LegBR", LegBR3 = "LegBR2",
		LegCL = "Body", LegCL2 = "LegCL", LegCL3 = "LegCL2", LegCR = "Body", LegCR2 = "LegCR", LegCR3 = "LegCR2",
	},
	sets = { Kraken = { Walk = "Walk", Idle = "Idle" } },
	-- `hit` = the time of the hit frame (AttackSlam: the Quadruped's name, length and hit time).
	actions = { AttackSlam = { hit = 0.4 }, Summoned = {}, Downed = { hold = true }, FidgetLook = {} },
	-- Walk: one loop moves the body `stride` studs at scale 1 (a planted tip pulls HALF back per half loop).
	walk = { walkCycle = WALK_T, stride = 2 * HALF },
	anims = {
		Idle = { length = IDLE_T, loop = true, priority = "Idle", keys = sample(idleKey, IDLE_T, 0.2) },
		Walk = { length = WALK_T, loop = true, priority = "Movement", keys = sample(walkKey, WALK_T, 0.1) },
		-- Slam: both raised tentacles rear back, then whip down onto the floor in front on the hit frame; the
		-- hull snaps forward, the ground tentacles splay, recover.
		AttackSlam = { length = 0.8, loop = false, priority = "Action", keys = {
			K(claws({ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Abdomen = { 0 } }, 0, 0, 0), still),
			K(claws({ t = 0.24, Body = { 2, 0, 0, 0, 0.5, 0.2 }, Head = { 5 }, Jaw = { -16 }, Abdomen = { 6 } }, 18, 14, 20), still),
			K(claws({ t = 0.33, Body = { -2, 0, 0, 0, 0.5, -0.1 }, Head = { 0 }, Jaw = { -12 }, Abdomen = { -2 } },
				SLAM.root * 0.55, SLAM.c2 * 0.3, SLAM.c3 * 0.3), still),
			K(claws({ t = 0.4, Body = { -5, 0, 0, 0, SLAM.bodyY, -0.3 }, Head = { -4 }, Jaw = { -4 }, Abdomen = { -8 } },
				SLAM.root, SLAM.c2, SLAM.c3), still),
			K(claws({ t = 0.5, Body = { -4, 0, 0, 0, SLAM.bodyY * 0.9, -0.25 }, Head = { -3 }, Jaw = { -4 }, Abdomen = { -6 } },
				SLAM.root, SLAM.c2, SLAM.c3), splay(6)),
			K(claws({ t = 0.58, Body = { -3, 0, 0, 0, SLAM.bodyY * 0.7, -0.2 }, Head = { -2 }, Jaw = { 0 }, Abdomen = { -4 } },
				SLAM.root * 0.95, SLAM.c2, SLAM.c3), splay(6)),
			K(claws({ t = 0.8, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Abdomen = { 0 } }, 0, 0, 0), still),
		} },
		-- Summoned: collapsed (body sunk, tentacles coiled, clubs folded down, hull bowed), rises, unfurls front
		-- pair first, the clubs shoot up past rest with the beak wide, settles.
		Summoned = { length = 2.0, loop = false, priority = "Action", keys = {
			K(claws({ t = 0, Body = { 0, 0, 0, 0, -2, 0 }, Head = { -8 }, Jaw = { 0 }, Abdomen = { -20 } }, FOLD.root, FOLD.c2, FOLD.c3), coil(1, 1, 1)),
			K(claws({ t = 0.6, Body = { 0, 0, 2, 0, -1.9, 0 }, Head = { -8, 3, 0 }, Jaw = { 4 }, Abdomen = { -19, 0, -2 } },
				FOLD.root + 2, FOLD.c2, FOLD.c3), coil(1, 1, 1)),
			K(claws({ t = 0.95, Body = { 2, 0, 0, 0, 0.4, 0 }, Head = { 4 }, Jaw = { -8 }, Abdomen = { 2 } }, -12, 4, 6), coil(0, 0.5, 0.9)),
			K(claws({ t = 1.15, Body = { 3, 0, 0, 0, 0.5, 0 }, Head = { 6 }, Jaw = { -14 }, Abdomen = { 5 } }, 8, 6, 8), coil(0, 0, 0.4)),
			K(claws({ t = 1.3, Body = { 3, 0, 0, 0, 0.45, 0 }, Head = { 6 }, Jaw = { -16 }, Abdomen = { 5 } }, 12, 6, 8), coil(0, 0, 0)),
			K(claws({ t = 1.6, Body = { 1, 0, 0, 0, 0.15, 0 }, Head = { 2 }, Jaw = { -6 }, Abdomen = { 1 } }, -3, -1, -2), still),
			K(claws({ t = 2.0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Abdomen = { 0 } }, 0, 0, 0), still),
		} },
		-- Downed: knocked up, then the hull topples to the creature's left, the clubs fall forward onto the floor,
		-- the ground tentacles go limp and splay, head down, beak open. Holds.
		Downed = { length = 0.8, loop = false, priority = "Action", keys = {
			K(claws({ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Abdomen = { 0 } }, 0, 0, 0), still),
			K(claws({ t = 0.12, Body = { 4, 0, 0, 0, 0.6, 0.2 }, Head = { 6 }, Jaw = { -10 }, Abdomen = { 8 } }, 10, 4, 6), still),
			K(claws({ t = 0.45, Body = { 0, 0, 0, 0, 0.15, 0 }, Head = { -4 }, Jaw = { -6 }, Abdomen = { -2, 0, DOWN.roll * 0.6 } },
				DOWN.root * 0.7, DOWN.c2 * 0.5, DOWN.c3 * 0.5), splay(5)),
			K(claws({ t = 0.68, Body = { 0 }, Head = { -8 }, Jaw = { -10 }, Abdomen = { -3, 0, DOWN.roll } },
				DOWN.root, DOWN.c2, DOWN.c3), splay(10)),
			K(claws({ t = 0.8, Body = { 0 }, Head = { -8 }, Jaw = { -10 }, Abdomen = { -3, 0, DOWN.roll - 1.5 } },
				DOWN.root + 1, DOWN.c2, DOWN.c3), splay(10)),
		} },
		-- Fidget: the head turns one way, then the other; the left club taps twice. Head and ClawL3 only.
		FidgetLook = { length = 2.2, loop = false, priority = "Action", keys = {
			{ t = 0, Head = { 0 }, ClawL3 = { 0 } },
			{ t = 0.45, Head = { 0, 8, 0 } },
			{ t = 0.75, Head = { 0, 8, 0 }, ClawL3 = { 0 } },
			{ t = 0.9, ClawL3 = { -14 } },
			{ t = 1.05, ClawL3 = { 4 } },
			{ t = 1.2, Head = { 0, 0, 0 }, ClawL3 = { -14 } },
			{ t = 1.4, ClawL3 = { 0 } },
			{ t = 1.6, Head = { 0, -8, 0 } },
			{ t = 1.85, Head = { 0, -8, 0 } },
			{ t = 2.2, Head = { 0 }, ClawL3 = { 0 } },
		} },
	},
}
