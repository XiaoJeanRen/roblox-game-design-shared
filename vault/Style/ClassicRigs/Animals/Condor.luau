-- Condor (v1, 2026-11-27): Flyer template, Andean condor. Big black body, huge broad black wings (root plate + tip
-- bone) with a white panel on the upper wing, long separate "finger" feathers fanned at each wing end (a loop), bare
-- pink-orange head with a dark comb, pale hooked beak, fluffy white neck ruff on the body front, short black tail.
local tip = {
	{ "box", { 1.1, 0.75, 0.1 }, on = "wingtip", face = "top", uv = { -0.35, -0.35 }, sink = 0.05, color = "white" },
}
-- fingers: separate long primaries fanned out past the tip end, front ones forward, back ones swept back
for i, f in { { z = -0.66, a = 14, len = 1.0 }, { z = -0.22, a = 4, len = 1.15 }, { z = 0.22, a = -6, len = 1.05 }, { z = 0.66, a = -16, len = 0.9 } } do
	table.insert(tip, { "box", { f.len, 0.12, 0.26 }, { 0.95 + f.len / 2 - 0.15, 0, f.z }, "base", rel = "wingtip", rot = { 0, f.a, 0 } })
end

return {
	archetype = "Flyer",
	name = "Condor",
	scale = 1.0,
	palette = { base = "1E1B1B", white = "F2EFE6", skin = "E88E6C", comb = "B8503A", beak = "D8CCAE", black = "121012" },
	body = { len = 3.2, w = 1.9, h = 1.6, float = 3.4 },
	head = { len = 1.0, w = 1.1, h = 1.0, up = 0.3, color = "skin", beak = { len = 0.55, w = 0.4, h = 0.42, v = -0.05, color = "beak" } },
	wing = { span = 2.3, chord = 2.2, t = 0.24, at = 0.4, v = 0.3, color = "base", tip = { span = 1.9, chord = 1.8, back = 0.15, color = "base" } },
	tail = { len = 1.0, w = 1.3, t = 0.25, up = 0.15 },
	feet = { len = 0.55, t = 0.22, color = "beak", at = 0.8 },
	add = {
		Body = {
			-- white ruff round the neck: a collar on the body front plus a fluffy lower lobe
			{ "box", { 1.6, 1.15, 0.36 }, on = "body", face = "front", uv = { 0, 0.15 }, sink = 0.1, color = "white", name = "ruff" },
			{ "box", { 1.2, 0.45, 0.3 }, on = "ruff", face = "bottom", uv = { 0, 0.1 }, sink = 0.12, color = "white" },
			{ "box", { 0.5, 0.3, 0.24 }, on = "ruff", face = "top", uv = { 0.55, -0.2 }, sink = 0.1, color = "white", mirror = true },
		},
		Head = {
			{ "box", { 0.22, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { 0.35, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- dark comb on the crown, running forward onto the beak root
			{ "box", { 0.24, 0.7, 0.3 }, on = "skull", face = "top", uv = { 0, 0.2 }, sink = 0.08, color = "comb", mat = "smooth" },
			-- hooked tip under the beak front
			{ "box", { 0.3, 0.22, 0.24 }, on = "beak", face = "bottom", uv = { 0, 0.6 }, sink = 0.08, color = "beak", mat = "smooth" },
		},
		Wing = {
			{ "box", { 2.0, 1.0, 0.1 }, on = "wing", face = "top", uv = { 0.05, -0.4 }, sink = 0.05, color = "white" },
		},
		WingTip = tip,
	},
}
