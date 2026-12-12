-- Flyer archetype (2026-11-27): fixed bone names and hierarchy + animations shared by every flyer.
-- Required: Body, WingR / WingL. Optional leaves: Head, WingTipR / WingTipL, Tail.
-- Rest pose: level body in the air, wings straight out. Pose = {rx, ry, rz, px, py, pz}.
-- Wings are mirrored bones: wing up is +rz on the right and -rz on the left.
-- Walk = flying forward (strong beat, the body rises on the down-stroke); Idle = hovering (lighter, slower beat).
-- Sequences in the place: FlyerWalk, FlyerIdle. Not published.
local function beat(length, priority, up, down, tip, bob)
	local q = length / 4
	return { length = length, loop = true, priority = priority, keys = {
		{ t = 0, Body = { 2, 0, 0, 0, -bob, 0 }, Head = { -2 }, Tail = { 4 }, WingR = { 0, 0, up }, WingL = { 0, 0, -up },
			WingTipR = { 0, 0, tip * 0.4 }, WingTipL = { 0, 0, -tip * 0.4 } },
		{ t = q, WingTipR = { 0, 0, tip }, WingTipL = { 0, 0, -tip } },
		{ t = 2 * q, Body = { -2, 0, 0, 0, bob, 0 }, Head = { 2 }, Tail = { -4 }, WingR = { 0, 0, -down }, WingL = { 0, 0, down },
			WingTipR = { 0, 0, -tip * 0.4 }, WingTipL = { 0, 0, tip * 0.4 } },
		{ t = 3 * q, WingTipR = { 0, 0, -tip }, WingTipL = { 0, 0, tip } },
		{ t = length, Body = { 2, 0, 0, 0, -bob, 0 }, Head = { -2 }, Tail = { 4 }, WingR = { 0, 0, up }, WingL = { 0, 0, -up },
			WingTipR = { 0, 0, tip * 0.4 }, WingTipL = { 0, 0, -tip * 0.4 } },
	} }
