-- Insect archetype (2026-11-27): fixed bone names and hierarchy + animations shared by every insect-type model.
-- Required: Body, LegAR / LegAL, LegBR / LegBL, LegCR / LegCL. Optional leaves: Head, Abdomen, LegDR / LegDL,
-- ClawR / ClawL, Tail. Rest pose: standing on angled legs. Pose = {rx, ry, rz, px, py, pz}.
-- Legs are mirrored bones, so a swing forward is +ry on the right side and -ry on the left; a lift is +rz on the
-- right and -rz on the left. Walk is the alternating gait: (AR, BL, CR, DL) move together, then (AL, BR, CL, DR).
-- Sequences in the place: InsectWalk, InsectIdle. Not published.
local S, LIFT = 17, 13 -- swing and lift, degrees
local set1 = { LegAR = 1, LegBL = -1, LegCR = 1, LegDL = -1 } -- value = side sign (right 1, left -1)
local set2 = { LegAL = -1, LegBR = 1, LegCL = -1, LegDR = 1 }
-- phase: 1 = planted forward, -1 = planted back, 0 = mid-swing in the air
local function legs(key, a, b)
	for bone, side in set1 do key[bone] = { 0, S * a * side, (a == 0) and LIFT * side or 0 } end
	for bone, side in set2 do key[bone] = { 0, S * b * side, (b == 0) and LIFT * side or 0 } end
	return key
end
-- Every leg at once: `swing` degrees forward and `lift` degrees up (mirrored per side); `only` overrides a pair,
-- e.g. { A = { swing, lift } }.
local function all(key, swing, lift, only)
	for _, pair in { "A", "B", "C", "D" } do
		local o = only and only[pair]
		local s, l = o and o[1] or swing, o and o[2] or lift
		key["Leg" .. pair .. "R"] = { 0, s, l }
		key["Leg" .. pair .. "L"] = { 0, -s, -l }
	end
	return key
