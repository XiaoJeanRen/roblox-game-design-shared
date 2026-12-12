-- SideNecks overlay (2026-12-05, first built for a hydra). An OVERLAY is a small animation set for extra
-- bones that an archetype's shared animations do not know: it keys only those bones, so it plays on top of the
-- archetype's Idle / Walk / actions without touching them. Here: two extra neck chains beside a Quadruped's own
-- Neck -> Head -> Jaw (a three-headed creature). The body, legs, tail and middle head keep the Quadruped set.
-- Model attribute: Overlay = "SideNecks". Game side: ClassicRigAnimator `Rig.Overlays`.
-- Pose = {rx, ry, rz, px, py, pz}; +rx = lean back / look up, +ry = turn left. L is the creature's left.
-- Tuned on a 24-stud hydra whose side necks are about 9 studs long.
return {
	-- Published copies (2026-12-05, from the keys below). Re-upload after changing keys.
	-- 2026-12-06: all but Loop are smooth bakes (R.smoothSequence of the same keys, see ClassicRig.luau).
	-- Asset ids are per creator: publish these animations under your own account or group (the roblox-classic-rig /
	-- roblox-plate-creatures skills explain how) and paste the ids here. "" = not published yet.
	assets = { Loop = "", AttackBite = "",
		Summoned = "", Downed = "" },
	hierarchy = {
		Body = "RootPart",
		NeckL = "Body", Neck2L = "NeckL", HeadL = "Neck2L", JawL = "HeadL",
		NeckR = "Body", Neck2R = "NeckR", HeadR = "Neck2R", JawR = "HeadR",
	},
	-- Loop plays always; the others play together with the archetype action of the same name (same length and
	-- hit time as Quadruped AttackBite / Summoned / Downed). Sequences: OverlaySideNecks<Name>.
	actions = { AttackBite = { hit = 0.25 }, Summoned = {}, Downed = { hold = true } },
	anims = {
		-- Slow sway, the two necks out of step; each head opens its jaw a little once per loop. 4.8 s so it
		-- drifts against the 4 s calm idle.
		Loop = { length = 4.8, loop = true, priority = "Idle", keys = {
			{ t = 0, NeckL = { 0, -4, 0 }, Neck2L = { 0, -2, 0 }, HeadL = { 0, 4, 0 }, JawL = { 0 },
				NeckR = { 3, 2, 0 }, Neck2R = { -2, 1, 0 }, HeadR = { -2, -3, 0 }, JawR = { 0 } },
			{ t = 1.2, NeckL = { 3, 0, 0 }, Neck2L = { -2, 0, 0 }, HeadL = { -2, 0, 0 },
				NeckR = { 0, 4, 0 }, Neck2R = { 0, 2, 0 }, HeadR = { 0, -4, 0 }, JawL = { 0 } },
			{ t = 2.4, NeckL = { 0, 4, 0 }, Neck2L = { 0, 2, 0 }, HeadL = { 0, -4, 0 }, JawL = { -12 },
				NeckR = { 3, -1, 0 }, Neck2R = { -2, 0, 0 }, HeadR = { -2, 2, 0 } },
			{ t = 3.0, JawL = { 0 }, JawR = { 0 } },
			{ t = 3.6, NeckL = { 3, 0, 0 }, Neck2L = { -2, 0, 0 }, HeadL = { -2, 0, 0 },
				NeckR = { 0, -4, 0 }, Neck2R = { 0, -2, 0 }, HeadR = { 0, 4, 0 }, JawR = { -12 } },
			{ t = 4.2, JawR = { 0 } },
			{ t = 4.8, NeckL = { 0, -4, 0 }, Neck2L = { 0, -2, 0 }, HeadL = { 0, 4, 0 }, JawL = { 0 },
				NeckR = { 3, 2, 0 }, Neck2R = { -2, 1, 0 }, HeadR = { -2, -3, 0 }, JawR = { 0 } },
		} },
		-- Bite along with the middle head: rear back with the jaws opening, strike forward and inward, the jaws
		-- snap shut on the hit frame (the right head a moment after the left), recover.
		AttackBite = { length = 0.6, loop = false, priority = "Action", keys = {
			{ t = 0, NeckL = { 0 }, Neck2L = { 0 }, HeadL = { 0 }, JawL = { 0 }, NeckR = { 0 }, Neck2R = { 0 }, HeadR = { 0 }, JawR = { 0 } },
			{ t = 0.13, NeckL = { 14, 6, 0 }, Neck2L = { 9 }, HeadL = { -8 }, JawL = { -32 },
				NeckR = { 12, -6, 0 }, Neck2R = { 8 }, HeadR = { -8 }, JawR = { -24 } },
			{ t = 0.22, NeckL = { -15, -8, 0 }, Neck2L = { -12 }, HeadL = { 8 }, JawL = { -42 } },
			{ t = 0.25, NeckL = { -17, -9, 0 }, Neck2L = { -13 }, HeadL = { 5 }, JawL = { 4 },
				NeckR = { -13, 7, 0 }, Neck2R = { -10 }, HeadR = { 8 }, JawR = { -42 } },
			{ t = 0.29, NeckR = { -17, 9, 0 }, Neck2R = { -13 }, HeadR = { 5 }, JawR = { 4 } },
			{ t = 0.36, NeckL = { -9, -5, 0 }, Neck2L = { -7 }, HeadL = { -6 }, JawL = { 0 },
				NeckR = { -11, 6, 0 }, Neck2R = { -8 }, HeadR = { -5 }, JawR = { 0 } },
			{ t = 0.6, NeckL = { 0 }, Neck2L = { 0 }, HeadL = { 0 }, JawL = { 0 }, NeckR = { 0 }, Neck2R = { 0 }, HeadR = { 0 }, JawR = { 0 } },
		} },
		-- Summoned: bowed and curled in, a tremble, then the necks rise and fan outward with the jaws open
		-- (the roar of the Quadruped Summoned), settle.
		Summoned = { length = 2.0, loop = false, priority = "Action", keys = {
			{ t = 0, NeckL = { -18, -8, 0 }, Neck2L = { -16 }, HeadL = { -16 }, JawL = { 0 },
				NeckR = { -18, 8, 0 }, Neck2R = { -16 }, HeadR = { -16 }, JawR = { 0 } },
			{ t = 0.6, NeckL = { -17, -6, 0 }, HeadL = { -16, 5, 0 }, NeckR = { -17, 6, 0 }, HeadR = { -16, -5, 0 } },
			{ t = 0.95, NeckL = { 14, 10, 0 }, Neck2L = { 10 }, HeadL = { 12 }, JawL = { -34 },
				NeckR = { 14, -10, 0 }, Neck2R = { 10 }, HeadR = { 12 }, JawR = { -34 } },
			{ t = 1.37, NeckL = { 12, 6, 0 }, Neck2L = { 8 }, HeadL = { 12, -6, 0 }, JawL = { -30 },
				NeckR = { 12, -6, 0 }, Neck2R = { 8 }, HeadR = { 12, 6, 0 }, JawR = { -30 } },
			{ t = 1.62, NeckL = { 4, 2, 0 }, Neck2L = { 3 }, HeadL = { 4 }, JawL = { 0 },
				NeckR = { 4, -2, 0 }, Neck2R = { 3 }, HeadR = { 4 }, JawR = { 0 } },
			{ t = 2, NeckL = { 0 }, Neck2L = { 0 }, HeadL = { 0 }, JawL = { 0 }, NeckR = { 0 }, Neck2R = { 0 }, HeadR = { 0 }, JawR = { 0 } },
		} },
		-- Downed: thrown back by the blow, then both necks go limp and stay down (held on the last frame).
		Downed = { length = 0.8, loop = false, priority = "Action", keys = {
			{ t = 0, NeckL = { 0 }, Neck2L = { 0 }, HeadL = { 0 }, JawL = { 0 }, NeckR = { 0 }, Neck2R = { 0 }, HeadR = { 0 }, JawR = { 0 } },
			{ t = 0.1, NeckL = { 16 }, Neck2L = { 10 }, HeadL = { 12 }, JawL = { -28 },
				NeckR = { 16 }, Neck2R = { 10 }, HeadR = { 12 }, JawR = { -28 } },
			{ t = 0.4, NeckL = { -12 }, Neck2L = { -14 }, HeadL = { -8 }, JawL = { -15 },
				NeckR = { -12 }, Neck2R = { -14 }, HeadR = { -8 }, JawR = { -15 } },
			{ t = 0.65, NeckL = { -26, -6, 0 }, Neck2L = { -24 }, HeadL = { -14 }, JawL = { -22 },
				NeckR = { -22, 6, 0 }, Neck2R = { -20 }, HeadR = { -12 }, JawR = { -22 } },
			{ t = 0.8, NeckL = { -24, -6, 0 }, Neck2L = { -24 }, HeadL = { -14 }, JawL = { -22 },
				NeckR = { -20, 6, 0 }, Neck2R = { -20 }, HeadR = { -12 }, JawR = { -22 } },
		} },
	},
}
