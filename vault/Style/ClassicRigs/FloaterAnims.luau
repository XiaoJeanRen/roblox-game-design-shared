-- Floater archetype (2026-12-06, first built for a floating robed figure): an upright body that FLOATS, with no
-- walking legs (a bound mummy, a wraith, a robed ghost). A Biped without LegR / LegL.
-- Required chain: Body -> Neck -> Head. Optional leaves: ArmR / ArmL (Body), Legs (Body: everything below the
-- hips as one hanging column or robe), Tail (Legs: loose cloth ends), Disc (Body: a halo, disc or orb that floats
-- behind the head), Jaw (Head).
-- Rest pose: upright, arms held forward, the lowest point of the mesh a little above the feet's "floor" (the game
-- adds the hover: Config GROUND FootGap < 0 lifts it).
-- Pose = {rx, ry, rz, px, py, pz}; +rx = lean back / look up / raise an arm forward-up, -rx = lean forward (a
-- hanging part's lower end goes BACK), +ry = turn left, +rz = tip to the creature's left; py up, pz: - = forward.
-- It never walks: Walk is a glide (the body leans into the travel, the column and cloth trail behind, the arms
-- and the head stay level). No arm goes back past the shoulder, so a halo behind the head is never hit.
-- Tuned on a floating robed figure (19 studs from cloth tips to crown, Body pivot 10.5 up, arms 3.4 long holding a
-- crook and a flail, disc 7.8 across behind the head). Sequences in the place: Floater<Name>. Published 2026-12-06 (smooth copies).
return {
	-- Asset ids are per creator: publish these animations under your own account or group (the roblox-classic-rig /
	-- roblox-plate-creatures skills explain how) and paste the ids here. "" = not published yet.
	assets = { Idle = "", Walk = "",
		AttackCast = "", Summoned = "",
		Downed = "", FidgetLook = "" },
	hierarchy = {
		Body = "RootPart", Neck = "Body", Head = "Neck", Jaw = "Head",
		ArmR = "Body", ArmL = "Body", Legs = "Body", Tail = "Legs", Disc = "Body",
	},
	sets = { Floater = { Walk = "Walk", Idle = "Idle" } },
	actions = { AttackCast = { hit = 0.35 }, Summoned = {}, Downed = { hold = true } },
	anims = {
		-- Idle: a slow bob; the column and the cloth lag behind the body, the disc bobs a beat late. No head turn.
		Idle = { length = 4.0, loop = true, priority = "Idle", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, ArmR = { 0 }, ArmL = { 0 }, Legs = { 0 }, Tail = { 0 }, Disc = { 0 } },
			{ t = 1.0, Body = { 1, 0, 0, 0, 0.3, 0 }, Head = { -1 }, ArmR = { 3 }, ArmL = { 2 }, Legs = { -2 }, Tail = { 5 }, Disc = { 0, 0, 0, 0, -0.12, 0 } },
			{ t = 2.0, Body = { 0, 0, 0, 0, 0.45, 0 }, Head = { 0 }, ArmR = { 4 }, ArmL = { 4 }, Legs = { 0 }, Tail = { 0 }, Disc = { 0, 0, 0, 0, 0.1, 0 } },
			{ t = 3.0, Body = { -1, 0, 0, 0, 0.2, 0 }, Head = { 1 }, ArmR = { 1 }, ArmL = { 2 }, Legs = { 2 }, Tail = { -5 }, Disc = { 0, 0, 0, 0, 0.25, 0 } },
			{ t = 4.0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, ArmR = { 0 }, ArmL = { 0 }, Legs = { 0 }, Tail = { 0 }, Disc = { 0 } },
		} },
		-- Walk (glide): the body leans 10 degrees into the travel, the column trails 14 more and the cloth 18 more;
		-- head, arms and disc are turned back so they stay level; a small bob and sway.
		Walk = { length = 1.2, loop = true, priority = "Movement", keys = {
			{ t = 0, Body = { -10, 0, 1.5, 0, 0, 0 }, Neck = { 4 }, Head = { 5 }, ArmR = { 9 }, ArmL = { 11 }, Legs = { -14, 0, -2 }, Tail = { -16 }, Disc = { 9, 0, 0, 0, 0, 0.15 } },
			{ t = 0.3, Body = { -11, 0, 0, 0, 0.18, 0 }, Neck = { 4 }, Head = { 6 }, ArmR = { 11 }, ArmL = { 10 }, Legs = { -16 }, Tail = { -22 }, Disc = { 10, 0, 0, 0, -0.08, 0.2 } },
			{ t = 0.6, Body = { -10, 0, -1.5, 0, 0, 0 }, Neck = { 4 }, Head = { 5 }, ArmR = { 11 }, ArmL = { 9 }, Legs = { -14, 0, 2 }, Tail = { -16 }, Disc = { 9, 0, 0, 0, 0, 0.15 } },
			{ t = 0.9, Body = { -9, 0, 0, 0, 0.18, 0 }, Neck = { 4 }, Head = { 4 }, ArmR = { 9 }, ArmL = { 10 }, Legs = { -12 }, Tail = { -11 }, Disc = { 8, 0, 0, 0, 0.08, 0.1 } },
			{ t = 1.2, Body = { -10, 0, 1.5, 0, 0, 0 }, Neck = { 4 }, Head = { 5 }, ArmR = { 9 }, ArmL = { 11 }, Legs = { -14, 0, -2 }, Tail = { -16 }, Disc = { 9, 0, 0, 0, 0, 0.15 } },
		} },
		-- Cast: rises and leans back with the right arm (the flail) lifted and the left (the crook) drawn in,
		-- the disc climbing over the head; then lashes the right arm down and forward on the hit while the disc
		-- tips toward the target; recoil; recover.
		AttackCast = { length = 0.8, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, ArmR = { 0 }, ArmL = { 0 }, Legs = { 0 }, Tail = { 0 }, Disc = { 0 } },
			{ t = 0.2, Body = { 9, -8, 0, 0, 0.5, 0.2 }, Neck = { -3 }, Head = { -5, 6, 0 }, ArmR = { 55, 0, -10 }, ArmL = { 12, 0, 6 },
				Legs = { 10 }, Tail = { 16 }, Disc = { -6, 0, 0, 0, 0.9, 0 } },
			{ t = 0.3, Body = { -4, 4, 0, 0, 0.2, -0.3 }, ArmR = { 20, 0, -4 }, Legs = { -4 }, Disc = { -14, 0, 0, 0, 1.0, -0.2 } },
			{ t = 0.35, Body = { -12, 8, 0, 0, -0.1, -0.7 }, Neck = { 4 }, Head = { 6, -4, 0 }, ArmR = { -28, 0, 0 }, ArmL = { 22, 0, 4 },
				Legs = { -16 }, Tail = { -20 }, Disc = { -22, 0, 0, 0, 0.9, -0.5 } },
			{ t = 0.48, Body = { -8, 5, 0, 0, 0, -0.45 }, Head = { 3 }, ArmR = { -20 }, ArmL = { 14 }, Legs = { -8 }, Tail = { 6 }, Disc = { -12, 0, 0, 0, 0.5, -0.3 } },
			{ t = 0.8, Body = { 0 }, Neck = { 0 }, Head = { 0 }, ArmR = { 0 }, ArmL = { 0 }, Legs = { 0 }, Tail = { 0 }, Disc = { 0 } },
		} },
		-- Summoned: bowed low and folded with the disc sunk behind its back, trembles, rises and straightens,
		-- lifts both arms with the regalia while the disc climbs above the head (the display), settles.
		Summoned = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { -32, 0, 0, 0, -2.2, 0 }, Neck = { -10 }, Head = { -22 }, ArmR = { -8 }, ArmL = { -8 }, Legs = { 30 }, Tail = { 10 },
				Disc = { 30, 0, 0, 0, -2.6, 0.4 } },
			{ t = 0.6, Body = { -30, 0, 2, 0, -2.1, 0 }, Head = { -22, 4, 0 }, Disc = { 30, 0, 0, 0, -2.5, 0.4 } },
			{ t = 0.95, Body = { 6, 0, 0, 0, 0.7, 0 }, Neck = { 2 }, Head = { 8 }, ArmR = { 30, 0, -8 }, ArmL = { 30, 0, 8 }, Legs = { -6 }, Tail = { -14 },
				Disc = { -4, 0, 0, 0, 0.6, 0 } },
			{ t = 1.3, Body = { 8, 0, 0, 0, 0.9, 0 }, Head = { 10 }, ArmR = { 52, 0, -14 }, ArmL = { 52, 0, 14 }, Legs = { 2 }, Tail = { 6 },
				Disc = { -6, 0, 0, 0, 1.5, 0 } },
			{ t = 1.7, Body = { 5, 0, 0, 0, 0.6, 0 }, Head = { 6 }, ArmR = { 50, 0, -12 }, ArmL = { 50, 0, 12 }, Legs = { 0 }, Tail = { -3 },
				Disc = { -4, 0, 0, 0, 1.2, 0 } },
			{ t = 2.0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, ArmR = { 0 }, ArmL = { 0 }, Legs = { 0 }, Tail = { 0 }, Disc = { 0 } },
		} },
		-- Downed: struck back, the light goes out of the pose: it pitches forward and sinks face down, arms
		-- folding in front, the disc settling flat over its back. Holds. (The drop is tuned on that figure:
		-- Config GROUND DownedLift corrects other bodies.)
		Downed = { length = 0.8, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Neck = { 0 }, Head = { 0 }, ArmR = { 0 }, ArmL = { 0 }, Legs = { 0 }, Tail = { 0 }, Disc = { 0 } },
			{ t = 0.12, Body = { 14, 0, 0, 0, 0.3, 0.4 }, Head = { 12 }, ArmR = { 25 }, ArmL = { 25 }, Legs = { -10 }, Disc = { -8, 0, 0, 0, 0.4, 0 } },
			{ t = 0.45, Body = { -50, 0, 4, 0, -4.5, -0.6 }, Head = { -14 }, ArmR = { 40 }, ArmL = { 34 }, Legs = { -20 }, Tail = { -20 }, Disc = { -20, 0, 0, 0, -0.4, 0 } },
			{ t = 0.68, Body = { -86, 0, 6, 0, -9.2, -1.0 }, Neck = { -4 }, Head = { -8 }, ArmR = { 62 }, ArmL = { 55 }, Legs = { 2 }, Tail = { 10 }, Disc = { -4, 0, 4, 0, -0.9, 0.3 } },
			{ t = 0.8, Body = { -84, 0, 6, 0, -9.1, -1.0 }, Neck = { -4 }, Head = { -8 }, ArmR = { 60 }, ArmL = { 54 }, Legs = { 0 }, Tail = { 8 }, Disc = { -4, 0, 4, 0, -1.0, 0.3 } },
		} },
		-- (A disc 1.2 behind the headcloth allows 12 degrees of head turn in all: Neck + Head stay under that.)
		-- Fidget: the head turns slowly to one side and back, the disc tipping the other way.
		FidgetLook = { length = 2.2, loop = false, priority = "Action", keys = {
			{ t = 0, Neck = { 0 }, Head = { 0 }, Disc = { 0 } },
			{ t = 0.5, Neck = { 0, 4, 0 }, Head = { 2, 6, 0 }, Disc = { 0, -4, 3 } },
			{ t = 1.2, Neck = { 0, 4, 0 }, Head = { 2, 7, 2 }, Disc = { 0, -5, 4 } },
			{ t = 1.7, Neck = { 0, 2, 0 }, Head = { 1, 3, 0 }, Disc = { 0, -2, 2 } },
			{ t = 2.2, Neck = { 0 }, Head = { 0 }, Disc = { 0 } },
		} },
	},
}
