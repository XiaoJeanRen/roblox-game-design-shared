-- Albatross (v1, 2026-11-27): Flyer template. White body and head with a dark brow smudge over the eye, a dark
-- back saddle, very long narrow straight dark wings (root plate + tip bone, about 12 studs across) with a white
-- underside panel, long pale-pink bill with a darker hooked tip, short white tail with a dark end, pink feet.
return {
	archetype = "Flyer",
	name = "Albatross",
	scale = 1.0,
	palette = { base = "F4F2EC", dark = "3A332C", pink = "EDB8A2", hook = "B9785E", black = "1A1A1C" },
	body = { len = 3.0, w = 1.6, h = 1.4, float = 3.2 },
	head = { len = 1.2, w = 1.2, h = 1.1, up = 0.3, beak = { len = 1.5, w = 0.38, h = 0.36, v = -0.15, color = "pink" } },
	wing = { span = 2.8, chord = 1.3, t = 0.22, at = 0.35, v = 0.3, color = "dark", tip = { span = 2.9, chord = 1.0, back = 0.25, color = "dark" } },
	tail = { len = 0.8, w = 1.1, t = 0.25, up = 0.15 },
	feet = { len = 0.5, t = 0.2, color = "pink", at = 0.8 },
	add = {
		Body = {
			{ "box", { 1.2, 1.4, 0.14 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.07, color = "dark" },
		},
		Head = {
			{ "box", { 0.24, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "base", mat = "smooth", mirror = true },
			{ "box", { 0.4, 0.14, 0.14 }, on = "skull", face = "front", uv = { 0.58, 0.68 }, sink = 0.07, color = "dark", mirror = true },
			-- hooked bill tip: a darker cap on the front and a droop under it
			{ "box", { 0.42, 0.42, 0.18 }, on = "beak", face = "front", uv = { 0, 0 }, sink = 0.05, color = "hook", mat = "smooth", name = "hook" },
			{ "box", { 0.3, 0.22, 0.26 }, on = "hook", face = "bottom", uv = { 0, 0.2 }, sink = 0.08, color = "hook", mat = "smooth" },
		},
		Wing = {
			{ "box", { 2.3, 0.9, 0.1 }, on = "wing", face = "bottom", uv = { 0.05, 0 }, sink = 0.05, color = "base" },
		},
		Tail = {
			{ "box", { 1.18, 0.33, 0.25 }, { 0, 0, 0.32 }, "dark", rel = "tail" },
		},
	},
}
