-- Mantis (v1, 2026-11-27): Insect template. Bright green, long thin thorax, raised triangular head with big
-- yellow-green eyes, long abdomen with darker wing covers, two pairs of thin walking legs, and folded spiked
-- front arms as an extra mirrored bone (coxa forward, femur hanging down with spikes on its inner edge).
local arm = {
	{ "box", { 0.26, 0.26, 1.05 }, { 0.3, 1.46, -1.45 }, "base", rot = { 25, 0, 0 }, name = "coxa" },
	{ "box", { 0.24, 0.3, 1.15 }, { 0.3, 1.15, -2.10 }, "base", rot = { -70, 0, 0 }, name = "femur" },
	{ "box", { 0.18, 0.18, 0.42 }, { 0.3, 0.62, -2.12 }, "light", name = "hook" },
}
for _, p in { { 1.36, -1.87 }, { 1.11, -1.97 }, { 0.85, -2.06 } } do
	table.insert(arm, { "box", { 0.09, 0.36, 0.09 }, { 0.3, p[1], p[2] }, "light", rot = { -70, 0, 0 }, mat = "smooth" })
end
return {
	archetype = "Insect",
	name = "Mantis",
	scale = 0.9,
	palette = { base = "4CC72E", light = "A6E05A", wing = "2B8A2A", eye = "E2E86A", black = "141012", white = "F6F3EA" },
	body = { len = 2.0, w = 0.7, h = 0.6, float = 1.2 },
	head = { len = 0.6, w = 1.2, h = 0.8, up = 1.0, feelers = { len = 1.2, t = 0.08, lean = 65, splay = 25 } },
	abdomen = { len = 3.0, w = 1.0, h = 0.75, up = 0.2 },
	leg = { pairs = 2, up = 1.1, rise = 45, splay = 25, thick = 0.18, yaws = { 10, -35 }, at = { 0.6, 0.95 }, hip = 0.4 },
	add = {
		Head = {
			{ "box", { 0.45, 0.45, 0.25 }, on = "skull", face = "right", uv = { 0, 0.4 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.5, 0.5, 0.5 }, on = "skull", face = "bottom", uv = { 0, 0.2 }, sink = 0.27, rot = { 0, 0, 45 }, color = "base", name = "jaw" },
		},
		Abdomen = {
			{ "box", { 0.9, 2.4, 0.14 }, on = "abdomen", face = "top", uv = { 0, 0.15 }, sink = 0.07, color = "wing" },
			{ "box", { 0.08, 2.2, 0.1 }, on = "abdomen", face = "top", uv = { 0, 0.15 }, sink = 0.0, color = "base" },
		},
	},
	extraBones = {
		{ name = "Arm", parent = "Body", mirror = true, pivot = { 0.3, 1.25, -1.0 }, parts = arm },
	},
}
