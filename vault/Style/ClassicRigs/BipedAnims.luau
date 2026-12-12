-- Biped archetype (spike, 2026-11-26): fixed bone names and hierarchy + animations shared by every biped.
-- Required chain: Body -> Neck -> Head, Body -> LegR / LegL. Optional leaf bones: ShinR / ShinL, ArmR / ArmL, Jaw,
-- Tail, Tail2. Rest pose: standing, legs straight down. Pose = {rx, ry, rz, px, py, pz}.
return {
	-- Published copies (uploaded 2026-11-27). Re-upload after changing keys.
	-- The Walk keys changed after that upload (foot-dip fix, 2026-11-27): the published Walk was the OLD walk. After
	-- re-publishing, set ClassicRigAnimator Sets.Biped.swing to 18 (stride 26 forward + 10 back).
	-- 2026-12-06: all but Idle and IdleCalm are smooth bakes (R.smoothSequence, see ClassicRig.luau) of the
	-- PUBLISHED sequences, so Walk is still the old walk, only smooth.
	-- Asset ids are per creator: publish these animations under your own account or group (the roblox-classic-rig /
	-- roblox-plate-creatures skills explain how) and paste the ids here. "" = not published yet.
	assets = { Walk = "", Idle = "",
		-- actions
		AttackPeck = "", AttackSwing = "", Summoned = "", Downed = "",
		-- calm idle and fidgets
		IdleCalm = "", FidgetLook = "", FidgetShake = "", FidgetStretch = "" },
	hierarchy = {
		Body = "RootPart", Neck = "Body", Head = "Neck", Jaw = "Head",
		LegR = "Body", LegL = "Body", ShinR = "LegR", ShinL = "LegL",
		ArmR = "Body", ArmL = "Body", Tail = "Body", Tail2 = "Tail",
		WingR = "Body", WingL = "Body", -- optional leaves (birds): Walk / Idle leave them folded; wing out = +rz right, -rz left
	},
	-- Action animations (2026-12-03, published 2026-12-03, ids in `assets`). One-shots, priority Action.
	-- `hit` = the time of the hit frame. Tuned on a small bird (6 studs tall, hips 2.3 up). Sequences: Biped<Name>.
	-- AttackPeck is a bird's attack; AttackSwing (2026-12-05) is for bipeds with arms (sword, fist, claws).
	actions = { AttackPeck = { hit = 0.2 }, AttackSwing = { hit = 0.3 }, Summoned = {}, Downed = { hold = true } },
	-- Archetype attribute -> animations. "BipedH" = def.gait = "hop" (kangaroo: long feet, both legs together).
	-- Sequences in the place: BipedWalk, BipedIdle, BipedHWalk (BipedH shares the Idle).
	sets = { Biped = { Walk = "Walk", Idle = "Idle" }, BipedH = { Walk = "WalkH", Idle = "Idle" } },
	anims = {
		-- Peck: rears back with the wings flaring, the whole body tips forward and the head darts down, the beak
		-- shuts on the hit frame, back up. The legs counter the body's pitch so they stay upright.
		AttackPeck = { length = 0.5, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, WingR = { 0 }, WingL = { 0 },
				LegR = { 0 }, LegL = { 0 }, ShinR = { 0 }, ShinL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
			{ t = 0.1, Body = { 10, 0, 0, 0, 0.05, 0.2 }, Neck = { 18 }, Head = { 12 }, Jaw = { -20 }, Tail = { -15 },
				WingR = { 0, 0, 45 }, WingL = { 0, 0, -45 }, LegR = { -6 }, LegL = { -6 }, ArmR = { -20 }, ArmL = { -20 } },
			{ t = 0.18, Body = { -22, 0, 0, 0, -0.1, -0.5 }, Neck = { -35 }, Head = { -25 }, Jaw = { -25 }, Tail = { 15 },
				WingR = { 0, 0, 70 }, WingL = { 0, 0, -70 }, LegR = { 18 }, LegL = { 18 }, ArmR = { 25 }, ArmL = { 25 } },
			{ t = 0.2, Body = { -26, 0, 0, 0, -0.12, -0.6 }, Neck = { -42 }, Head = { -30 }, Jaw = { 0 }, LegR = { 21 }, LegL = { 21 } },
			{ t = 0.28, Body = { -14, 0, 0, 0, -0.06, -0.4 }, Neck = { -20 }, Head = { -10 },
				WingR = { 0, 0, 30 }, WingL = { 0, 0, -30 }, LegR = { 11 }, LegL = { 11 }, ArmR = { 8 }, ArmL = { 8 } },
			{ t = 0.5, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, WingR = { 0 }, WingL = { 0 },
				LegR = { 0 }, LegL = { 0 }, ShinR = { 0 }, ShinL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
		} },
		-- Swing (2026-12-05, armed / fisted / clawed bipeds): leans back and turns with the right arm raised overhead,
		-- chops it down across the front as the body tips forward and turns the other way, the left arm goes back
		-- as a counterweight, recoil, recover. Only ArmR carries the strike, so whatever the arm holds (sword, fist,
		-- claws, a bough) leads. The legs counter the body's pitch so the feet stay planted. Tuned on a 11-stud
		-- sword-and-shield skeleton, a 14-stud hunched werewolf, a 17-stud treant and a 26-stud golem.
		AttackSwing = { length = 0.7, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegR = { 0 }, LegL = { 0 }, ShinR = { 0 }, ShinL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
			{ t = 0.18, Body = { 8, -16, 0, 0, 0.05, 0.15 }, Neck = { -4, 8, 0 }, Head = { -4, 8, 0 }, Jaw = { -12 }, Tail = { -10 },
				LegR = { -8 }, LegL = { -8 }, ArmR = { 150, 0, 10 }, ArmL = { 15 } },
			{ t = 0.24, Body = { -8, 6, 0, 0, -0.04, -0.25 }, Neck = { 5, -3, 0 }, Head = { 3, -3, 0 }, Jaw = { -25 },
				LegR = { 8 }, LegL = { 8 }, ArmR = { 100, 0, 0 }, ArmL = { -15 } },
			{ t = 0.28, Body = { -20, 16, 0, 0, -0.1, -0.5 }, Neck = { 11, -8, 0 }, Head = { 9, -8, 0 }, Jaw = { -25 }, Tail = { 14 },
				LegR = { 20 }, LegL = { 20 }, ArmR = { 50, 0, -10 }, ArmL = { -30 } },
			{ t = 0.33, Body = { -24, 20, 0, 0, -0.12, -0.6 }, Neck = { 13, -10, 0 }, Head = { 11, -10, 0 }, Jaw = { -15 },
				LegR = { 24 }, LegL = { 24 }, ArmR = { -10, 0, -12 }, ArmL = { -34 } },
			{ t = 0.45, Body = { -18, 15, 0, 0, -0.09, -0.45 }, Neck = { 10, -7, 0 }, Head = { 8, -7, 0 }, Jaw = { -5 },
				LegR = { 18 }, LegL = { 18 }, ArmR = { -14, 0, -10 }, ArmL = { -26 } },
			{ t = 0.7, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 },
				LegR = { 0 }, LegL = { 0 }, ShinR = { 0 }, ShinL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
		} },
		-- Summoned: crouched and bowed, trembles, stands tall with the head back and the mouth open, the wings
		-- (or arms) thrown wide and beaten twice, settles.
		-- Retimed 1.2 s -> 2.0 s on 2026-12-03 (owner: too short in the reveal): longer crouch and display.
		Summoned = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { -15, 0, 0, 0, -0.35, 0 }, Neck = { -25 }, Head = { -20 }, Jaw = { 0 }, Tail = { 20 }, WingR = { 0 }, WingL = { 0 },
				LegR = { 45 }, LegL = { 45 }, ShinR = { -60 }, ShinL = { -60 }, ArmR = { 10 }, ArmL = { 10 } },
			{ t = 0.6, Body = { -15, 0, 3, 0, -0.33, 0 }, Head = { -20, 6, 0 } },
			{ t = 0.95, Body = { 10, 0, 0, 0, 0.05, 0 }, Neck = { 20 }, Head = { 15 }, Jaw = { -30 }, Tail = { -20 },
				WingR = { 0, 0, 85 }, WingL = { 0, 0, -85 }, LegR = { -10 }, LegL = { -10 }, ShinR = { 0 }, ShinL = { 0 },
				ArmR = { 0, 0, 70 }, ArmL = { 0, 0, -70 } },
			{ t = 1.2, WingR = { 0, 0, 40 }, WingL = { 0, 0, -40 }, ArmR = { 0, 0, 40 }, ArmL = { 0, 0, -40 } },
			{ t = 1.4, Body = { 8 }, Neck = { 18 }, Head = { 14, -8, 0 }, Jaw = { -30 },
				WingR = { 0, 0, 80 }, WingL = { 0, 0, -80 }, ArmR = { 0, 0, 65 }, ArmL = { 0, 0, -65 } },
			{ t = 1.67, Body = { 3 }, Neck = { 6 }, Head = { 4, 6, 0 }, Jaw = { 0 }, Tail = { -6 },
				WingR = { 0, 0, 20 }, WingL = { 0, 0, -20 }, LegR = { -3 }, LegL = { -3 }, ArmR = { 0, 0, 15 }, ArmL = { 0, 0, -15 } },
			{ t = 2, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, WingR = { 0 }, WingL = { 0 },
				LegR = { 0 }, LegL = { 0 }, ShinR = { 0 }, ShinL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
		} },
		-- Downed: knocked back with the wings up, falls onto its side, stays there (one wing flopped open).
		-- The Body drop is for hips about 2.3 up on a body 2.2 wide.
		Downed = { length = 0.8, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, WingR = { 0 }, WingL = { 0 },
				LegR = { 0 }, LegL = { 0 }, ShinR = { 0 }, ShinL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
			{ t = 0.1, Body = { 14, 0, 0, 0, 0.1, 0.3 }, Neck = { 20 }, Head = { 16 }, Jaw = { -30 },
				WingR = { 0, 0, 60 }, WingL = { 0, 0, -60 }, ArmR = { 0, 0, 50 }, ArmL = { 0, 0, -50 } },
			{ t = 0.4, Body = { 0, 0, 45, 0, -0.5, 0.2 }, Neck = { -8 }, Head = { -8, 0, 15 }, Jaw = { -15 },
				WingR = { 0, 0, 50 }, WingL = { 0, 0, -30 }, LegR = { 30 }, LegL = { 30 }, ShinR = { -50 }, ShinL = { -50 } },
			{ t = 0.65, Body = { 0, 0, 88, 0, -1.25, 0.2 }, Neck = { -15 }, Head = { -10, 0, 6 }, Jaw = { -22 }, Tail = { 10 },
				WingR = { 0, 0, 50 }, WingL = { 0, 0, -6 }, LegR = { 22 }, LegL = { -12 }, ShinR = { -40 }, ShinL = { -25 },
				ArmR = { 0, 0, 40 }, ArmL = { 0, 0, -5 } },
			{ t = 0.8, Body = { 0, 0, 84, 0, -1.2, 0.2 }, Neck = { -15 }, Head = { -10, 0, 6 }, Jaw = { -22 }, Tail = { 10 },
				WingR = { 0, 0, 50 }, WingL = { 0, 0, -6 }, LegR = { 22 }, LegL = { -12 }, ShinR = { -40 }, ShinL = { -25 },
				ArmR = { 0, 0, 40 }, ArmL = { 0, 0, -5 } },
		} },
		-- Hop (2026-11-27, not published): crouch on the ground, push off with both legs trailing, tuck at the top,
		-- reach forward to land. The whole body rises with the Body bone; tail and arms counter the legs.
		WalkH = { length = 0.7, loop = true, priority = "Movement", keys = {
			{ t = 0, Body = { 3 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, Tail2 = { 0 },
				LegR = { 0 }, LegL = { 0 }, ShinR = { 0 }, ShinL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
			{ t = 0.18, Body = { 0, 0, 0, 0, 0.55, 0 }, Neck = { -3 }, Head = { -3 }, Tail = { 8 }, Tail2 = { 6 },
				LegR = { -24 }, LegL = { -24 }, ShinR = { 14 }, ShinL = { 14 }, ArmR = { 14 }, ArmL = { 14 } },
			{ t = 0.38, Body = { 0, 0, 0, 0, 0.9, 0 }, Neck = { 0 }, Head = { 0 }, Tail = { -6 }, Tail2 = { -6 },
				LegR = { 16 }, LegL = { 16 }, ShinR = { -22 }, ShinL = { -22 }, ArmR = { -10 }, ArmL = { -10 } },
			{ t = 0.56, Body = { 0, 0, 0, 0, 0.3, 0 }, Neck = { 3 }, Head = { 3 }, Tail = { -10 }, Tail2 = { -4 },
				LegR = { 12 }, LegL = { 12 }, ShinR = { -6 }, ShinL = { -6 }, ArmR = { -6 }, ArmL = { -6 } },
			{ t = 0.7, Body = { 3 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, Tail2 = { 0 },
				LegR = { 0 }, LegL = { 0 }, ShinR = { 0 }, ShinL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
		} },
		-- Legs alternate; a knee folds while its leg swings forward; arms swing against the legs; tail sways.
		-- 2026-11-27 foot-dip fix: the stride is uneven (forward 26, back 10) because a long flat foot on a short leg
		-- swung 30 back pushes its toe into the ground; the swinging thigh is already forward (26) when its knee folds
		-- (-30), so the foot stays near level. Worst dip over 13 bipeds 0.56 -> 0.25 studs. Not yet re-published.
		Walk = { length = 0.7, loop = true, priority = "Movement", keys = {
			{ t = 0, Body = { 0, 4, 2 }, Neck = { 0, -2, 0 }, Head = { 0, -2, -2 }, Tail = { 0, 8, 0 }, Tail2 = { 0, 6, 0 },
				LegR = { 26 }, LegL = { -10 }, ShinR = { 0 }, ShinL = { 0 }, ArmR = { -22 }, ArmL = { 22 } },
			{ t = 0.175, Body = { 2, 0, 0, 0, 0.14, 0 }, LegL = { 26 }, ShinL = { -30 } },
			{ t = 0.35, Body = { 0, -4, -2 }, Neck = { 0, 2, 0 }, Head = { 0, 2, 2 }, Tail = { 0, -8, 0 }, Tail2 = { 0, -6, 0 },
				LegR = { -10 }, LegL = { 26 }, ShinR = { 0 }, ShinL = { 0 }, ArmR = { 22 }, ArmL = { -22 } },
			{ t = 0.525, Body = { 2, 0, 0, 0, 0.14, 0 }, LegR = { 26 }, ShinR = { -30 } },
			{ t = 0.7, Body = { 0, 4, 2 }, Neck = { 0, -2, 0 }, Head = { 0, -2, -2 }, Tail = { 0, 8, 0 }, Tail2 = { 0, 6, 0 },
				LegR = { 26 }, LegL = { -10 }, ShinR = { 0 }, ShinL = { 0 }, ArmR = { -22 }, ArmL = { 22 } },
		} },
		Idle = { length = 2.4, loop = true, priority = "Idle", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, Tail2 = { 0 },
				LegR = { 0 }, LegL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
			{ t = 0.6, Body = { 0, 0, 0, 0, 0.06, 0 }, Neck = { 2, 5, 0 }, Head = { 2, 10, 0 }, Tail = { 0, 10, 0 }, Tail2 = { 0, 8, 0 },
				ArmR = { 0, 0, 8 }, ArmL = { 0, 0, -8 } },
			{ t = 1.2, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { -14 }, Tail = { 0 }, Tail2 = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
			{ t = 1.8, Body = { 0, 0, 0, 0, 0.06, 0 }, Neck = { 2, -5, 0 }, Head = { 2, -10, 0 }, Tail = { 0, -10, 0 }, Tail2 = { 0, -8, 0 },
				ArmR = { 0, 0, 8 }, ArmL = { 0, 0, -8 } },
			{ t = 2.4, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, Tail2 = { 0 },
				LegR = { 0 }, LegL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
		} },
		-- Calm idle (2026-12-03, owner: the head turning left-right all the time on a whole army is annoying;
		-- published 2026-12-03, ids in `assets`): slow breaths, arms and tail drifting; the head never turns here. Looking around is a
		-- fidget, played now and then by game code (ClassicRigAnimator `fidgets`). Sequence: BipedIdleCalm.
		IdleCalm = { length = 4.0, loop = true, priority = "Idle", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0, -4, 0 }, Tail2 = { 0, -3, 0 },
				LegR = { 0 }, LegL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
			{ t = 1.0, Body = { 0.8, 0, 0, 0, 0.06, 0 }, Neck = { 1.5 }, Head = { -1.5 }, Tail = { 0 }, Tail2 = { 0 },
				ArmR = { 0, 0, 4 }, ArmL = { 0, 0, -4 } },
			{ t = 2.0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0, 4, 0 }, Tail2 = { 0, 3, 0 }, ArmR = { 0 }, ArmL = { 0 } },
			{ t = 3.0, Body = { 0.8, 0, 0, 0, 0.06, 0 }, Neck = { 1.5 }, Head = { -1.5 }, Tail = { 0 }, Tail2 = { 0 },
				ArmR = { 0, 0, 4 }, ArmL = { 0, 0, -4 } },
			{ t = 4.0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0, -4, 0 }, Tail2 = { 0, -3, 0 },
				LegR = { 0 }, LegL = { 0 }, ArmR = { 0 }, ArmL = { 0 } },
		} },
		-- Fidgets (2026-12-03, published 2026-12-03, ids in `assets`): short one-shots over the calm idle, made to suit a small bird and
		-- a big golem alike (nothing that needs the ground). Sequences: Biped<Name>.
		-- Look: the head turns to one side, tilts, comes back.
		FidgetLook = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 } },
			{ t = 0.35, Body = { 0, 4, 0 }, Neck = { 2, 10, 0 }, Head = { 2, 20, 0 }, Tail = { 0, -8, 0 } },
			{ t = 0.9, Body = { 0, 4, 0 }, Neck = { 2, 11, 0 }, Head = { 2, 22, 9 } },
			{ t = 1.45, Body = { 0, 4, 0 }, Neck = { 2, 10, 0 }, Head = { 2, 20, 0 }, Tail = { 0, -8, 0 } },
			{ t = 2.0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 } },
		} },
		-- Shake: ruffles itself, wings and arms flapping loosely, the head lagging behind the body.
		FidgetShake = { length = 1.1, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, ArmR = { 0 }, ArmL = { 0 }, WingR = { 0 }, WingL = { 0 } },
			{ t = 0.15, Body = { -3, 0, 0, 0, -0.08, 0 }, Head = { -4 }, WingR = { 0, 0, 14 }, WingL = { 0, 0, -14 }, ArmR = { 0, 0, 8 }, ArmL = { 0, 0, -8 } },
			{ t = 0.27, Body = { -3, 6, 5, 0, -0.08, 0 }, Head = { -4, -8, -10 }, Tail = { 0, 16, 0 }, WingR = { 0, 0, 30 }, WingL = { 0, 0, -18 }, ArmR = { 0, 0, 16 }, ArmL = { 0, 0, -6 } },
			{ t = 0.39, Body = { -3, -6, -5, 0, -0.08, 0 }, Head = { -4, 8, 10 }, Tail = { 0, -16, 0 }, WingR = { 0, 0, 18 }, WingL = { 0, 0, -30 }, ArmR = { 0, 0, 6 }, ArmL = { 0, 0, -16 } },
			{ t = 0.51, Body = { -3, 5, 4, 0, -0.08, 0 }, Head = { -4, -6, -8 }, Tail = { 0, 12, 0 }, WingR = { 0, 0, 28 }, WingL = { 0, 0, -16 }, ArmR = { 0, 0, 14 }, ArmL = { 0, 0, -6 } },
			{ t = 0.63, Body = { -3, -4, -3, 0, -0.08, 0 }, Head = { -4, 5, 6 }, Tail = { 0, -10, 0 }, WingR = { 0, 0, 14 }, WingL = { 0, 0, -24 }, ArmR = { 0, 0, 6 }, ArmL = { 0, 0, -12 } },
			{ t = 0.8, Body = { 1, 0, 0, 0, 0.04, 0 }, Head = { 3 }, Tail = { 0 }, WingR = { 0, 0, 5 }, WingL = { 0, 0, -5 }, ArmR = { 0 }, ArmL = { 0 } },
			{ t = 1.1, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Tail = { 0 }, ArmR = { 0 }, ArmL = { 0 }, WingR = { 0 }, WingL = { 0 } },
		} },
		-- Stretch: rises tall with the head back and the jaw open (a yawn), arms and wings spread, settles.
		FidgetStretch = { length = 2.2, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, ArmR = { 0 }, ArmL = { 0 }, WingR = { 0 }, WingL = { 0 } },
			{ t = 0.3, Body = { -4, 0, 0, 0, -0.1, 0 }, Neck = { -6 }, Head = { -6 } },
			{ t = 0.8, Body = { 6, 0, 0, 0, 0.12, 0 }, Neck = { 12 }, Head = { 14 }, Jaw = { -30 }, Tail = { -10 },
				ArmR = { -10, 0, 30 }, ArmL = { -10, 0, -30 }, WingR = { 0, 0, 55 }, WingL = { 0, 0, -55 } },
			{ t = 1.4, Body = { 7, 0, 0, 0, 0.14, 0 }, Neck = { 13 }, Head = { 15, 0, 5 }, Jaw = { -32 }, Tail = { -12 },
				ArmR = { -12, 0, 34 }, ArmL = { -12, 0, -34 }, WingR = { 0, 0, 60 }, WingL = { 0, 0, -60 } },
			{ t = 1.75, Body = { 1 }, Neck = { 3 }, Head = { 2 }, Jaw = { 0 }, Tail = { 0 },
				ArmR = { 0, 0, 6 }, ArmL = { 0, 0, -6 }, WingR = { 0, 0, 10 }, WingL = { 0, 0, -10 } },
			{ t = 2.2, Body = { 0 }, Neck = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, ArmR = { 0 }, ArmL = { 0 }, WingR = { 0 }, WingL = { 0 } },
		} },
	},
}
