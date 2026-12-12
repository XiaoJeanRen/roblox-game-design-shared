-- Squirrel (v1, 2026-11-27): Hopper template, from a description. Sits more upright than the rabbit, small ears,
-- big raised tail with a pale tip, pale belly and muzzle.
return {
	archetype = "Hopper",
	name = "Squirrel",
	scale = 0.6,
	palette = { base = "C8752F", belly = "F3E2C4", dark = "8A4A1C", white = "FFFFFF", black = "14161C" },
	body = { len = 2.6, w = 1.8, h = 2.0, pitch = 38 },
	neck = { len = 0.8, w = 1.4, d = 1.4, angle = 20 },
	head = { w = 1.8, h = 1.6, len = 1.8, up = 0.4, fwd = 0.25, muzzle = { w = 0.9, h = 0.6, len = 0.5, v = -0.35, color = "belly" } },
	ear = { len = 0.6, w = 0.5, t = 0.25, uv = { 0.6, -0.5 }, inner = "dark" },
	arm = { thick = 0.45, lean = 8, splay = 3, foot = { len = 0.6, h = 0.25, color = "dark" } },
	leg = { angle = 30, thigh = { len = 1.6, w = 0.7, h = 1.3 }, shin = 0.45, foot = { len = 1.5, w = 0.6, h = 0.35, color = "dark" } },
	tail = { len = 3.2, w = 1.3, t = 1.1, angle = 165 },
	add = {
		Head = {
			{ "box", { 0.36, 0.4, 0.08 }, on = "skull", face = "right", uv = { 0.25, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.28, 0.2, 0.08 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "black", mat = "smooth" },
		},
		Body = {
			{ "box", { 1.1, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "belly" },
		},
		Tail = {
			{ "box", { 1.36, 1.16, 0.9 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.45, color = "belly" },
			{ "box", { 0.3, 2.2, 0.14 }, on = "tail", face = "back", uv = { 0, -0.1 }, sink = 0.07, color = "dark" },
		},
	},
}
