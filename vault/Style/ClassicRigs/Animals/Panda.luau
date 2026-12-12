-- Panda (v1, 2026-11-27, Opus batch): Quadruped template. Round giant panda: wide barrel body, short thick black
-- legs, black band over the shoulders, big round white head with black ears and slanted black eye patches, small
-- white muzzle with a black nose, stubby white tail.
local band = {
	-- shoulder band: over the top and down both sides behind the front legs
	{ "box", { 2.6, 1.3, 0.14 }, on = "body", face = "top", uv = { 0, 0.45 }, sink = 0.07, color = "black" },
	{ "box", { 1.3, 2.3, 0.14 }, on = "body", face = "right", uv = { 0.45, 0.02 }, sink = 0.07, color = "black", mirror = true },
}

return {
	archetype = "Quadruped",
	name = "Panda",
	scale = 0.95,
	palette = { base = "F4F2EC", black = "1B1A1F", white = "FFFFFF", grey = "9A948A" },
	body = { len = 3.8, w = 2.8, h = 2.6 },
	leg = { len = 1.4, thick = 1.2, depth = 1.3, hoofH = 0.4, color = "black" },
	neck = { len = 1.2, w = 2.0, d = 1.8, angle = 50, at = 0.2 },
	head = { w = 2.3, h = 2.0, len = 1.8, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 1.1, h = 0.75, len = 0.6, v = -0.45, sink = 0.3 } },
	tail = { len = 0.5, thick = 0.5, angle = 110, at = 0.3 },
	add = {
		Body = band,
		Head = {
			{ "box", { 0.5, 0.32, 0.18 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.3, 0.07, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, color = "black", mat = "smooth" },
			-- slanted eye patches, a small white eye with a black pupil on each
			{ "box", { 0.62, 0.8, 0.12 }, on = "skull", face = "front", uv = { 0.45, 0.15 }, sink = 0.05, rot = { 0, 0, -25 }, color = "black", mat = "smooth", name = "patch", mirror = true },
			{ "box", { 0.24, 0.24, 0.1 }, on = "patch", face = "front", uv = { 0, 0.25 }, sink = 0.04, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.16, 0.18, 0.09 }, on = "eye", face = "front", uv = { -0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- round black ears
			{ "box", { 0.7, 0.55, 0.45 }, on = "skull", face = "top", uv = { 0.62, -0.1 }, sink = 0.1, color = "black", mirror = true },
		},
	},
}
