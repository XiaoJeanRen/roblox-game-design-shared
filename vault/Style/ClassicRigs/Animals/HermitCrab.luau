-- HermitCrab (v1, 2026-11-27): Insect template. Small orange crab front body with eyes on stalks and thin feelers,
-- three leg pairs, and a tall spiral sea shell on its back: the template abdomen is the shell's body whorl (with a
-- cream lip round the opening) and five stepped tiers wind upward, alternating brown and cream. Unequal pincers:
-- no template `claw`; instead two unmirrored extraBones named ClawR (big) and ClawL (small), so InsectAnims still
-- moves them.
local cy = 0.9
return {
	archetype = "Insect",
	name = "HermitCrab",
	scale = 0.85,
	palette = { base = "E0601E", light = "F4A15A", shell = "B88A55", brown = "7A4724", cream = "D8BC86", tip = "4A2614", black = "141012", white = "F6F3EA" },
	body = { len = 1.3, w = 1.5, h = 0.8, float = 0.5 },
	abdomen = { len = 2.0, w = 1.8, h = 1.4, up = 0.25, color = "shell" },
	leg = { pairs = 3, up = 0.7, rise = 35, splay = 30, thick = 0.28, yaws = { 30, 5, -20 }, at = { 0.15, 0.5, 0.85 }, hip = 0.4, lowerColor = "light" },
	add = {
		Body = {
			{ "box", { 0.14, 0.14, 0.55 }, on = "body", face = "top", uv = { 0.28, 0.75 }, sink = 0.1, color = "base", name = "stalk", mirror = true },
			{ "box", { 0.28, 0.28, 0.28 }, on = "stalk", face = "top", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.07, 0.07, 1.3 }, on = "body", face = "front", uv = { 0.15, 0.6 }, sink = 0.45, color = "light", rot = { 30, 0, 0 }, mirror = true },
			{ "box", { 1.1, 0.14, 0.14 }, on = "body", face = "top", uv = { 0, -0.2 }, sink = 0.07, color = "light" },
		},
		Abdomen = {
			{ "box", { 1.9, 1.5, 0.3 }, { 0, 0, -0.95 }, "cream", rel = "abdomen" },
			{ "box", { 1.5, 0.8, 1.7 }, { 0.1, 0.9, 0.1 }, "brown", rel = "abdomen" },
			{ "box", { 1.2, 0.7, 1.35 }, { -0.08, 1.55, 0.3 }, "cream", rel = "abdomen" },
			{ "box", { 0.95, 0.6, 1.05 }, { 0.1, 2.1, 0.4 }, "brown", rel = "abdomen" },
			{ "box", { 0.7, 0.5, 0.75 }, { -0.05, 2.55, 0.45 }, "cream", rel = "abdomen" },
			{ "box", { 0.45, 0.45, 0.45 }, { 0.06, 2.95, 0.5 }, "brown", rel = "abdomen", name = "apex" },
			{ "box", { 0.2, 0.2, 0.25 }, on = "apex", face = "top", uv = { 0, 0 }, sink = 0.05, color = "tip" },
		},
	},
	extraBones = {
		{ name = "ClawR", parent = "Body", pivot = { 0.6, cy, -0.5 }, parts = {
			{ "box", { 0.4, 0.4, 0.8 }, { 0.72, 0.85, -0.9 }, "base", name = "arm" },
			{ "box", { 0.75, 0.65, 1.1 }, { 0.8, 0.75, -1.65 }, "base", name = "claw" },
			{ "box", { 0.5, 0.26, 0.7 }, { 0.8, 0.88, -2.45 }, "tip", mat = "smooth" },
			{ "box", { 0.4, 0.22, 0.55 }, { 0.8, 0.55, -2.4 }, "tip", mat = "smooth" },
			{ "box", { 0.3, 0.14, 0.3 }, on = "claw", face = "top", uv = { 0, 0.2 }, sink = 0.07, color = "light" },
		} },
		{ name = "ClawL", parent = "Body", pivot = { -0.6, cy, -0.5 }, parts = {
			{ "box", { 0.28, 0.28, 0.6 }, { -0.68, 0.85, -0.85 }, "base", name = "arm" },
			{ "box", { 0.4, 0.36, 0.6 }, { -0.72, 0.8, -1.35 }, "base", name = "claw" },
			{ "box", { 0.26, 0.15, 0.4 }, { -0.72, 0.88, -1.75 }, "tip", mat = "smooth" },
		} },
	},
}
