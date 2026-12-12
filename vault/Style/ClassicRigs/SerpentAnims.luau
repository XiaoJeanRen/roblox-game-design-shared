-- Serpent archetype (2026-12-06, first built for a cobra): a REARED snake. The rear two thirds lie on
-- the ground, the front third stands up as a column with the head on top (a cobra, a fire serpent).
-- Required chain: Body -> Neck -> Neck2 -> Head, Body -> Tail -> Tail2 -> ... (as many as the model has, up to
-- Tail8). Optional leaves: Jaw (Head), HoodL / HoodR (Neck2: the two halves of a hood or frill).
-- Rest pose: tail on the ground (an S built into the mesh), column upright, head level, hood spread.
-- Pose = {rx, ry, rz, px, py, pz}; +rx = lean back / look up, +ry = turn left, +rz = tip to the creature's left.
-- Hood: HoodL +ry / HoodR -ry folds the halves BACK (closed); HoodL -ry / HoodR +ry cups them forward (flared).
-- Jaw: -rx opens. Body pz: - = forward.
-- Tuned on a cobra (16 studs long, column 8.4 tall from the Neck pivot, tail joints about 2 studs apart,
-- the rest S has a wavelength of 8.4 studs). Sequences in the place: Serpent<Name>. Published 2026-12-06 (ids in `assets`).
local MAX = 8
local hierarchy = {
	Body = "RootPart", Neck = "Body", Neck2 = "Neck", Head = "Neck2", Jaw = "Head",
	HoodL = "Neck2", HoodR = "Neck2", Tail = "Body",
}
for i = 2, MAX do hierarchy["Tail" .. i] = if i == 2 then "Tail" else "Tail" .. (i - 1) end
hierarchy.Tail2 = "Tail"

local sin, tau = math.sin, math.pi * 2
local function tailName(i) return if i == 1 then "Tail" else "Tail" .. i end
-- every tail bone to one pose function f(i) -> {rx, ry, rz}
local function tails(key, f)
	for i = 1, MAX do key[tailName(i)] = f(i) end
	return key
end
local function zeroTails(key) return tails(key, function() return { 0 } end) end
-- f(key, phase 0..1) fills one keyframe; steps + 1 keyframes, the last equal to the first
local function make(length, priority, steps, f)
	local keys = {}
	for k = 0, steps do
		local key = { t = length * k / steps }
		f(key, (k % steps) / steps)
		table.insert(keys, key)
	end
	return { length = length, loop = true, priority = priority, keys = keys }
end

local STEP = math.rad(86) -- phase per tail joint: joints 2 studs apart on an 8.4 stud wave