end
return {
	-- 2026-12-06: all but Idle and IdleCalm are smooth bakes (R.smoothSequence of the same keys, see ClassicRig.luau).
	-- Asset ids are per creator: publish these animations under your own account or group (the roblox-classic-rig /
	-- roblox-plate-creatures skills explain how) and paste the ids here. "" = not published yet.
	assets = { Walk = "", Idle = "",
		-- actions
		AttackStab = "", Summoned = "", Downed = "",
		-- calm idle and fidgets
		IdleCalm = "", FidgetLook = "", FidgetLegs = "", FidgetShake = "" },
	hierarchy = {
		Body = "RootPart", Head = "Body", Abdomen = "Body", Tail = "Body", ClawR = "Body", ClawL = "Body",
		LegAR = "Body", LegAL = "Body", LegBR = "Body", LegBL = "Body", LegCR = "Body", LegCL = "Body", LegDR = "Body", LegDL = "Body",
		Jaw = "Head", -- optional leaf; only the action animations key it
	},
	sets = { Insect = { Walk = "Walk", Idle = "Idle" } },
	-- Action animations (2026-12-03, published 2026-12-03, ids in `assets`). One-shots, priority Action.
	-- `hit` = the time of the hit frame. Tuned on a spider (belly 1.4 above the ground, legs reaching
	-- 3.6 out). Sequences: Insect<Name>.
	actions = { AttackStab = { hit = 0.25 }, Summoned = {}, Downed = { hold = true } },
	anims = {
		-- Stab: the front of the body rears up with the first two leg pairs raised, both front legs come down
		-- on the target on the hit frame while the body drops forward, recover.
		AttackStab = { length = 0.6, loop = false, priority = "Action", keys = {
			all({ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Abdomen = { 0 }, Tail = { 0 }, ClawR = { 0 }, ClawL = { 0 } }, 0, 0),
			{ t = 0.13, Body = { 22, 0, 0, 0, 0.35, 0.3 }, Head = { 10 }, Jaw = { -25 }, Abdomen = { -15 }, Tail = { 20 },
				ClawR = { 30, -20, 0 }, ClawL = { 30, 20, 0 },
				LegAR = { 0, 25, 55 }, LegAL = { 0, -25, -55 }, LegBR = { 0, 10, 25 }, LegBL = { 0, -10, -25 },
				LegCR = { -12 }, LegCL = { -12 }, LegDR = { -14 }, LegDL = { -14 } },
			{ t = 0.22, Body = { -10, 0, 0, 0, -0.1, -0.7 }, Head = { -5 }, Jaw = { -35 }, Abdomen = { 8 },
				ClawR = { -10, 15, 0 }, ClawL = { -10, -15, 0 },
				LegAR = { 0, 35, 10 }, LegAL = { 0, -35, -10 }, LegBR = { 0, 15, 0 }, LegBL = { 0, -15, 0 },
				LegCR = { 6, -10, 0 }, LegCL = { 6, 10, 0 }, LegDR = { 6, -10, 0 }, LegDL = { 6, 10, 0 } },
			{ t = 0.25, Body = { -14, 0, 0, 0, -0.15, -0.85 }, Jaw = { 0 }, Abdomen = { 12 }, Tail = { -15 },
				LegAR = { 0, 38, -16 }, LegAL = { 0, -38, 16 } },
			{ t = 0.34, Body = { -6, 0, 0, 0, -0.08, -0.5 }, Head = { 0 }, LegAR = { 0, 20, 0 }, LegAL = { 0, -20, 0 },
				LegBR = { 0, 8, 0 }, LegBL = { 0, -8, 0 }, LegCR = { 3, -6, 0 }, LegCL = { 3, 6, 0 }, LegDR = { 3, -6, 0 }, LegDL = { 3, 6, 0 } },
			all({ t = 0.6, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Abdomen = { 0 }, Tail = { 0 }, ClawR = { 0 }, ClawL = { 0 } }, 0, 0),
		} },
		-- Summoned: flat on its belly with the knees up, trembles, pushes up tall with the front legs raised
		-- in a threat display, waves them, settles.
		-- Retimed 1.2 s -> 2.0 s on 2026-12-03 (owner: too short in the reveal): longer crouch and display.
		Summoned = { length = 2.0, loop = false, priority = "Action", keys = {
			all({ t = 0, Body = { 0, 0, 0, 0, -1.25, 0 }, Head = { -15 }, Jaw = { 0 }, Abdomen = { -8 }, Tail = { -10 }, ClawR = { 0 }, ClawL = { 0 } }, 0, 24),
			{ t = 0.6, Body = { 0, 0, 3, 0, -1.2, 0 }, Head = { -15, 6, 0 } },
			all({ t = 0.95, Body = { 12, 0, 0, 0, 0.3, 0 }, Head = { 10 }, Jaw = { -30 }, Abdomen = { 14 }, Tail = { 25 },
				ClawR = { 25, -25, 0 }, ClawL = { 25, 25, 0 } }, 0, -6, { A = { 22, 52 } }),
			{ t = 1.23, LegAR = { 0, 32, 38 }, LegAL = { 0, -12, -60 } },
			{ t = 1.47, Body = { 8, 0, 0, 0, 0.2, 0 }, Jaw = { -28 }, LegAR = { 0, 12, 60 }, LegAL = { 0, -32, -38 } },
			all({ t = 1.73, Body = { 2, 0, 0, 0, 0.05, 0 }, Head = { 3 }, Jaw = { 0 }, Abdomen = { 4 }, Tail = { 6 },
				ClawR = { 0 }, ClawL = { 0 } }, 0, -2, { A = { 8, 10 } }),
			all({ t = 2, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Abdomen = { 0 }, Tail = { 0 }, ClawR = { 0 }, ClawL = { 0 } }, 0, 0),
		} },
		-- Downed: knocked back, the body drops onto its belly and tilts, the legs curl up over it (the way a
		-- dead spider's legs curl), stays there.
		Downed = { length = 0.8, loop = false, priority = "Action", keys = {
			all({ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Abdomen = { 0 }, Tail = { 0 }, ClawR = { 0 }, ClawL = { 0 } }, 0, 0),
			{ t = 0.1, Body = { 12, 0, 0, 0, 0.2, 0.3 }, Head = { 12 }, Jaw = { -25 }, LegAR = { 0, 10, 30 }, LegAL = { 0, -10, -30 } },
			all({ t = 0.42, Body = { 0, 0, 8, 0, -1.2, 0.2 }, Head = { -10 }, Abdomen = { -10 }, Tail = { -10 } }, 0, 30),
			all({ t = 0.65, Body = { 0, 0, 14, 0, -1.3, 0.2 }, Head = { -20 }, Jaw = { -20 }, Abdomen = { -18 }, Tail = { -20 },
				ClawR = { 20, 10, 0 }, ClawL = { 20, -10, 0 } }, -8, 68),
			all({ t = 0.8, Body = { 0, 0, 12, 0, -1.25, 0.2 }, Head = { -20 }, Jaw = { -20 }, Abdomen = { -18 }, Tail = { -20 },
				ClawR = { 20, 10, 0 }, ClawL = { 20, -10, 0 } }, -8, 62),
		} },
		Walk = { length = 0.5, loop = true, priority = "Movement", keys = {
			legs({ t = 0, Body = { 0, 3, 1.5 }, Head = { 0, -3, 0 }, Abdomen = { 0, -4, 0 }, Tail = { 3 }, ClawR = { 0, 5, 0 }, ClawL = { 0, 5, 0 } }, 1, -1),
			legs({ t = 0.125, Body = { 0, 0, 0, 0, 0.06, 0 } }, -0.2, 0),
			legs({ t = 0.25, Body = { 0, -3, -1.5 }, Head = { 0, 3, 0 }, Abdomen = { 0, 4, 0 }, Tail = { -3 }, ClawR = { 0, -5, 0 }, ClawL = { 0, -5, 0 } }, -1, 1),
			legs({ t = 0.375, Body = { 0, 0, 0, 0, 0.06, 0 } }, 0, -0.2),
			legs({ t = 0.5, Body = { 0, 3, 1.5 }, Head = { 0, -3, 0 }, Abdomen = { 0, -4, 0 }, Tail = { 3 }, ClawR = { 0, 5, 0 }, ClawL = { 0, 5, 0 } }, 1, -1),
		} },
		Idle = { length = 2.4, loop = true, priority = "Idle", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Abdomen = { 0 }, Tail = { 0 }, ClawR = { 0 }, ClawL = { 0 }, LegAR = { 0 }, LegAL = { 0 } },
			{ t = 0.6, Body = { 0, 0, 0, 0, 0.05, 0 }, Head = { 3, 8, 0 }, Abdomen = { 4 }, Tail = { 6 }, ClawR = { 0, -12, 0 }, ClawL = { 0, 12, 0 } },
			{ t = 1.2, Body = { 0 }, Head = { 0 }, Abdomen = { 0 }, Tail = { 0 }, ClawR = { 0 }, ClawL = { 0 }, LegAR = { 0, 0, 10 }, LegAL = { 0, 0, -10 } },
			{ t = 1.8, Body = { 0, 0, 0, 0, 0.05, 0 }, Head = { 3, -8, 0 }, Abdomen = { 4 }, Tail = { 6 }, ClawR = { 0, -12, 0 }, ClawL = { 0, 12, 0 } },
			{ t = 2.4, Body = { 0 }, Head = { 0 }, Abdomen = { 0 }, Tail = { 0 }, ClawR = { 0 }, ClawL = { 0 }, LegAR = { 0 }, LegAL = { 0 } },
		} },
		-- Calm idle (2026-12-03, owner: the head turning left-right all the time on a whole army is annoying;
		-- published 2026-12-03, ids in `assets`): the body rises and sinks slowly, the abdomen pulses; the head never turns here. Looking
		-- around is a fidget, played now and then by game code (ClassicRigAnimator `fidgets`). Sequence:
		-- InsectIdleCalm.
		IdleCalm = { length = 4.0, loop = true, priority = "Idle", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Abdomen = { 0 }, Tail = { 0 }, ClawR = { 0 }, ClawL = { 0 }, LegAR = { 0 }, LegAL = { 0 } },
			{ t = 1.0, Body = { 0, 0, 0, 0, 0.05, 0 }, Head = { 1.5 }, Abdomen = { 3 }, Tail = { 4 }, ClawR = { 0, -4, 0 }, ClawL = { 0, 4, 0 } },
			{ t = 2.0, Body = { 0 }, Head = { 0 }, Abdomen = { 0 }, Tail = { 0 }, ClawR = { 0 }, ClawL = { 0 } },
			{ t = 3.0, Body = { 0, 0, 0, 0, 0.05, 0 }, Head = { 1.5 }, Abdomen = { 3 }, Tail = { 4 }, ClawR = { 0, -4, 0 }, ClawL = { 0, 4, 0 } },
			{ t = 4.0, Body = { 0 }, Head = { 0 }, Abdomen = { 0 }, Tail = { 0 }, ClawR = { 0 }, ClawL = { 0 }, LegAR = { 0 }, LegAL = { 0 } },
		} },
		-- Fidgets (2026-12-03, published 2026-12-03, ids in `assets`): short one-shots over the calm idle. Sequences: Insect<Name>.
		-- Look: the head turns to one side with the claws opening, comes back.
		FidgetLook = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Abdomen = { 0 }, ClawR = { 0 }, ClawL = { 0 } },
			{ t = 0.35, Body = { 0, 6, 0 }, Head = { 2, 16, 0 }, Abdomen = { 0, -6, 0 }, ClawR = { 0, -14, 0 }, ClawL = { 0, 14, 0 } },
			{ t = 0.9, Body = { 0, 7, 0 }, Head = { 2, 18, 6 }, Jaw = { -14 }, Abdomen = { 0, -7, 0 }, ClawR = { 0, -16, 0 }, ClawL = { 0, 16, 0 } },
			{ t = 1.45, Body = { 0, 6, 0 }, Head = { 2, 16, 0 }, Jaw = { 0 }, Abdomen = { 0, -6, 0 }, ClawR = { 0, -14, 0 }, ClawL = { 0, 14, 0 } },
			{ t = 2.0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Abdomen = { 0 }, ClawR = { 0 }, ClawL = { 0 } },
		} },
		-- Legs: lifts the two front legs and taps them in the air one after the other (cleaning them).
		FidgetLegs = { length = 1.8, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, LegAR = { 0 }, LegAL = { 0 } },
			{ t = 0.3, Body = { 5, 0, 0, 0, 0.08, 0 }, Head = { -6 }, LegAR = { 0, 22, 42 }, LegAL = { 0, -22, -42 } },
			{ t = 0.55, Jaw = { -12 }, LegAR = { 0, 30, 28 }, LegAL = { 0, -14, -52 } },
			{ t = 0.8, Jaw = { 0 }, LegAR = { 0, 14, 52 }, LegAL = { 0, -30, -28 } },
			{ t = 1.05, Jaw = { -12 }, LegAR = { 0, 30, 28 }, LegAL = { 0, -14, -52 } },
			{ t = 1.3, Body = { 5, 0, 0, 0, 0.08, 0 }, Head = { -6 }, Jaw = { 0 }, LegAR = { 0, 18, 44 }, LegAL = { 0, -18, -44 } },
			{ t = 1.8, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, LegAR = { 0 }, LegAL = { 0 } },
		} },
		-- Shake: a quick shiver, the abdomen wagging behind the body.
		FidgetShake = { length = 1.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Abdomen = { 0 }, Tail = { 0 } },
			{ t = 0.14, Body = { 0, 0, 0, 0, -0.1, 0 }, Head = { -4 } },
			{ t = 0.25, Body = { 0, 0, 5, 0, -0.1, 0 }, Head = { -4, 0, -8 }, Abdomen = { 0, 12, 0 }, Tail = { 0, 14, 0 } },
			{ t = 0.36, Body = { 0, 0, -5, 0, -0.1, 0 }, Head = { -4, 0, 8 }, Abdomen = { 0, -12, 0 }, Tail = { 0, -14, 0 } },
			{ t = 0.47, Body = { 0, 0, 4, 0, -0.1, 0 }, Head = { -4, 0, -6 }, Abdomen = { 0, 10, 0 }, Tail = { 0, 12, 0 } },
			{ t = 0.58, Body = { 0, 0, -3, 0, -0.1, 0 }, Head = { -4, 0, 5 }, Abdomen = { 0, -8, 0 }, Tail = { 0, -10, 0 } },
			{ t = 0.72, Body = { 0, 0, 0, 0, 0.04, 0 }, Head = { 2 }, Abdomen = { 0 }, Tail = { 0 } },
			{ t = 1.0, Body = { 0 }, Head = { 0 }, Abdomen = { 0 }, Tail = { 0 } },
		} },
	},
}
