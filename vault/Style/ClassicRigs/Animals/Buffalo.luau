-- Buffalo (v1, 2026-11-27, Opus batch): Quadruped template, no knees. Cape buffalo: massive black-grey barrel
-- body on short thick legs, low wide head on a short neck, a heavy horn boss across the forehead with very wide
-- horns that sweep out and down to the sides then turn up at the tips, drooping ears under the horns, grey
-- muzzle, white-ringed eyes so they read on the dark face, thin tail with a tuft.
local head = {
	-- grey muzzle with dark nostrils
	{ "box", { 0.26, 0.22, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.25 }, color = "black", mat = "smooth", mirror = true },
	-- eyes: white ring, dark pupil
	{ "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.1 }, color = "white", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.24, 0.28, 0.09 }, on = "eye", face = "front", uv = { -0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- drooping ears below the horns
	{ "box", { 0.75, 0.32, 0.85 }, on = "skull", face = "right", uv = { -0.3, -0.15 }, sink = 0.1, rot = { 0, 0, -40 }, color = "base", name = "ear", mirror = true },
	{ "box", { 0.45, 0.14, 0.4 }, on = "ear", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "muzzle", mirror = true },
	-- horn boss across the forehead
	{ "box", { 1.8, 0.85, 0.45 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.1, color = "horn", mat = "smooth", name = "boss" },
	-- horns: out and down, out, then up
	{ "box", { 0.62, 0.55, 1.0 }, on = "boss", face = "right", uv = { 0, 0 }, sink = 0.15, rot = { 0, 0, -18 }, color = "horn", mat = "smooth", name = "horn1", mirror = true },
	{ "box", { 0.48, 0.45, 0.7 }, on = "horn1", face = "right", uv = { 0, -0.1 }, sink = 0.12, rot = { 0, 0, 10 }, color = "horn", mat = "smooth", name = "horn2", mirror = true },
	{ "box", { 0.36, 0.36, 0.75 }, on = "horn2", face = "top", uv = { 0.55, 0 }, sink = 0.1, rot = { 0, 0, -12 }, color = "horn", mat = "smooth", name = "horn3", mirror = true },
	{ "box", { 0.22, 0.22, 0.35 }, on = "horn3", face = "top", uv = { 0, 0 }, sink = 0.05, color = "horn", mat = "smooth", mirror = true },
}

return {
	archetype = "Quadruped",
	name = "Buffalo",
	scale = 1.0,
	palette = { base = "1E1B19", muzzle = "4A423A", horn = "5E5244", black = "0E0B09", white = "F2ECE0", hoof = "141110" },
	body = { len = 5.0, w = 3.0, h = 2.7 },
	leg = { len = 1.5, thick = 1.05, depth = 1.1, hoofH = 0.4, out = 0.05, hind = { thick = 1.0, depth = 1.0, lean = 0 } },
	neck = { len = 1.2, w = 2.2, d = 2.0, angle = 78, at = 0.05 },
	head = { w = 2.0, h = 1.8, len = 1.6, pitch = 20, up = 0.15, fwd = 0.35, muzzle = { w = 1.5, h = 1.0, len = 0.7, v = -0.35, sink = 0.3, color = "muzzle" } },
	tail = { len = 1.5, thick = 0.26, angle = 12, at = 0.3, tuft = { thick = 0.42, len = 0.5, color = "black" } },
	add = {
		Body = {
			-- heavy shoulders
			{ "box", { 2.6, 1.6, 0.4 }, on = "body", face = "top", uv = { 0, 0.45 }, sink = 0.1, color = "base" },
		},
		Head = head,
	},
}
