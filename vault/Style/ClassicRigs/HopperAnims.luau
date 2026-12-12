-- Hopper archetype (2026-11-27): fixed bone names and hierarchy + animations shared by every hopper.
-- Required chain: Body -> Neck -> Head, Body -> LegFR / LegFL, Body -> LegBR / LegBL -> ShinB* -> FootB*.
-- Optional leaf bones: EarR / EarL, Tail. Rest pose: sitting (see Hopper.luau). Pose = {rx, ry, rz, px, py, pz}.
-- `Walk` is the moving loop (one hop per loop), named Walk so game code treats every archetype the same.
return {
	-- Published copies (uploaded 2026-11-27 from the keys below). Re-upload after changing keys.
	-- 2026-12-06: all but Idle and IdleCalm are smooth bakes (R.smoothSequence of the same keys, see ClassicRig.luau).
	-- Asset ids are per creator: publish these animations under your own account or group (the roblox-classic-rig /
	-- roblox-plate-creatures skills explain how) and paste the ids here. "" = not published yet.
	assets = { Walk = "", Idle = "",
		-- actions
		AttackButt = "", Summoned = "", Downed = "",
		-- calm idle and fidgets
		IdleCalm = "", FidgetLook = "", FidgetEars = "", FidgetShake = "" },
	hierarchy = {
		Body = "RootPart", Neck = "Body", Head = "Neck", Tail = "Body",
		LegFR = "Body", LegFL = "Body", LegBR = "Body", LegBL = "Body",
		ShinBR = "LegBR", ShinBL = "LegBL", FootBR = "ShinBR", FootBL = "ShinBL",
		EarR = "Head", EarL = "Head",
		Jaw = "Head", -- optional leaf; not keyed yet
	},
	-- Action animations (2026-12-03, published 2026-12-03, ids in `assets`). One-shots, priority Action.
	-- `hit` = the time of the hit frame. Tuned on a rabbit-like body (7 studs long, body pivot 1.6 up). Sequences: Hopper<Name>.
	actions = { AttackButt = { hit = 0.25 }, Summoned = {}, Downed = { hold = true } },
	anims = {
		-- Headbutt: squat, a short leap at the target with the head tucked down and the ears trailing, the
		-- forehead lands on the hit frame, bounce back, land, settle. Leg poses are the Walk's push-off and landing.
		AttackButt = { length = 0.6, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 }, FootBR = { 0 }, FootBL = { 0 } },
			{ t = 0.12, Body = { -8, 0, 0, 0, -0.15, 0.4 }, Head = { 8 }, EarR = { -10 }, EarL = { -10 }, LegFR = { 12 }, LegFL = { 12 },
				LegBR = { 10 }, LegBL = { 10 }, ShinBR = { -10 }, ShinBL = { -10 } },
			{ t = 0.22, Body = { 10, 0, 0, 0, 0.9, -0.9 }, Neck = { -20 }, Head = { -25 }, Tail = { 10 }, EarR = { 30 }, EarL = { 30 },
				LegFR = { -15 }, LegFL = { -15 }, LegBR = { -38 }, LegBL = { -38 }, ShinBR = { 48 }, ShinBL = { 48 }, FootBR = { -28 }, FootBL = { -28 } },
			{ t = 0.25, Body = { 4, 0, 0, 0, 1.0, -1.2 }, Neck = { -28 }, Head = { -30 }, EarR = { 34 }, EarL = { 34 } },
			{ t = 0.34, Body = { -10, 0, 0, 0, 0.5, -0.7 }, Neck = { 0 }, Head = { 10 }, Tail = { -8 }, EarR = { -10 }, EarL = { -10 },
				LegFR = { 30 }, LegFL = { 30 }, LegBR = { 10 }, LegBL = { 10 }, ShinBR = { -15 }, ShinBL = { -15 }, FootBR = { 15 }, FootBL = { 15 } },
			{ t = 0.46, Body = { -4, 0, 0, 0, -0.1, -0.2 }, Head = { 4 }, EarR = { -14 }, EarL = { -14 },
				LegFR = { 8 }, LegFL = { 8 }, LegBR = { 10 }, LegBL = { 10 }, ShinBR = { -10 }, ShinBL = { -10 }, FootBR = { 0 }, FootBL = { 0 } },
			{ t = 0.6, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 }, FootBR = { 0 }, FootBL = { 0 } },
		} },
		-- Summoned: huddled with the head down and the ears flat, trembles, pops straight up into the air with
		-- the legs stretched, lands with a squash, looks round, settles.
		-- Retimed 1.2 s -> 2.0 s on 2026-12-03 (owner: too short in the reveal): longer crouch and display.
		Summoned = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { -10, 0, 0, 0, -0.2, 0 }, Neck = { -20 }, Head = { -25 }, Tail = { 0 }, EarR = { 40 }, EarL = { 40 },
				LegFR = { 15 }, LegFL = { 15 }, LegBR = { 0 }, LegBL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 }, FootBR = { 0 }, FootBL = { 0 } },
			{ t = 0.6, Body = { -10, 0, 3, 0, -0.2, 0 }, Head = { -25, 6, 0 } },
			{ t = 0.77, Body = { -12, 0, 0, 0, -0.3, 0 }, Head = { -18 }, LegBR = { 10 }, LegBL = { 10 }, ShinBR = { -10 }, ShinBL = { -10 } },
			{ t = 1, Body = { 8, 0, 0, 0, 1.7, 0 }, Neck = { 10 }, Head = { 12 }, Tail = { 14 }, EarR = { 34 }, EarL = { 34 },
				LegFR = { -15 }, LegFL = { -15 }, LegBR = { -38 }, LegBL = { -38 }, ShinBR = { 48 }, ShinBL = { 48 }, FootBR = { -28 }, FootBL = { -28 } },
			{ t = 1.33, Body = { -5, 0, 0, 0, -0.15, 0 }, Neck = { 0 }, Head = { 6 }, Tail = { -6 }, EarR = { -18 }, EarL = { -18 },
				LegFR = { 8 }, LegFL = { 8 }, LegBR = { 10 }, LegBL = { 10 }, ShinBR = { -10 }, ShinBL = { -10 }, FootBR = { 0 }, FootBL = { 0 } },
			{ t = 1.67, Body = { 0, 0, 0, 0, 0.05, 0 }, Head = { 4, 10, 0 }, EarR = { 6, 0, 8 }, EarL = { 6 } },
			{ t = 2, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 }, FootBR = { 0 }, FootBL = { 0 } },
		} },
		-- Downed: knocked back, tips over onto its side with the ears and legs limp, stays there.
		Downed = { length = 0.8, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 }, FootBR = { 0 }, FootBL = { 0 } },
			{ t = 0.1, Body = { 12, 0, 0, 0, 0.3, 0.3 }, Head = { 20 }, EarR = { 30 }, EarL = { 30 }, LegFR = { -20 }, LegFL = { -20 } },
			{ t = 0.4, Body = { 0, 0, 50, 0, 0.35, 0.2 }, Neck = { -5 }, Head = { -10, 0, 15 }, EarR = { 40 }, EarL = { 40 }, LegFR = { 30 }, LegFL = { 30 } },
			{ t = 0.65, Body = { 0, 0, 90, 0, 0.3, 0.2 }, Neck = { -10 }, Head = { -14, 0, 4 }, Tail = { 0 }, EarR = { 58 }, EarL = { 46 },
				LegFR = { 28 }, LegFL = { 14 }, LegBR = { -20 }, LegBL = { -32 }, ShinBR = { 30 }, ShinBL = { 38 }, FootBR = { -15 }, FootBL = { -22 } },
			{ t = 0.8, Body = { 0, 0, 86, 0, 0.25, 0.2 }, Neck = { -10 }, Head = { -14, 0, 4 }, Tail = { 0 }, EarR = { 58 }, EarL = { 46 },
				LegFR = { 28 }, LegFL = { 14 }, LegBR = { -20 }, LegBL = { -32 }, ShinBR = { 30 }, ShinBL = { 38 }, FootBR = { -15 }, FootBL = { -22 } },
		} },
		-- One hop per loop: squat -> push off (hind legs open, feet still down) -> flight (feet off the ground, body
		-- stretched level, hind legs trailing, front legs reaching) -> come down nose first -> land and squash -> settle.
		-- Body height keys are in spec units and scale with the model.
		-- stride = how far one loop carries the model (spec units; x model scale = studs). The Body z keys slide the
		-- animal back against a root moving at stride / length, so the feet stay planted while they are down and the
		-- whole distance is covered in the air. Play it only while the model moves at about that speed.
		Walk = { length = 0.7, stride = 4.0, loop = true, priority = "Movement", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 }, FootBR = { 0 }, FootBL = { 0 } },
			{ t = 0.1, Body = { -6, 0, 0, 0, -0.12, 0.57 }, Head = { 5 }, EarR = { -6 }, EarL = { -6 }, LegFR = { 12 }, LegFL = { 12 },
				LegBR = { 10 }, LegBL = { 10 }, ShinBR = { -10 }, ShinBL = { -10 } },
			{ t = 0.2, Body = { 12, 0, 0, 0, 0.9, 1.14 }, Head = { -8 }, Tail = { 10 }, EarR = { 18 }, EarL = { 18 },
				LegFR = { -15 }, LegFL = { -15 }, LegBR = { -38 }, LegBL = { -38 }, ShinBR = { 48 }, ShinBL = { 48 }, FootBR = { -28 }, FootBL = { -28 } },
			{ t = 0.33, Body = { -6, 0, 0, 0, 2.0, 0.51 }, Head = { 4 }, Tail = { 16 }, EarR = { 28 }, EarL = { 28 },
				LegFR = { 30 }, LegFL = { 30 }, LegBR = { -55 }, LegBL = { -55 }, ShinBR = { 40 }, ShinBL = { 40 }, FootBR = { -35 }, FootBL = { -35 } },
			{ t = 0.46, Body = { -16, 0, 0, 0, 1.1, -0.11 }, Head = { 10 }, Tail = { -8 }, EarR = { 10 }, EarL = { 10 },
				LegFR = { 42 }, LegFL = { 42 }, LegBR = { 10 }, LegBL = { 10 }, ShinBR = { -15 }, ShinBL = { -15 }, FootBR = { 15 }, FootBL = { 15 } },
			{ t = 0.58, Body = { -6, 0, 0, 0, -0.1, -0.69 }, Head = { 6 }, Tail = { -4 }, EarR = { -14 }, EarL = { -14 },
				LegFR = { 8 }, LegFL = { 8 }, LegBR = { 10 }, LegBL = { 10 }, ShinBR = { -10 }, ShinBL = { -10 }, FootBR = { 0 }, FootBL = { 0 } },
			{ t = 0.7, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 }, ShinBR = { 0 }, ShinBL = { 0 }, FootBR = { 0 }, FootBL = { 0 } },
		} },
		Idle = { length = 2.4, loop = true, priority = "Idle", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 } },
			{ t = 0.6, Body = { 1, 0, 0, 0, 0.05, 0 }, Head = { 2, 8, 0 }, Tail = { 0, 8, 0 }, EarR = { 0, 0, 8 }, EarL = { 0 } },
			{ t = 1.2, Body = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 } },
			{ t = 1.8, Body = { 1, 0, 0, 0, 0.05, 0 }, Head = { 2, -8, 0 }, Tail = { 0, -8, 0 }, EarR = { 0 }, EarL = { 0, 0, -8 } },
			{ t = 2.4, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 } },
		} },
		-- Calm idle (2026-12-03, owner: the head turning left-right all the time on a whole army is annoying;
		-- published 2026-12-03, ids in `assets`): slow breaths, the ears drifting; the head never turns here. Looking around is a
		-- fidget, played now and then by game code (ClassicRigAnimator `fidgets`). Sequence: HopperIdleCalm.
		IdleCalm = { length = 4.0, loop = true, priority = "Idle", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 } },
			{ t = 1.0, Body = { 1, 0, 0, 0, 0.05, 0 }, Head = { -1.5 }, Tail = { 3 }, EarR = { 3, 0, 3 }, EarL = { 0 } },
			{ t = 2.0, Body = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 } },
			{ t = 3.0, Body = { 1, 0, 0, 0, 0.05, 0 }, Head = { -1.5 }, Tail = { 3 }, EarR = { 0 }, EarL = { 3, 0, -3 } },
			{ t = 4.0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, EarR = { 0 }, EarL = { 0 },
				LegFR = { 0 }, LegFL = { 0 }, LegBR = { 0 }, LegBL = { 0 } },
		} },
		-- Fidgets (2026-12-03, published 2026-12-03, ids in `assets`): short one-shots over the calm idle. Sequences: Hopper<Name>.
		-- Look: the head turns to one side with the ears pricked, comes back.
		FidgetLook = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Neck = { 0 }, Head = { 0 }, EarR = { 0 }, EarL = { 0 }, Tail = { 0 } },
			{ t = 0.3, Neck = { 2, 10, 0 }, Head = { 3, 18, 0 }, EarR = { 8 }, EarL = { 8 } },
			{ t = 0.9, Neck = { 2, 11, 0 }, Head = { 3, 20, 8 }, EarR = { 10, 0, 6 }, EarL = { 10, 0, -6 }, Tail = { 0, 8, 0 } },
			{ t = 1.45, Neck = { 2, 10, 0 }, Head = { 3, 18, 0 }, EarR = { 8 }, EarL = { 8 } },
			{ t = 2.0, Neck = { 0 }, Head = { 0 }, EarR = { 0 }, EarL = { 0 }, Tail = { 0 } },
		} },
		-- Ears: the nose lifts and sniffs while the ears flick one after the other.
		FidgetEars = { length = 1.4, loop = false, priority = "Action", keys = {
			{ t = 0, Head = { 0 }, Jaw = { 0 }, EarR = { 0 }, EarL = { 0 }, Tail = { 0 } },
			{ t = 0.2, Head = { 8 }, EarR = { 0, 0, 22 }, EarL = { 0 }, Tail = { 0, 10, 0 } },
			{ t = 0.4, Head = { 5 }, Jaw = { -8 }, EarR = { 0 }, EarL = { 0, 0, -22 }, Tail = { 0, -10, 0 } },
			{ t = 0.6, Head = { 9 }, Jaw = { 0 }, EarR = { 0, 0, 18 }, EarL = { 0 }, Tail = { 0, 10, 0 } },
			{ t = 0.8, Head = { 6 }, Jaw = { -8 }, EarR = { 0 }, EarL = { 0, 0, -18 }, Tail = { 0, -10, 0 } },
			{ t = 1.0, Head = { 8 }, Jaw = { 0 }, EarR = { -6 }, EarL = { -6 }, Tail = { 0 } },
			{ t = 1.4, Head = { 0 }, Jaw = { 0 }, EarR = { 0 }, EarL = { 0 }, Tail = { 0 } },
		} },
		-- Shake: a quick shiver through the body, ears flapping behind it.
		FidgetShake = { length = 1.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, EarR = { 0 }, EarL = { 0 }, Tail = { 0 } },
			{ t = 0.14, Body = { -2 }, Head = { -4 } },
			{ t = 0.25, Body = { -2, 0, 6 }, Head = { -4, 0, -12 }, EarR = { 0, 0, 20 }, EarL = { 0, 0, 20 }, Tail = { 0, 14, 0 } },
			{ t = 0.36, Body = { -2, 0, -6 }, Head = { -4, 0, 12 }, EarR = { 0, 0, -20 }, EarL = { 0, 0, -20 }, Tail = { 0, -14, 0 } },
			{ t = 0.47, Body = { -2, 0, 5 }, Head = { -4, 0, -10 }, EarR = { 0, 0, 16 }, EarL = { 0, 0, 16 }, Tail = { 0, 12, 0 } },
			{ t = 0.58, Body = { -2, 0, -4 }, Head = { -4, 0, 8 }, EarR = { 0, 0, -12 }, EarL = { 0, 0, -12 }, Tail = { 0, -10, 0 } },
			{ t = 0.72, Body = { 1 }, Head = { 3 }, EarR = { 4 }, EarL = { 4 }, Tail = { 0 } },
			{ t = 1.0, Body = { 0 }, Head = { 0 }, EarR = { 0 }, EarL = { 0 }, Tail = { 0 } },
		} },
	},
}
