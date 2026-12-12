-- Hartebeest (v1, 2026-11-27, Opus batch): Quadruped template with knees. Tall reddish brown antelope: high shoulder
-- block so the back slopes down to the rump, very long narrow face with a dark blaze, horns on a tall bony base that
-- bend out and then sharply back.
local head = {
	-- dark blaze down the long face, black nose
	{ "box", { 0.3, 0.9, 0.14 }, on = "skull", face = "front", uv = { 0, 0 }, sink = 0.07, color = "dark" },
	{ "box", { 0.36, 0.22, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
	-- eye on a pale patch, glint
	{ "box", { 0.3, 0.32, 0.12 }, on = "skull", face = "right", uv = { -0.3, 0.25 }, sink = 0.06, color = "pale", name = "ring", mirror = true },
	{ "box", { 0.2, 0.22, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- narrow ears out to the side
	{ "box", { 0.24, 0.3, 0.55 }, on = "skull", face = "right", uv = { -0.6, 0.55 }, sink = 0.1, rot = { 0, 0, 30 }, color = "base", name = "ear", mirror = true },
	{ "box", { 0.14, 0.2, 0.12 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.06, color = "pale", mirror = true },
	-- tall bony horn base on the crown
	{ "box", { 0.5, 0.42, 0.6 }, on = "skull", face = "top", uv = { 0, -0.35 }, sink = 0.1, color = "base", name = "pedicle" },
	-- horns: out, then bend sharply back
	{ "box", { 0.2, 0.2, 0.36 }, on = "pedicle", face = "top", uv = { 0.5, 0 }, sink = 0.08, rot = { 0, 0, -35 }, color = "horn", mat = "smooth", name = "hornA", mirror = true },
	{ "box", { 0.24, 0.24, 0.16 }, on = "hornA", face = "top", uv = { 0, 0 }, sink = 0.02, color = "ridge", mat = "smooth", name = "hornB", mirror = true },
	{ "box", { 0.17, 0.17, 0.42 }, on = "hornB", face = "top", uv = { 0, 0 }, sink = 0.02, rot = { -75, 0, 0 }, color = "horn", mat = "smooth", mirror = true },
}

return {
	archetype = "Quadruped",
	name = "Hartebeest",
	scale = 0.85,
	palette = { base = "6E3820", dark = "2E1A10", pale = "C8A07A", horn = "1E1814", ridge = "403028", black = "100C0A", white = "F6F0E4", hoof = "1E1814" },
	body = { len = 3.4, w = 1.5, h = 1.6 },
	leg = { len = 2.6, thick = 0.46, knee = true, hoofH = 0.3, hind = { thick = 1.1, depth = 1.3, lean = 8 } },
	neck = { len = 1.6, w = 0.8, d = 0.95, angle = 35, at = 0.3 },
	head = { w = 0.8, h = 0.85, len = 1.5, pitch = 30, up = 0.25, fwd = 0.3, muzzle = { w = 0.6, h = 0.55, len = 0.7, v = -0.2, sink = 0.3 } },
	tail = { len = 0.7, thick = 0.18, angle = 15, at = 0.3, color = "dark" },
	add = {
		Body = {
			-- high shoulders: stacked blocks over the front half so the back slopes down to the rump
			{ "box", { 1.3, 1.3, 0.9 }, on = "body", face = "top", uv = { 0, 0.6 }, sink = 0.1, color = "base", name = "shoulder" },
			{ "box", { 1.2, 1.0, 0.5 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.12, color = "base" },
			-- pale rump and belly
			{ "box", { 0.9, 1.0, 0.14 }, on = "body", face = "back", uv = { 0, 0 }, sink = 0.07, color = "pale" },
			{ "box", { 1.0, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
		},
		Head = head,
	},
}