return {
	-- published 2026-12-06 as R.smoothSequence copies
	-- Asset ids are per creator: publish these animations under your own account or group (the roblox-classic-rig /
	-- roblox-plate-creatures skills explain how) and paste the ids here. "" = not published yet.
	assets = { Walk = "", Idle = "",
		AttackStrike = "", Summoned = "", Downed = "",
		FidgetLook = "", FidgetHiss = "" },
	hierarchy = hierarchy,
	sets = { Serpent = { Walk = "Walk", Idle = "Idle" } },
	-- `hit` = the time of the hit frame.
	actions = { AttackStrike = { hit = 0.25 }, Summoned = {}, Downed = { hold = true }, FidgetLook = {}, FidgetHiss = {} },
	anims = {
		-- Slither: a wave runs down the tail (one wavelength per loop, so at stride speed the wave stands still
		-- on the ground). The column leans into the travel and stays steady: the Neck cancels the Body's yaw.
		-- The hood is half folded back while it moves.
		Walk = make(1.0, "Movement", 8, function(key, p)
			local a = tau * p
			key.Body = { 0, -5 * sin(a + 0.5), 0, 0.18 * sin(a + 0.5), 0, 0 }
			key.Neck = { -7 + 1.5 * sin(2 * a), 5 * sin(a + 0.5), 2.5 * sin(a) }
			key.Neck2 = { -4, 0, -2.5 * sin(a) }
			key.Head = { 10 - 1.5 * sin(2 * a), 0, 0 }
			key.Jaw = { -4 }
			key.HoodL = { 0, 14, 0 }
			key.HoodR = { 0, -14, 0 }
			tails(key, function(i) return { 0, (14 + 2.5 * i) * sin(a - i * STEP), 0 } end)
		end),
		-- Idle: breathing only. The column sways a hair back and forth, the hood opens and closes a little with
		-- each breath, the tail tip drifts. The head never turns here (that is a fidget).
		Idle = { length = 4.0, loop = true, priority = "Idle", keys = {
			zeroTails({ t = 0, Body = { 0 }, Neck = { 0 }, Neck2 = { 0 }, Head = { 0 }, Jaw = { 0 }, HoodL = { 0 }, HoodR = { 0 } }),
			tails({ t = 1.0, Neck = { 2 }, Neck2 = { -1.5 }, Head = { -1.5 }, HoodL = { 0, -5, 0 }, HoodR = { 0, 5, 0 } },
				function(i) return { 0, if i >= 4 then 2.5 * (i - 3) else 0, 0 } end),
			zeroTails({ t = 2.0, Neck = { 0 }, Neck2 = { 0 }, Head = { 0 }, HoodL = { 0 }, HoodR = { 0 } }),
			tails({ t = 3.0, Neck = { 2 }, Neck2 = { -1.5 }, Head = { -1.5 }, HoodL = { 0, -5, 0 }, HoodR = { 0, 5, 0 } },
				function(i) return { 0, if i >= 4 then -2.5 * (i - 3) else 0, 0 } end),
			zeroTails({ t = 4.0, Body = { 0 }, Neck = { 0 }, Neck2 = { 0 }, Head = { 0 }, Jaw = { 0 }, HoodL = { 0 }, HoodR = { 0 } }),
		} },
		-- Strike: the column rears back with the jaw opening and the hood flaring, whips forward and down so the
		-- head lands about 6 studs ahead of the base, the jaw snaps shut on the hit frame, recoil, recover. The
		-- tail whips the other way as a counterweight.
		AttackStrike = { length = 0.6, loop = false, priority = "Action", keys = {
			zeroTails({ t = 0, Body = { 0 }, Neck = { 0 }, Neck2 = { 0 }, Head = { 0 }, Jaw = { 0 }, HoodL = { 0 }, HoodR = { 0 } }),
			tails({ t = 0.13, Body = { 0, 0, 0, 0, 0, 0.25 }, Neck = { 14 }, Neck2 = { 12 }, Head = { -14 }, Jaw = { -38 },
				HoodL = { 0, -10, 0 }, HoodR = { 0, 10, 0 } }, function(i) return { 0, 4 * i, 0 } end),
			{ t = 0.22, Body = { 0, 0, 0, 0, 0, -0.5 }, Neck = { -34 }, Neck2 = { -26 }, Head = { 34 }, Jaw = { -44 },
				HoodL = { 0, 12, 0 }, HoodR = { 0, -12, 0 } },
			tails({ t = 0.25, Body = { 0, 0, 0, 0, 0, -0.65 }, Neck = { -40 }, Neck2 = { -30 }, Head = { 38 }, Jaw = { 4 },
				HoodL = { 0, 16, 0 }, HoodR = { 0, -16, 0 } }, function(i) return { 0, -5 * i, 0 } end),
			{ t = 0.36, Body = { 0, 0, 0, 0, 0, -0.3 }, Neck = { -22 }, Neck2 = { -16 }, Head = { 20 }, Jaw = { -8 },
				HoodL = { 0, 6, 0 }, HoodR = { 0, -6, 0 } },
			zeroTails({ t = 0.6, Body = { 0 }, Neck = { 0 }, Neck2 = { 0 }, Head = { 0 }, Jaw = { 0 }, HoodL = { 0 }, HoodR = { 0 } }),
		} },
		-- Summoned: bowed to the ground with the hood shut, a tremble, rises past upright, the hood snaps open
		-- with the jaw wide (the hiss), sways left and right showing the hood while the tail tip rattles, settles.
		Summoned = { length = 2.0, loop = false, priority = "Action", keys = {
			tails({ t = 0, Body = { 0 }, Neck = { -52 }, Neck2 = { -46 }, Head = { 30 }, Jaw = { 0 },
				HoodL = { 0, 62, 0 }, HoodR = { 0, -62, 0 } }, function(i) return { 0, 6 * (i % 2 == 0 and 1 or -1), 0 } end),
			{ t = 0.6, Neck = { -50, 0, 3 }, Neck2 = { -46 }, Head = { 30, 6, 0 }, HoodL = { 0, 60, 0 }, HoodR = { 0, -60, 0 } },
			tails({ t = 0.95, Neck = { 9 }, Neck2 = { 7 }, Head = { -8 }, Jaw = { -40 },
				HoodL = { 0, -12, 0 }, HoodR = { 0, 12, 0 } }, function(i) return { 0, if i >= 4 then 14 else 0, 0 } end),
			tails({ t = 1.2, Neck = { 7, 9, 0 }, Neck2 = { 5, 5, 0 }, Head = { -6, -10, 0 }, Jaw = { -36 },
				HoodL = { 0, -10, 0 }, HoodR = { 0, 10, 0 } }, function(i) return { 0, if i >= 4 then -14 else 0, 0 } end),
			tails({ t = 1.45, Neck = { 7, -9, 0 }, Neck2 = { 5, -5, 0 }, Head = { -6, 10, 0 }, Jaw = { -36 },
				HoodL = { 0, -10, 0 }, HoodR = { 0, 10, 0 } }, function(i) return { 0, if i >= 4 then 14 else 0, 0 } end),
			tails({ t = 1.7, Neck = { 3 }, Neck2 = { 2 }, Head = { -3 }, Jaw = { -6 },
				HoodL = { 0, -4, 0 }, HoodR = { 0, 4, 0 } }, function(i) return { 0, if i >= 4 then -5 else 0, 0 } end),
			zeroTails({ t = 2.0, Body = { 0 }, Neck = { 0 }, Neck2 = { 0 }, Head = { 0 }, Jaw = { 0 }, HoodL = { 0 }, HoodR = { 0 } }),
		} },
		-- Downed: jolts back, the hood shuts, and the column topples to the creature's left and lies along the
		-- ground with the jaw open; the tail goes slack. Holds the last frame.
		Downed = { length = 0.8, loop = false, priority = "Action", keys = {
			zeroTails({ t = 0, Body = { 0 }, Neck = { 0 }, Neck2 = { 0 }, Head = { 0 }, Jaw = { 0 }, HoodL = { 0 }, HoodR = { 0 } }),
			{ t = 0.1, Neck = { 12 }, Neck2 = { 9 }, Head = { 10 }, Jaw = { -30 }, HoodL = { 0, -8, 0 }, HoodR = { 0, 8, 0 } },
			tails({ t = 0.42, Neck = { 0, 0, 40 }, Neck2 = { -6, 0, 22 }, Head = { 0, 0, 10 }, Jaw = { -18 },
				HoodL = { 0, 50, 0 }, HoodR = { 0, -50, 0 } }, function(i) return { 0, 5 * (i % 2 == 0 and 1 or -1), 0 } end),
			tails({ t = 0.65, Neck = { -4, 0, 62 }, Neck2 = { -8, 0, 30 }, Head = { 0, 12, 6 }, Jaw = { -26 },
				HoodL = { 0, 74, 0 }, HoodR = { 0, -74, 0 } }, function(i) return { 0, 8 * (i % 2 == 0 and 1 or -1), 0 } end),
			tails({ t = 0.8, Neck = { -4, 0, 58 }, Neck2 = { -8, 0, 28 }, Head = { 0, 12, 6 }, Jaw = { -24 },
				HoodL = { 0, 72, 0 }, HoodR = { 0, -72, 0 } }, function(i) return { 0, 8 * (i % 2 == 0 and 1 or -1), 0 } end),
		} },
		-- Fidget, look: the head and the top of the column turn to one side, the hood opening a little, and come back.
		FidgetLook = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Neck = { 0 }, Neck2 = { 0 }, Head = { 0 }, Jaw = { 0 }, HoodL = { 0 }, HoodR = { 0 } },
			{ t = 0.4, Neck = { 0, 8, 0 }, Neck2 = { 0, 10, 0 }, Head = { 0, 12, 0 }, HoodL = { 0, -5, 0 }, HoodR = { 0, 5, 0 } },
			{ t = 0.95, Neck = { 0, 9, 0 }, Neck2 = { 0, 11, 0 }, Head = { -3, 14, 0 }, Jaw = { -10 }, HoodL = { 0, -6, 0 }, HoodR = { 0, 6, 0 } },
			{ t = 1.5, Neck = { 0, 8, 0 }, Neck2 = { 0, 10, 0 }, Head = { 0, 12, 0 }, Jaw = { 0 }, HoodL = { 0, -5, 0 }, HoodR = { 0, 5, 0 } },
			{ t = 2.0, Neck = { 0 }, Neck2 = { 0 }, Head = { 0 }, Jaw = { 0 }, HoodL = { 0 }, HoodR = { 0 } },
		} },
		-- Fidget, hiss: rears back a little, flares the hood, opens the jaw and shakes the tail tip, settles.
		FidgetHiss = { length = 1.6, loop = false, priority = "Action", keys = {
			zeroTails({ t = 0, Neck = { 0 }, Neck2 = { 0 }, Head = { 0 }, Jaw = { 0 }, HoodL = { 0 }, HoodR = { 0 } }),
			tails({ t = 0.3, Neck = { 6 }, Neck2 = { 5 }, Head = { -6 }, Jaw = { -30 }, HoodL = { 0, -10, 0 }, HoodR = { 0, 10, 0 } },
				function(i) return { 0, if i >= 4 then 12 else 0, 0 } end),
			tails({ t = 0.5, Jaw = { -34 } }, function(i) return { 0, if i >= 4 then -12 else 0, 0 } end),
			tails({ t = 0.7, Jaw = { -30 } }, function(i) return { 0, if i >= 4 then 12 else 0, 0 } end),
			tails({ t = 0.9, Neck = { 6 }, Neck2 = { 5 }, Head = { -6 }, Jaw = { -30 }, HoodL = { 0, -10, 0 }, HoodR = { 0, 10, 0 } },
				function(i) return { 0, if i >= 4 then -12 else 0, 0 } end),
			zeroTails({ t = 1.6, Neck = { 0 }, Neck2 = { 0 }, Head = { 0 }, Jaw = { 0 }, HoodL = { 0 }, HoodR = { 0 } }),
		} },
	},
}
