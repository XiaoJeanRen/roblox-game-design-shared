-- Gannet (v1, 2026-11-27): Flyer template. Large white seabird, pale yellow head, long grey-blue dagger beak with a
-- black face line, long narrow wings (long tip bones) with black ends wrapped round the tips, pointed tail (a
-- diamond plate on the tail's back face).
local tip = {
	{ "box", { 1.3, 0.21, 0.88 }, { 0.98, 0, 0 }, "black", rel = "wingtip", name = "blackend" },
}
return {
	archetype = "Flyer",
	name = "Gannet",
	scale = 0.9,
	palette = { base = "F4F2EC", yellow = "E6CF84", black = "18181C", beak = "8E98A2", eye = "BFD4E0" },
	body = { len = 3.0, w = 1.6, h = 1.5, float = 3.2 },
	head = { len = 1.2, w = 1.3, h = 1.2, up = 0.3, color = "yellow", beak = { len = 1.6, w = 0.36, h = 0.34, v = -0.2, color = "beak" } },
	wing = { span = 3.2, chord = 1.1, t = 0.18, at = 0.35, v = 0.3, tip = { span = 2.8, chord = 0.8, back = 0.3, color = "base" } },
	tail = { len = 1.0, w = 0.8, t = 0.22, up = 0.1 },
	feet = { len = 0.5, t = 0.18, color = "black", at = 0.75 },
	add = {
		Head = {
			{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "front", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
		},
		Tail = {
			{ "box", { 0.6, 0.6, 0.16 }, on = "tail", face = "back", uv = { 0, 0 }, sink = 0.3, rot = { 0, 0, 45 }, color = "base", name = "point" },
		},
		WingTip = tip,
	},
}