end
return {
	-- 2026-12-06: all are smooth bakes (R.smoothSequence of the same keys, see ClassicRig.luau).
	-- Asset ids are per creator: publish these animations under your own account or group (the roblox-classic-rig /
	-- roblox-plate-creatures skills explain how) and paste the ids here. "" = not published yet.
	assets = { Walk = "", Idle = "",
		-- actions
		AttackSwoop = "", Summoned = "", Downed = "",
		-- fidgets
		FidgetLook = "", FidgetDip = "", FidgetShake = "" },
	hierarchy = {
		Body = "RootPart", Head = "Body", Tail = "Body", WingR = "Body", WingL = "Body", WingTipR = "WingR", WingTipL = "WingL",
		Jaw = "Head", -- optional leaf; only the action animations key it
	},
	sets = { Flyer = { Walk = "Walk", Idle = "Idle" } },
	-- Action animations (2026-12-03, published 2026-12-03, ids in `assets`). One-shots, priority Action.
	-- `hit` = the time of the hit frame. Tuned on a bat (9-stud wingspan, belly 1.7 above the ground).
	-- Sequences: Flyer<Name>.
	actions = { AttackSwoop = { hit = 0.25 }, Summoned = {}, Downed = { hold = true } },
	anims = {
		-- Swoop: rises back with the wings up and the mouth open, dives at the target with the wings swept
		-- down, bites on the hit frame, pulls up, back to the hover.
		AttackSwoop = { length = 0.6, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, WingR = { 0 }, WingL = { 0 }, WingTipR = { 0 }, WingTipL = { 0 } },
			{ t = 0.12, Body = { 18, 0, 0, 0, 0.5, 0.5 }, Head = { 10 }, Jaw = { -30 }, Tail = { -10 },
				WingR = { 0, 0, 50 }, WingL = { 0, 0, -50 }, WingTipR = { 0, 0, 20 }, WingTipL = { 0, 0, -20 } },
			{ t = 0.22, Body = { -28, 0, 0, 0, -0.7, -1.1 }, Head = { 12 }, Jaw = { -40 }, Tail = { 12 },
				WingR = { 0, 0, -35 }, WingL = { 0, 0, 35 }, WingTipR = { 0, 0, -25 }, WingTipL = { 0, 0, 25 } },
			{ t = 0.25, Body = { -30, 0, 0, 0, -0.8, -1.3 }, Head = { 0 }, Jaw = { 5 } },
			{ t = 0.36, Body = { 10, 0, 0, 0, -0.2, -0.6 }, Head = { -6 }, Jaw = { 0 }, Tail = { -6 },
				WingR = { 0, 0, 40 }, WingL = { 0, 0, -40 }, WingTipR = { 0, 0, 16 }, WingTipL = { 0, 0, -16 } },
			{ t = 0.48, Body = { 2, 0, 0, 0, 0.1, -0.2 }, WingR = { 0, 0, -20 }, WingL = { 0, 0, 20 }, WingTipR = { 0, 0, -10 }, WingTipL = { 0, 0, 10 } },
			{ t = 0.6, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, WingR = { 0 }, WingL = { 0 }, WingTipR = { 0 }, WingTipL = { 0 } },
		} },
		-- Summoned: hangs low wrapped in its wings, trembles, bursts open with a screech, two strong beats,
		-- settles into the hover.
		-- Retimed 1.2 s -> 2.0 s on 2026-12-03 (owner: too short in the reveal): longer crouch and display.
		Summoned = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { -10, 0, 0, 0, -0.6, 0 }, Head = { -25 }, Jaw = { 0 }, Tail = { 10 },
				WingR = { 0, 0, -80 }, WingL = { 0, 0, 80 }, WingTipR = { 0, 0, -60 }, WingTipL = { 0, 0, 60 } },
			{ t = 0.6, Body = { -10, 0, 3, 0, -0.55, 0 }, Head = { -25, 6, 0 } },
			{ t = 0.95, Body = { 12, 0, 0, 0, 0.5, 0 }, Head = { 15 }, Jaw = { -35 }, Tail = { -12 },
				WingR = { 0, 0, 55 }, WingL = { 0, 0, -55 }, WingTipR = { 0, 0, 25 }, WingTipL = { 0, 0, -25 } },
			{ t = 1.23, Body = { 4, 0, 0, 0, 0.2, 0 }, WingR = { 0, 0, -20 }, WingL = { 0, 0, 20 }, WingTipR = { 0, 0, -14 }, WingTipL = { 0, 0, 14 } },
			{ t = 1.47, Body = { 8, 0, 0, 0, 0.35, 0 }, Head = { 12, -8, 0 }, Jaw = { -30 },
				WingR = { 0, 0, 38 }, WingL = { 0, 0, -38 }, WingTipR = { 0, 0, 16 }, WingTipL = { 0, 0, -16 } },
			{ t = 1.73, Body = { 2, 0, 0, 0, 0.05, 0 }, Head = { 3, 5, 0 }, Jaw = { 0 }, Tail = { 0 },
				WingR = { 0, 0, -8 }, WingL = { 0, 0, 8 }, WingTipR = { 0, 0, -5 }, WingTipL = { 0, 0, 5 } },
			{ t = 2, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, WingR = { 0 }, WingL = { 0 }, WingTipR = { 0 }, WingTipL = { 0 } },
		} },
		-- Downed: knocked up and back, tumbles out of the air with the wings trailing up, lands on its belly
		-- with the wings spread limp on the ground, stays there. The Body drop is the bat's belly height (1.6).
		Downed = { length = 0.8, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 }, WingR = { 0 }, WingL = { 0 }, WingTipR = { 0 }, WingTipL = { 0 } },
			{ t = 0.1, Body = { 20, 0, 0, 0, 0.25, 0.3 }, Head = { 15 }, Jaw = { -30 },
				WingR = { 0, 0, 40 }, WingL = { 0, 0, -40 }, WingTipR = { 0, 0, 15 }, WingTipL = { 0, 0, -15 } },
			{ t = 0.42, Body = { -18, 0, 40, 0, -0.9, 0.1 }, Head = { -10 }, Tail = { 15 },
				WingR = { 0, 0, 65 }, WingL = { 0, 0, -65 }, WingTipR = { 0, 0, 30 }, WingTipL = { 0, 0, -30 } },
			{ t = 0.62, Body = { -4, 0, 10, 0, -1.65, 0 }, Head = { -18, 0, 8 }, Jaw = { -25 }, Tail = { 8 },
				WingR = { 0, 0, -28 }, WingL = { 0, 0, 14 }, WingTipR = { 0, 0, -6 }, WingTipL = { 0, 0, 12 } },
			{ t = 0.8, Body = { -2, 0, 8, 0, -1.6, 0 }, Head = { -18, 0, 8 }, Jaw = { -25 }, Tail = { 8 },
				WingR = { 0, 0, -26 }, WingL = { 0, 0, 12 }, WingTipR = { 0, 0, -6 }, WingTipL = { 0, 0, 12 } },
		} },
		Walk = beat(0.5, "Movement", 40, 30, 26, 0.18),
		Idle = beat(0.8, "Idle", 26, 18, 16, 0.1),
		-- Fidgets (2026-12-03, published 2026-12-03, ids in `assets`): short one-shots over the hover, played now and then by game code
		-- (ClassicRigAnimator `fidgets`). They key the body, head and tail only, so the wings keep beating. The
		-- hover Idle has no head turning, so the Flyer has no separate calm idle. Sequences: Flyer<Name>.
		-- Look: the head turns to one side while the body banks a little toward it.
		FidgetLook = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 } },
			{ t = 0.35, Body = { 0, 6, -5 }, Head = { 0, 20, 0 }, Tail = { 0, -10, 0 } },
			{ t = 0.9, Body = { 0, 7, -6 }, Head = { 0, 22, 8 }, Jaw = { -12 } },
			{ t = 1.45, Body = { 0, 6, -5 }, Head = { 0, 20, 0 }, Jaw = { 0 }, Tail = { 0, -10, 0 } },
			{ t = 2.0, Body = { 0 }, Head = { 0 }, Jaw = { 0 }, Tail = { 0 } },
		} },
		-- Dip: drops a little, banks one way then the other and climbs back (a lazy swerve in place).
		FidgetDip = { length = 1.8, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Tail = { 0 } },
			{ t = 0.4, Body = { -8, 0, 12, 0.25, -0.45, 0 }, Head = { 6 }, Tail = { 10 } },
			{ t = 0.9, Body = { 4, 0, -12, -0.25, -0.3, 0 }, Head = { -4 }, Tail = { -8 } },
			{ t = 1.35, Body = { 6, 0, 3, 0, 0.15, 0 }, Head = { -3 }, Tail = { -6 } },
			{ t = 1.8, Body = { 0 }, Head = { 0 }, Tail = { 0 } },
		} },
		-- Shake: a quick shiver in the air, the head lagging behind the body.
		FidgetShake = { length = 1.0, loop = false, priority = "Action", keys = {
			{ t = 0, Body = { 0 }, Head = { 0 }, Tail = { 0 } },
			{ t = 0.14, Body = { -3 }, Head = { -4 } },
			{ t = 0.25, Body = { -3, 0, 8 }, Head = { -4, 0, -12 }, Tail = { 0, 14, 0 } },
			{ t = 0.36, Body = { -3, 0, -8 }, Head = { -4, 0, 12 }, Tail = { 0, -14, 0 } },
			{ t = 0.47, Body = { -3, 0, 6 }, Head = { -4, 0, -10 }, Tail = { 0, 12, 0 } },
			{ t = 0.58, Body = { -3, 0, -5 }, Head = { -4, 0, 8 }, Tail = { 0, -10, 0 } },
			{ t = 0.72, Body = { 1 }, Head = { 3 }, Tail = { 0 } },
			{ t = 1.0, Body = { 0 }, Head = { 0 }, Tail = { 0 } },
		} },
	},
}
