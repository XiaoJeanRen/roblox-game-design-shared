-- Frog (v2, 2026-11-27): Hopper template, after classic-animal-ref-01 / 02. (v1 was a hand-written full spec.)
-- Wide flat head with eye bumps on top, pale chin slab, dark mouth line, tilted body, thin front legs with white
-- toes, big folded hind legs.
return {
	archetype = "Hopper",
	name = "Frog",
	palette = { base = "34C759", dark = "239A43", belly = "CDEFC6", chin = "E6F6E2", white = "F4FAF6", black = "101214" },
	body = { len = 3.2, w = 3.0, h = 2.4, pitch = 25 },
	neck = { len = 1.0, w = 2.6, d = 2.4, angle = 20 },
	head = { w = 4.8, h = 2.2, len = 3.6, up = 0.35, fwd = 0 },
	arm = { thick = 0.75, x = 1.2, lean = 12, splay = 6, foot = { len = 1.1, w = 1.0, h = 0.3, color = "white" }, toes = { n = 3, color = "white" } },
	leg = { angle = 30, thigh = { len = 2.6, w = 1.1, h = 1.9 }, foot = { len = 2.2, w = 0.9, h = 0.5 }, toes = { n = 3, len = 0.5, color = "white" } },
	add = {
		Body = {
			{ "box", { 1.6, 1.7, 0.24 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "belly" },
			{ "box", { 0.7, 0.6, 0.14 }, on = "body", face = "top", uv = { 0.3, -0.3 }, sink = 0.07, color = "dark" },
		},
		Head = {
			{ "box", { 5.1, 3.9, 0.4 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "chin" },
			{ "box", { 4.86, 0.12, 3.66 }, { 0, -0.25, 0 }, "dark", rel = "skull" },
			-- eye bumps: cylinders lying front to back, half sunk into the top of the head
			{ "cyl", { 1.5, 1.5 }, on = "skull", face = "top", uv = { 0.54, 0.55 }, axis = "z", sink = 0.75, color = "base", name = "bump", mirror = true },
			{ "box", { 0.9, 0.8, 0.12 }, { 0, 0.15, -0.77 }, "white", mat = "smooth", rel = "bump", name = "eye", mirror = true },
			{ "box", { 0.5, 0.52, 0.1 }, on = "eye", face = "front", uv = { -0.3, -0.2 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.17, 0.17, 0.08 }, on = "pupil", face = "front", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.7, 0.5, 0.12 }, on = "skull", face = "top", uv = { 0.05, -0.25 }, sink = 0.06, color = "dark" },
			{ "box", { 0.4, 0.4, 0.12 }, on = "skull", face = "top", uv = { -0.4, -0.6 }, sink = 0.06, color = "dark" },
			{ "box", { 0.6, 0.4, 0.12 }, on = "skull", face = "right", uv = { -0.3, 0.45 }, sink = 0.06, color = "dark", mirror = true },
		},
		LegB = {
			{ "box", { 0.7, 0.6, 0.14 }, on = "thigh", face = "right", uv = { -0.2, 0.2 }, sink = 0.07, color = "dark" },
		},
	},
}
