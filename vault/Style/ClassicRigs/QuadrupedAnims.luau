-- Quadruped archetype (spike, 2026-11-26): fixed bone names and hierarchy + animations shared by every quadruped.
-- Required chain: Body -> Neck -> Head, Body -> LegFR / LegFL / LegBR / LegBL. Optional leaf bones: Shin* (knee),
-- Tail. Rest pose: standing, legs straight down. Pose = {rx, ry, rz, px, py, pz}.
return {
	-- Published copies (uploaded 2026-11-26 from the keys below). Re-upload after changing keys.
	-- 2026-12-06: all but Idle and IdleCalm are smooth bakes (R.smoothSequence of the same keys, see ClassicRig.luau).
	-- Asset ids are per creator: publish these animations under your own account or group (the roblox-classic-rig /
	-- roblox-plate-creatures skills explain how) and paste the ids here. "" = not published yet.
	assets = { Walk = "", Idle = "",
		-- actions
		AttackBite = "", AttackRam = "", AttackSlam = "", Summoned = "", Downed = "",
		-- calm idle and fidgets
		IdleCalm = "", FidgetLook = "", FidgetShake = "", FidgetSniff = "" },
	hierarchy = {
		Body = "RootPart", Neck = "Body", Head = "Neck", Tail = "Body",
		LegFR = "Body", LegFL = "Body", LegBR = "Body", LegBL = "Body",
		ShinFR = "LegFR", ShinFL = "LegFL", ShinBR = "LegBR", ShinBL = "LegBL",
		Jaw = "Head", -- optional leaf; only the action animations key it
	},
	-- Action animations (2026-12-03, published 2026-12-03, ids in `assets`). One-shots, priority Action.
	-- `hit` = the time of the hit frame (game code lines its damage feedback up with it). Positions are in studs
	-- of an 8-stud creature whose hips are about 2.6 above the ground. Sequences: Quadruped<Name>.
	actions = {
		AttackBite = { hit = 0.25 }, AttackRam = { hit = 0.25 }, AttackSlam = { hit = 0.4 },
		Summoned = {}, Downed = { hold = true },
	},
	-- Archetype attribute -> animations. "QuadrupedS" = splayed legs (leg.shape.splay: crocodile, lizard, turtle).
	-- Sequences in the place: QuadrupedWalk, QuadrupedIdle, QuadrupedSWalk (QuadrupedS shares the Idle).
	sets = { Quadruped = { Walk = "Walk", Idle = "Idle" }, QuadrupedS = { Walk = "WalkS", Idle = "Idle" } },
	anims = {
		-- Bite: sink back with the jaw opening, lunge, jaw snaps shut on the hit frame, a short tug, recover.
		-- The feet stay planted: when the body moves by d the legs lean the other way (asin(d / leg length)).
		AttackBite = { length = 0.6, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinFR = { 0 }, ShinFL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 } },
			{ t = 0.13, Body = { 5, 0, 0, 0, -0.25, 0.45 }, Neck = { 14 }, Head = { -6 }, Jaw = { -30 }, Tail = { 22 },
				LegFR = { 12 }, LegFL = { 12 }, LegBR = { 10 }, LegBL = { 10 }, ShinFR = { -8 }, ShinFL = { -8 }, ShinBR = { -14 }, ShinBL = { -14 } },
			{ t = 0.22, Body = { -5, 0, 0, 0, -0.1, -0.95 }, Neck = { -12 }, Head = { 8 }, Jaw = { -42 }, Tail = { -10 },
				LegFR = { -20 }, LegFL = { -20 }, LegBR = { -22 }, LegBL = { -22 }, ShinFR = { 0 }, ShinFL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 } },
			{ t = 0.25, Body = { -6, 0, 0, 0, -0.12, -1.05 }, Neck = { -14 }, Head = { 4 }, Jaw = { 4 },
				LegFR = { -23 }, LegFL = { -23 }, LegBR = { -24 }, LegBL = { -24 } },
			{ t = 0.33, Body = { -3, 0, 0, 0, -0.08, -0.8 }, Neck = { -8 }, Head = { -9 }, Jaw = { 0 }, Tail = { 8 },
				LegFR = { -18 }, LegFL = { -18 }, LegBR = { -18 }, LegBL = { -18 } },
			{ t = 0.6, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinFR = { 0 }, ShinFL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 } },
		} },
		-- Ram: head goes down while the body sinks back, charge, the head flicks up through the hit, recover.
		AttackRam = { length = 0.6, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinFR = { 0 }, ShinFL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 } },
			{ t = 0.14, Body = { -4, 0, 0, 0, -0.2, 0.5 }, Neck = { -28 }, Head = { -22 }, Tail = { 25 },
				LegFR = { 11 }, LegFL = { 11 }, LegBR = { 11 }, LegBL = { 11 }, ShinBR = { -12 }, ShinBL = { -12 } },
			{ t = 0.23, Body = { -3, 0, 0, 0, -0.1, -1.0 }, Neck = { -32 }, Head = { -18 },
				LegFR = { -22 }, LegFL = { -22 }, LegBR = { -22 }, LegBL = { -22 }, ShinBR = { 0 }, ShinBL = { 0 } },
			{ t = 0.27, Body = { 4, 0, 0, 0, 0, -1.15 }, Neck = { 6 }, Head = { 18 }, Tail = { -15 },
				LegFR = { -25 }, LegFL = { -25 }, LegBR = { -25 }, LegBL = { -25 } },
			{ t = 0.36, Body = { 2, 0, 0, 0, 0, -0.8 }, Neck = { -4 }, Head = { 4 },
				LegFR = { -18 }, LegFL = { -18 }, LegBR = { -18 }, LegBL = { -18 } },
			{ t = 0.6, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinFR = { 0 }, ShinFL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 } },
		} },
		-- Slam (big quadrupeds; tuned on a large bull-like body): crouch, rear up on the hind legs, both front feet come
		-- down on the hit frame, rebound, recover. The hind legs counter the body's pitch so they stay upright.
		AttackSlam = { length = 0.8, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinFR = { 0 }, ShinFL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 } },
			{ t = 0.12, Body = { -3, 0, 0, 0, -0.3, 0.2 }, Neck = { -10 }, Head = { -8 },
				LegFR = { 8 }, LegFL = { 8 }, LegBR = { 8 }, LegBL = { 8 }, ShinFR = { -16 }, ShinFL = { -16 }, ShinBR = { -16 }, ShinBL = { -16 } },
			{ t = 0.3, Body = { 30, 0, 0, 0, 1.4, 0.4 }, Neck = { -14 }, Head = { -12 }, Jaw = { -25 }, Tail = { 25 },
				LegFR = { 35 }, LegFL = { 26 }, LegBR = { -30 }, LegBL = { -30 }, ShinFR = { -70 }, ShinFL = { -60 }, ShinBR = { 0 }, ShinBL = { 0 } },
			{ t = 0.4, Body = { -5, 0, 0, 0, -0.25, -0.3 }, Neck = { -18 }, Head = { -12 }, Jaw = { 0 }, Tail = { 15 },
				LegFR = { -5 }, LegFL = { -5 }, LegBR = { 5 }, LegBL = { 5 }, ShinFR = { 0 }, ShinFL = { 0 } },
			{ t = 0.5, Body = { -2, 0, 0, 0, -0.1, -0.2 }, Neck = { -6 }, Head = { 0 } },
			{ t = 0.8, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinFR = { 0 }, ShinFL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 } },
		} },
		-- Summoned (plays when the minion appears after the reveal): starts crouched and bowed, trembles, rises
		-- with the head thrown back and the jaw open (a howl), shakes it off, settles into the rest pose.
		-- Retimed 1.2 s -> 2.0 s on 2026-12-03 (owner: too short in the reveal): longer crouch and display.
		Summoned = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { -6, 0, 0, 0, -0.5, 0 }, Neck = { -24 }, Head = { -22 }, Jaw = { 0 }, Tail = { 28 },
				LegFR = { 38 }, LegFL = { 38 }, LegBR = { 38 }, LegBL = { 38 }, ShinFR = { -76 }, ShinFL = { -76 }, ShinBR = { -76 }, ShinBL = { -76 } },
			{ t = 0.6, Body = { -6, 0, 2, 0, -0.45, 0 }, Head = { -22, 6, 0 } },
			{ t = 0.95, Body = { 8, 0, 0, 0, 0.05, 0 }, Neck = { 26 }, Head = { 22 }, Jaw = { -34 }, Tail = { -35 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinFR = { 0 }, ShinFL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 } },
			{ t = 1.37, Body = { 6 }, Neck = { 22 }, Head = { 20, -8, 0 }, Jaw = { -30 }, Tail = { -28 } },
			{ t = 1.62, Body = { 2 }, Neck = { 8 }, Head = { 6, 6, 0 }, Jaw = { 0 }, Tail = { -10 } },
			{ t = 2, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinFR = { 0 }, ShinFL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 } },
		} },
		-- Downed: recoil from the blow, the legs buckle, the body rolls onto its side and stays there (game code
		-- holds the last frame). The Body drop is for a body whose pivot is about 2.9 up and 2.6 wide.
		Downed = { length = 0.8, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinFR = { 0 }, ShinFL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 } },
			{ t = 0.1, Body = { 10, 0, 0, 0, 0.1, 0.3 }, Neck = { 25 }, Head = { 20 }, Jaw = { -30 }, Tail = { 30 },
				LegFR = { 15 }, LegFL = { 15 } },
			{ t = 0.4, Body = { 0, 0, 45, 0, -0.7, 0.2 }, Neck = { -10 }, Head = { -10, 0, 20 }, Jaw = { -15 },
				LegFR = { 40 }, LegFL = { 40 }, LegBR = { 40 }, LegBL = { 40 }, ShinFR = { -80 }, ShinFL = { -80 }, ShinBR = { -80 }, ShinBL = { -80 } },
			{ t = 0.65, Body = { 0, 0, 86, 0, -1.6, 0.2 }, Neck = { -20 }, Head = { -12, 0, 6 }, Jaw = { -22 }, Tail = { -30 },
				LegFR = { 25 }, LegFL = { 12 }, LegBR = { -15 }, LegBL = { -28 }, ShinFR = { -40 }, ShinFL = { -30 }, ShinBR = { -35 }, ShinBL = { -25 } },
			{ t = 0.8, Body = { 0, 0, 82, 0, -1.5, 0.2 }, Neck = { -20 }, Head = { -12, 0, 6 }, Jaw = { -22 }, Tail = { -30 },
				LegFR = { 25 }, LegFL = { 12 }, LegBR = { -15 }, LegBL = { -28 }, ShinFR = { -40 }, ShinFL = { -30 }, ShinBR = { -35 }, ShinBL = { -25 } },
		} },
		-- Sprawling walk (2026-11-27, not published): the thigh turns about the vertical axis instead of swinging
		-- under the body, the swinging pair lifts a little, body and tail snake side to side. Diagonal pairs.
		WalkS = { length = 1.0, loop = true, priority = "Movement", keys = {
			{ t = 0, Body = { 0, 4, 0 }, Neck = { 0, -2, 0 }, Head = { 0, -3, 0 }, Tail = { 0, -14, 0 },
				LegFR = { 0, 30, 0 }, LegBL = { 0, -38, 0 }, LegFL = { 0, 30, 0 }, LegBR = { 0, -38, 0 } },
			{ t = 0.25, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 },
				LegFR = { 0 }, LegBL = { 0 }, LegFL = { 0, 0, -16 }, LegBR = { 0, 0, 16 } },
			{ t = 0.5, Body = { 0, -4, 0 }, Neck = { 0, 2, 0 }, Head = { 0, 3, 0 }, Tail = { 0, 14, 0 },
				LegFR = { 0, -30, 0 }, LegBL = { 0, 38, 0 }, LegFL = { 0, -30, 0 }, LegBR = { 0, 38, 0 } },
			{ t = 0.75, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 },
				LegFR = { 0, 0, 16 }, LegBL = { 0, 0, -16 }, LegFL = { 0 }, LegBR = { 0 } },
			{ t = 1.0, Body = { 0, 4, 0 }, Neck = { 0, -2, 0 }, Head = { 0, -3, 0 }, Tail = { 0, -14, 0 },
				LegFR = { 0, 30, 0 }, LegBL = { 0, -38, 0 }, LegFL = { 0, 30, 0 }, LegBR = { 0, -38, 0 } },
		} },
		-- Diagonal pairs (FR + BL, FL + BR). A leg's knee folds back while that leg swings forward.
		Walk = { length = 0.8, loop = true, priority = "Movement", keys = {
			{ t = 0, Body = { 0, 0, 1.5 }, Neck = { 2 }, Head = { -2 }, Tail = { 0, 0, 12 },
				LegFR = { 28 }, LegBL = { 28 }, LegFL = { -28 }, LegBR = { -28 },
				ShinFR = { 0 }, ShinBL = { 0 }, ShinFL = { 0 }, ShinBR = { 0 } },
			{ t = 0.2, Body = { 0, 0, 0, 0, 0.12, 0 }, Neck = { -2 }, Head = { 2 }, ShinFL = { -40 }, ShinBR = { -40 } },
			{ t = 0.4, Body = { 0, 0, -1.5 }, Neck = { 2 }, Head = { -2 }, Tail = { 0, 0, -12 },
				LegFR = { -28 }, LegBL = { -28 }, LegFL = { 28 }, LegBR = { 28 },
				ShinFR = { 0 }, ShinBL = { 0 }, ShinFL = { 0 }, ShinBR = { 0 } },
			{ t = 0.6, Body = { 0, 0, 0, 0, 0.12, 0 }, Neck = { -2 }, Head = { 2 }, ShinFR = { -40 }, ShinBL = { -40 } },
			{ t = 0.8, Body = { 0, 0, 1.5 }, Neck = { 2 }, Head = { -2 }, Tail = { 0, 0, 12 },
				LegFR = { 28 }, LegBL = { 28 }, LegFL = { -28 }, LegBR = { -28 },
				ShinFR = { 0 }, ShinBL = { 0 }, ShinFL = { 0 }, ShinBR = { 0 } },
		} },
		Idle = { length = 2.4, loop = true, priority = "Idle", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 } },
			{ t = 0.6, Body = { 0, 0, 0, 0, 0.05, 0 }, Neck = { 2, 4, 0 }, Head = { 3, 8, 0 }, Tail = { 0, 0, 14 } },
			{ t = 1.2, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 } },
			{ t = 1.8, Body = { 0, 0, 0, 0, 0.05, 0 }, Neck = { 2, -4, 0 }, Head = { 3, -8, 0 }, Tail = { 0, 0, -14 } },
			{ t = 2.4, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 } },
		} },
		-- Calm idle (2026-12-03, owner: the head turning left-right all the time on a whole army is annoying;
		-- published 2026-12-03, ids in `assets`): two slow breaths, a small nod, the tail drifting. The head never turns here: looking
		-- around is a fidget, played now and then by game code (ClassicRigAnimator `fidgets`). Sequence:
		-- QuadrupedIdleCalm.
		IdleCalm = { length = 4.0, loop = true, priority = "Idle", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0, 0, -6 }, LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 } },
			{ t = 1.0, Body = { 0.8, 0, 0, 0, 0.06, 0 }, Neck = { 1.5 }, Head = { -1.5 }, Tail = { 3, 0, 0 } },
			{ t = 2.0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0, 0, 6 } },
			{ t = 3.0, Body = { 0.8, 0, 0, 0, 0.06, 0 }, Neck = { 1.5 }, Head = { -1.5 }, Tail = { 3, 0, 0 } },
			{ t = 4.0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0, 0, -6 }, LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 } },
		} },
		-- Fidgets (2026-12-03, published 2026-12-03, ids in `assets`): short one-shots over the calm idle, each creature on its own
		-- random timer. Sequences: Quadruped<Name>.
		-- Look: the head turns to one side, tilts as if listening, comes back.
		FidgetLook = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 } },
			{ t = 0.35, Neck = { 2, 12, 0 }, Head = { 2, 20, 0 }, Tail = { -6 } },
			{ t = 0.9, Neck = { 2, 13, 0 }, Head = { 2, 22, 9 } },
			{ t = 1.45, Neck = { 2, 12, 0 }, Head = { 2, 20, 0 }, Tail = { -6 } },
			{ t = 2.0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 } },
		} },
		-- Shake: a quick whole-body shake, the way a dog shakes off water; the head lags behind the body.
		FidgetShake = { length = 1.1, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 } },
			{ t = 0.15, Body = { -2, 0, 0, 0, -0.1, 0 }, Neck = { -6 }, Head = { -4 } },
			{ t = 0.27, Body = { -2, 0, 7, 0, -0.1, 0 }, Neck = { -6, 0, 6 }, Head = { -4, 0, -14 }, Tail = { 0, 0, 25 } },
			{ t = 0.39, Body = { -2, 0, -7, 0, -0.1, 0 }, Neck = { -6, 0, -6 }, Head = { -4, 0, 14 }, Tail = { 0, 0, -25 } },
			{ t = 0.51, Body = { -2, 0, 6, 0, -0.1, 0 }, Neck = { -6, 0, 5 }, Head = { -4, 0, -12 }, Tail = { 0, 0, 22 } },
			{ t = 0.63, Body = { -2, 0, -5, 0, -0.1, 0 }, Neck = { -6, 0, -4 }, Head = { -4, 0, 10 }, Tail = { 0, 0, -18 } },
			{ t = 0.78, Body = { 1, 0, 0, 0, 0.04, 0 }, Neck = { 3 }, Head = { 3 }, Tail = { -8 } },
			{ t = 1.1, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 } },
		} },
		-- Sniff: the head goes down to the ground, sniffs twice, comes back up.
		FidgetSniff = { length = 2.2, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, ShinFR = { 0 }, ShinFL = { 0 } },
			{ t = 0.45, Body = { -5, 0, 0, 0, -0.12, 0 }, Neck = { -34 }, Head = { -16 }, Tail = { -14 },
				LegFR = { 5 }, LegFL = { 5 }, ShinFR = { -10 }, ShinFL = { -10 } },
			{ t = 0.7, Neck = { -30 }, Head = { -10, 5, 0 }, Jaw = { -6 } },
			{ t = 0.95, Neck = { -35 }, Head = { -17, -4, 0 }, Jaw = { 0 } },
			{ t = 1.2, Neck = { -30 }, Head = { -10, -6, 0 }, Jaw = { -6 } },
			{ t = 1.5, Body = { -5, 0, 0, 0, -0.12, 0 }, Neck = { -34 }, Head = { -16 }, Jaw = { 0 }, Tail = { -14 },
				LegFR = { 5 }, LegFL = { 5 }, ShinFR = { -10 }, ShinFL = { -10 } },
			{ t = 2.2, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, ShinFR = { 0 }, ShinFL = { 0 } },
		} },
	},
}
