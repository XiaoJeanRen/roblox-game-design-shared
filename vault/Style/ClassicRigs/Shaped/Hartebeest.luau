-- Hartebeest (shaped, 2026-11-28 rollout): Animals/Hartebeest.luau with the shaping pass. Quadruped template.
-- Reads as itself by: high withers so the back slopes steeply down to the rump; a very long narrow face with a dark
-- blaze; horns on a tall bony pedicle on the crown that go up and out, then bend sharply BACK (a bracket shape);
-- reddish-brown coat with a pale rump.
-- Joints and ends: long thin legs, front nearly straight, hind Z (stifle forward, hock back), small dark sloped
-- hooves; neck rising steeply, tapering; head pitched well nose-down, muzzle narrowing to a black nose; narrow
-- pointed ears out to the sides; short dark tail in two pieces.
local head = {
	-- dark blaze down the long face, black nose
	{ "box", { 0.3, 0.95, 0.18 }, on = "skull", face = "front", uv = { 0, 0 }, sink = 0.07, color = "dark" },
	{ "box", { 0.34, 0.22, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.25 }, sink = 0.06, color = "black", mat = "smooth" },
	-- eye on a pale patch, glint
	{ "box", { 0.32, 0.34, 0.18 }, on = "skull", face = "right", uv = { -0.3, 0.25 }, sink = 0.07, color = "pale", name = "ring", mirror = true },
	{ "box", { 0.2, 0.22, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.08 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- narrow pointed ears out to the side
	{ "box", { 0.3, 0.32, 0.6 }, on = "skull", face = "right", uv = { -0.6, 0.55 }, sink = 0.1, rot = { 0, 0, 30 }, color = "base", name = "ear", mirror = true,
		taper = { 0.45, 0.45, axis = "x" } },
	{ "box", { 0.16, 0.2, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.08, color = "pale", mirror = true },
	-- tall bony pedicle on the crown, narrowing upward
	{ "box", { 0.52, 0.44, 0.62 }, on = "skull", face = "top", uv = { 0, -0.35 }, sink = 0.1, color = "base", name = "pedicle", taper = { 0.8, 0.85, axis = "y" } },
	-- horns: up and out, a ridged knee, then bent sharply back to a point
	{ "box", { 0.26, 0.26, 0.5 }, on = "pedicle", face = "top", uv = { 0.45, 0 }, sink = 0.12, rot = { 0, 0, -35 }, color = "horn", mat = "smooth", name = "hornA", mirror = true },
	{ "box", { 0.3, 0.3, 0.18 }, on = "hornA", face = "top", uv = { 0, 0 }, sink = 0.02, color = "ridge", mat = "smooth", name = "hornB", mirror = true },
	{ "box", { 0.22, 0.22, 0.62 }, on = "hornB", face = "top", uv = { 0, 0 }, sink = 0.02, rot = { 75, 0, 0 }, color = "horn", mat = "smooth", mirror = true,
		taper = { 0.35, 0.35, axis = "y" } },
}

return {
	archetype = "Quadruped",
	name = "Hartebeest",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "8A4626", dark = "2E1A10", pale = "C8A07A", horn = "1E1814", ridge = "403028", black = "100C0A", white = "F6F0E4", hoof = "1E1814" },
	body = { len = 3.4, w = 1.5, h = 1.6, chest = true, tuck = 0.78 },
	leg = { len = 2.6, thick = 0.48, depth = 0.55, hoofH = 0.3, knee = true, kneeAt = 0.55, out = 0.1, inset = 0.3,
		shape = { taper = 0.5, flare = 1.5, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.75, hoofSlope = 0.65 },
		hind = { thick = 1.08, depth = 1.05, lean = 12, hock = 16 } },
	neck = { len = 1.7, w = 0.8, d = 0.95, angle = 28, at = 0.4, inset = 0.03, taper = 0.78 },
	head = { w = 0.82, h = 0.85, len = 1.6, pitch = 32, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.62, h = 0.55, len = 0.7, v = -0.2, sink = 0.3, taper = { 0.8, { 1, 0.8 } } } },
	tail = { len = 0.8, thick = 0.2, angle = 18, at = 0.3, segments = 2, curve = -5, taper = 0.75, color = "dark", tuft = { thick = 0.28, len = 0.3, color = "black" } },
	add = {
		Body = {
			-- high withers: a tall mound over the shoulders and a lower one behind it, so the back steps down to the rump
			{ "box", { 1.36, 1.3, 0.95 }, on = "body", face = "top", uv = { 0, 0.58 }, sink = 0.12, color = "base", taper = { 0.8, 0.6, axis = "y" }, bevel = 0.12 },
			{ "box", { 1.3, 1.3, 0.55 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.12, color = "base", taper = { 0.85, 0.7, axis = "y" }, bevel = 0.12 },
			-- pale rump and belly (belly kept forward: it rises toward the rear)
			{ "box", { 0.9, 0.9, 0.14 }, on = "body", face = "back", uv = { 0, 0.2 }, sink = 0.07, color = "pale" },
			{ "box", { 0.9, 1.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.07, color = "pale" },
		},
		Head = head,
	},
}
