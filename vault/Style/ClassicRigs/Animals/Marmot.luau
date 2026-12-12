-- Marmot (v1, 2026-11-27): Hopper template, from a description. Big heavy ground squirrel: long fat low body,
-- grey-brown back, orange-buff belly, small round ears, dark brown face with a pale nose band, short bushy dark tail.
return {
	archetype = "Hopper",
	name = "Marmot",
	scale = 0.8,
	palette = { base = "5E5246", belly = "B8743C", dark = "2E2620", pale = "CFC3B0", nose = "1A1614", black = "101214", white = "FFFFFF", claw = "3A3028" },
	body = { len = 3.6, w = 2.9, h = 2.3, pitch = 8 },
	neck = { len = 0.5, w = 2.1, d = 1.9, angle = 15 },
	head = { w = 2.2, h = 1.7, len = 1.8, up = 0.2, fwd = 0.2, muzzle = { w = 1.1, h = 0.7, len = 0.5, v = -0.35 } },
	ear = { len = 0.5, w = 0.55, t = 0.2, uv = { 0.7, -0.4 }, inner = "dark", rot = { -6, 0, 0 } },
	arm = { thick = 0.55, lean = 6, splay = 4, foot = { len = 0.55, h = 0.22, color = "dark" } },
	leg = { angle = 16, thigh = { len = 1.4, w = 0.95, h = 1.2 }, shin = 0.5, foot = { len = 1.0, w = 0.65, h = 0.26, color = "dark" } },
	tail = { len = 1.3, w = 0.95, t = 0.75, angle = 125, color = "dark" },
	add = {
		Head = {
			-- dark face mask with pale eye patches and a pale nose band
			{ "box", { 1.7, 1.0, 0.14 }, on = "skull", face = "front", uv = { 0, 0.15 }, sink = 0.07, color = "dark", name = "mask" },
			{ "box", { 0.42, 0.42, 0.1 }, on = "mask", face = "front", uv = { 0.5, 0.2 }, sink = 0.04, color = "pale", name = "patch", mirror = true },
			{ "box", { 0.28, 0.3, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.9, 0.25, 0.12 }, on = "muzzle", face = "top", uv = { 0, -0.2 }, sink = 0.06, color = "pale" },
			{ "box", { 0.4, 0.26, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, color = "nose", mat = "smooth" },
		},
		Body = {
			{ "box", { 2.0, 2.8, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" },
		},
		Tail = {
			{ "box", { 1.15, 0.7, 0.9 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "dark", name = "tuft" },
		},
	},
}
