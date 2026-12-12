-- Swift (v1, 2026-11-27): Flyer template, common swift. Small sooty-brown bird with very long narrow sickle wings
-- (thin main bone, long tip bone swept far back and narrowing to a point), small pale throat patch, tiny black beak,
-- pale eye patches with dark eyes, short forked tail = a short stub with two short splayed prongs.
return {
	archetype = "Flyer",
	name = "Swift",
	scale = 0.65,
	palette = { base = "2A2522", dark = "171412", belly = "4A403A", throat = "A49A8E", black = "101010", pale = "8C847A", white = "F2EFEA" },
	body = { len = 1.9, w = 1.2, h = 1.1, float = 3.2, belly = { color = "belly", h = 0.4 } },
	head = { len = 1.0, w = 1.1, h = 1.0, up = 0.15, beak = { len = 0.22, w = 0.26, h = 0.16, v = 0.05, color = "black" } },
	wing = { span = 2.4, chord = 0.8, t = 0.14, at = 0.35, v = 0.4, back = 0.15, tip = { span = 3.0, chord = 0.55, back = 0.35, color = "dark" } },
	tail = { len = 0.5, w = 0.6, t = 0.16, up = 0.1 },
	feet = { len = 0.22, t = 0.1, color = "dark", at = 0.7 },
	add = {
		Head = {
			{ "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.35 }, color = "pale", mat = "smooth", name = "patch", mirror = true },
			{ "box", { 0.22, 0.22, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { 0.35, 0.35 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.5, 0.24, 0.14 }, on = "skull", face = "front", uv = { 0, -0.62 }, sink = 0.07, color = "throat", name = "throat" },
		},
		WingTip = {
			-- sickle point: a thin narrow end swept further back
			{ "box", { 0.9, 0.1, 0.3 }, { 1.6, 0, 0.12 }, "dark", rel = "wingtip" },
		},
		Tail = {
			{ "box", { 0.14, 0.12, 0.8 }, on = "tail", face = "back", uv = { 0.45, 0 }, sink = 0.2, rot = { 0, 22, 0 }, color = "base", name = "prong", mirror = true },
		},
	},
}
