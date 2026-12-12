-- Swimmer archetype (2026-11-27): fixed bone names and hierarchy + animations shared by every swimmer.
-- Required chain: Body -> Head, Body -> Tail, Body -> FinR / FinL. Optional leaf bones: Jaw, Tail2, Tail3 (Tail2).
-- Rest pose: body level, floating (the mesh is built at its hover height). Pose = {rx, ry, rz, px, py, pz};
-- +rx = nose up, +ry = turn left, +rz = tip to the creature's left; py up, pz: - = forward.
-- Fins are mirrored bones: fin up is +rz on the right and -rz on the left. Jaw: -rx opens, +rx closes.
-- Two swim loops: Walk (tail beats left-right: fish, shark; Archetype "Swimmer") and WalkV (tail beats up-down:
-- whale, dolphin; Archetype "SwimmerV"). Sequences in the place: Swimmer<Name>; WalkV's preview copy is named
-- SwimmerVWalk (2026-12-06, a whale: ClassicRigAnimator looks up <Archetype>Walk for an unpublished Walk).
-- Actions (2026-12-06, first built for a shark) are tuned on that shark: 22.5 long, Body pivot 5.6
-- above the ground and 1.0 ahead of the middle, belly 3.2 up, side fin tips 2.4 up, mouth open 24 degrees in the
-- rest pose (so Jaw +24 is shut), tail in three bones.
-- NOT PUBLISHED (no asset ids): Studio preview only until the owner says yes to the uploads.
local idle = { length = 2.4, loop = true, priority = "Idle", keys = {
	{ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, Tail2 = { 0 }, Tail3 = { 0 }, FinR = { 0 }, FinL = { 0 } },
	{ t = 0.6, Body = { 1, 0, 0, 0, 0.25, 0 }, Tail = { 0, 7, 0 }, Tail2 = { 0, 9, 0 }, Tail3 = { 0, 6, 0 }, FinR = { 0, 0, 10 }, FinL = { 0, 0, -10 } },
	{ t = 1.2, Body = { 0 }, Head = { 0 }, Jaw = { -8 }, Tail = { 0 }, Tail2 = { 0 }, Tail3 = { 0 }, FinR = { 0 }, FinL = { 0 } },
	{ t = 1.8, Body = { -1, 0, 0, 0, 0.25, 0 }, Tail = { 0, -7, 0 }, Tail2 = { 0, -9, 0 }, Tail3 = { 0, -6, 0 }, FinR = { 0, 0, 10 }, FinL = { 0, 0, -10 } },
	{ t = 2.4, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, Tail2 = { 0 }, Tail3 = { 0 }, FinR = { 0 }, FinL = { 0 } },
} }
return {
	-- Asset ids are per creator: publish these animations under your own account or group (the roblox-classic-rig /
	-- roblox-plate-creatures skills explain how) and paste the ids here. "" = not published yet.
	assets = { Idle = "", Walk = "",
		WalkV = "", -- published as SwimmerVWalk
		AttackBite = "", Summoned = "",
		Downed = "", FidgetLook = "" },
	hierarchy = {
		Body = "RootPart", Head = "Body", Jaw = "Head", Tail = "Body", Tail2 = "Tail", Tail3 = "Tail2", FinR = "Body", FinL = "Body",
	},
	-- which animations each Archetype attribute plays: { sequence suffix = animation name }
	sets = { Swimmer = { Walk = "Walk", Idle = "Idle" }, SwimmerV = { Walk = "WalkV", Idle = "Idle" } },
	-- `hit` = the time of the hit frame.
	actions = { AttackBite = { hit = 0.25 }, Summoned = {}, Downed = { hold = true }, FidgetLook = {} },
	anims = {
		-- The tail swings left-right, each segment a quarter beat after the one before; body and head counter-turn; fins paddle.
		Walk = { length = 0.8, loop = true, priority = "Movement", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Tail = { 0 }, Tail2 = { 0, -26, 0 }, Tail3 = { 0 }, FinR = { 0, 0, 8 }, FinL = { 0, 0, -8 } },
			{ t = 0.2, Body = { 0, -6, 0 }, Head = { 0, 5, 0 }, Tail = { 0, 22, 0 }, Tail2 = { 0 }, Tail3 = { 0, -20, 0 } },
			{ t = 0.4, Body = { 0 }, Head = { 0 }, Tail = { 0 }, Tail2 = { 0, 26, 0 }, Tail3 = { 0 }, FinR = { 0, 0, -8 }, FinL = { 0, 0, 8 } },
			{ t = 0.6, Body = { 0, 6, 0 }, Head = { 0, -5, 0 }, Tail = { 0, -22, 0 }, Tail2 = { 0 }, Tail3 = { 0, 20, 0 } },
			{ t = 0.8, Body = { 0 }, Head = { 0 }, Tail = { 0 }, Tail2 = { 0, -26, 0 }, Tail3 = { 0 }, FinR = { 0, 0, 8 }, FinL = { 0, 0, -8 } },
		} },
		-- The tail beats up-down (level fluke); the body pitches against it and rises on the down-beat.
		WalkV = { length = 1.0, loop = true, priority = "Movement", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Tail = { 0 }, Tail2 = { 24 }, Tail3 = { 0 }, FinR = { 0, 0, 6 }, FinL = { 0, 0, -6 } },
			{ t = 0.25, Body = { 5, 0, 0, 0, 0.12, 0 }, Head = { -4 }, Tail = { -20 }, Tail2 = { 0 }, Tail3 = { 18 } },
			{ t = 0.5, Body = { 0 }, Head = { 0 }, Tail = { 0 }, Tail2 = { -24 }, Tail3 = { 0 }, FinR = { 0, 0, -6 }, FinL = { 0, 0, 6 } },
			{ t = 0.75, Body = { -5, 0, 0, 0, -0.12, 0 }, Head = { 4 }, Tail = { 20 }, Tail2 = { 0 }, Tail3 = { -18 } },
			{ t = 1.0, Body = { 0 }, Head = { 0 }, Tail = { 0 }, Tail2 = { 24 }, Tail3 = { 0 }, FinR = { 0, 0, 6 }, FinL = { 0, 0, -6 } },
		} },
		Idle = idle,
		-- Bite: rears back with the jaw gaping and the tail cocked to one side, lunges 3 studs forward and snaps
		-- shut on the hit while the tail whips across, shakes the bite once, drifts back.
		AttackBite = { length = 0.7, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, Tail2 = { 0 }, Tail3 = { 0 }, FinR = { 0 }, FinL = { 0 } },
			{ t = 0.13, Body = { 8, 0, 0, 0, 0.3, 1.2 }, Head = { 10 }, Jaw = { -26 }, Tail = { 0, 18, 0 }, Tail2 = { 0, 22, 0 }, Tail3 = { 0, 16, 0 },
				FinR = { 0, 0, 14 }, FinL = { 0, 0, -14 } },
			{ t = 0.25, Body = { -6, 0, 0, 0, -0.2, -3.2 }, Head = { -6 }, Jaw = { 24 }, Tail = { 0, -24, 0 }, Tail2 = { 0, -20, 0 }, Tail3 = { 0, -10, 0 },
				FinR = { 0, 0, -10 }, FinL = { 0, 0, 10 } },
			{ t = 0.36, Body = { -4, 6, 4, 0, -0.1, -2.8 }, Head = { -4, -8, 0 }, Jaw = { 22 }, Tail = { 0, 14, 0 }, Tail2 = { 0, 18, 0 }, Tail3 = { 0, 10, 0 } },
			{ t = 0.47, Body = { -2, -4, -3, 0, 0, -1.6 }, Head = { 0, 6, 0 }, Jaw = { 6 }, Tail = { 0, -8, 0 }, Tail2 = { 0, -10, 0 }, Tail3 = { 0, -6, 0 },
				FinR = { 0, 0, 4 }, FinL = { 0, 0, -4 } },
			{ t = 0.7, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, Tail2 = { 0 }, Tail3 = { 0 }, FinR = { 0 }, FinL = { 0 } },
		} },
		-- Summoned: nose down and curled with the fins folded, trembles, surges up, rears with the jaw wide and
		-- the fins spread while the tail lashes twice (the display), settles.
		Summoned = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { -22, 0, 0, 0, -0.8, 0 }, Head = { -8 }, Jaw = { 20 }, Tail = { 0, 28, 0 }, Tail2 = { 0, 32, 0 }, Tail3 = { 0, 24, 0 },
				FinR = { 0, 0, -22 }, FinL = { 0, 0, 22 } },
			{ t = 0.6, Body = { -20, 0, 3, 0, -0.7, 0 }, Head = { -8, 3, 0 }, Jaw = { 18 }, Tail = { 0, 26, 0 }, Tail2 = { 0, 30, 0 }, Tail3 = { 0, 24, 0 },
				FinR = { 0, 0, -20 }, FinL = { 0, 0, 20 } },
			{ t = 0.95, Body = { 14, 0, 0, 0, 0.9, 0 }, Head = { 8 }, Jaw = { -10 }, Tail = { 0, -12, 0 }, Tail2 = { 0, -16, 0 }, Tail3 = { 0, -10, 0 },
				FinR = { 0, 0, 10 }, FinL = { 0, 0, -10 } },
			{ t = 1.3, Body = { 10, 0, 0, 0, 1.1, -0.6 }, Head = { 12 }, Jaw = { -28 }, Tail = { 0, 14, 0 }, Tail2 = { 0, 18, 0 }, Tail3 = { 0, 12, 0 },
				FinR = { 0, 0, 22 }, FinL = { 0, 0, -22 } },
			{ t = 1.5, Body = { 9, 0, -3, 0, 1.0, -0.5 }, Head = { 10, -5, 0 }, Jaw = { -26 }, Tail = { 0, -14, 0 }, Tail2 = { 0, -18, 0 }, Tail3 = { 0, -12, 0 },
				FinR = { 0, 0, 20 }, FinL = { 0, 0, -20 } },
			{ t = 1.7, Body = { 5, 0, 2, 0, 0.5, -0.2 }, Head = { 6, 4, 0 }, Jaw = { -10 }, Tail = { 0, 8, 0 }, Tail2 = { 0, 10, 0 }, Tail3 = { 0, 6, 0 },
				FinR = { 0, 0, 10 }, FinL = { 0, 0, -10 } },
			{ t = 2.0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, Tail2 = { 0 }, Tail3 = { 0 }, FinR = { 0 }, FinL = { 0 } },
		} },
		-- Downed: knocked up and back, then it sinks onto its belly and rolls a little to its left, the jaw
		-- shutting on the floor, the fins lifting flat, the tail curling limp with the crescent tipped over.
		-- Holds. (The drop is tuned on that shark: Config GROUND DownedLift corrects other bodies.)
		Downed = { length = 0.8, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, Tail2 = { 0 }, Tail3 = { 0 }, FinR = { 0 }, FinL = { 0 } },
			{ t = 0.12, Body = { 10, 0, -6, 0, 0.4, 0.5 }, Head = { 10 }, Jaw = { -14 }, Tail = { 0, -14, 0 }, Tail2 = { 0, -16, 0 }, Tail3 = { 0, -10, 0 },
				FinR = { 0, 0, 16 }, FinL = { 0, 0, -16 } },
			{ t = 0.45, Body = { -12, 0, 8, 0, -1.6, 0 }, Head = { -6 }, Jaw = { 8 }, Tail = { 0, 16, 0 }, Tail2 = { 0, 22, 0 }, Tail3 = { 0, 16, 25 },
				FinR = { 0, 0, 22 }, FinL = { 0, 0, -22 } },
			{ t = 0.68, Body = { -3, 0, 14, 0, -3.1, -0.3 }, Head = { -4, 6, 0 }, Jaw = { 20 }, Tail = { 0, 24, 0 }, Tail2 = { 0, 30, 0 }, Tail3 = { 0, 22, 58 },
				FinR = { 0, 0, 28 }, FinL = { 0, 0, -16 } },
			{ t = 0.8, Body = { -2, 0, 12, 0, -3.0, -0.3 }, Head = { -4, 6, 0 }, Jaw = { 20 }, Tail = { 0, 24, 0 }, Tail2 = { 0, 30, 0 }, Tail3 = { 0, 22, 55 },
				FinR = { 0, 0, 26 }, FinL = { 0, 0, -16 } },
		} },
		-- Fidget: turns its head to one side, snaps its jaw shut once, turns back. Head and Jaw only.
		FidgetLook = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Head = { 0 }, Jaw = { 0 } },
			{ t = 0.5, Head = { 0, 8, 0 }, Jaw = { -8 } },
			{ t = 0.95, Head = { 0, 9, 0 }, Jaw = { -10 } },
			{ t = 1.05, Head = { 0, 9, 0 }, Jaw = { 22 } },
			{ t = 1.25, Head = { 0, 7, 0 }, Jaw = { 0 } },
			{ t = 1.65, Head = { 0, -3, 0 }, Jaw = { 0 } },
			{ t = 2.0, Head = { 0 }, Jaw = { 0 } },
		} },
	},
}
