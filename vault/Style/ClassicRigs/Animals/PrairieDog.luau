-- PrairieDog (v1, 2026-11-27): Hopper template, from a description. Sits bolt upright like a sentinel: a chunky
-- tan body standing almost vertical, a pale belly, tiny ears, dark eyes, small paws held up at the chest (thin
-- template arms to the ground plus raised paw boxes on the chest), and a short tail with a black tip.
return {
	archetype = "Hopper",
	name = "PrairieDog",
	scale = 0.62,
	palette = { base = "A87C4C", belly = "D6B884", dark = "6A4A2C", tip = "141210", nose = "2E2018", white = "FFFFFF", black = "101214" },
	body = { len = 3.2, w = 2.3, h = 2.2, pitch = 68, clear = 0.2 },
	neck = { len = 0.6, w = 1.6, d = 1.5, angle = 8 },
	head = { w = 1.8, h = 1.4, len = 1.5, up = 0.2, fwd = 0.25, muzzle = { w = 0.95, h = 0.6, len = 0.4, v = -0.3, color = "belly" } },
	ear = { len = 0.3, w = 0.4, t = 0.18, uv = { 0.85, -0.3 }, color = "dark", rot = { 0, 0, 30 } },
	arm = { thick = 0.22, lean = 12, splay = 3, foot = { len = 0.35, h = 0.16, color = "dark" } },
	leg = { angle = 20, thigh = { len = 1.6, w = 0.85, h = 1.1 }, shin = 0.45, ankleBack = 0.35,
		foot = { len = 1.2, w = 0.55, h = 0.24, out = 0.15, color = "dark" } },
	tail = { len = 1.0, w = 0.36, t = 0.36, angle = 80 },
	add = {
		Head = {
			{ "box", { 0.38, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.34, 0.2, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, color = "nose", mat = "smooth" },
		},
		Body = {
			-- pale belly on the forward-facing (bottom) face of the upright body
			{ "box", { 1.4, 2.4, 0.16 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "belly", name = "belly" },
			-- small paws held up at the chest
			{ "box", { 0.42, 0.34, 0.45 }, on = "belly", face = "bottom", uv = { 0.45, 0.62 }, sink = 0.05, color = "dark", mirror = true },
			-- chunky hips
			{ "box", { 2.6, 1.4, 1.5 }, rel = "body", at = { 0, 0, 0.85 }, color = "base" },
		},
		Tail = {
			{ "box", { 0.46, 0.5, 0.46 }, rel = "tail", at = { 0, -0.35, 0 }, color = "tip" },
		},
	},
}
