-- Giraffe (spike v1, 2026-11-26), quadruped archetype with a long neck and tall legs. Front = -Z, +X = right.
return {
	name = "Giraffe",
	material = "studs",
	palette = { base = "F5CF55", patch = "B8671F", dark = "5A3A1E", muzzle = "F8E7B0", white = "FFFFFF", black = "14161C" },
	bones = {
		{ name = "Body", pivot = { 0, 5.0, 0 }, parts = {
			{ "box", { 2.2, 2.2, 3.8 }, { 0, 5.0, 0 }, "base" },
			{ "box", { 0.14, 0.9, 1.0 }, { 1.1, 5.3, -0.8 }, "patch", mirror = true },
			{ "box", { 0.14, 0.7, 0.8 }, { 1.1, 4.6, 0.7 }, "patch", mirror = true },
			{ "box", { 0.9, 0.14, 0.9 }, { -0.3, 6.1, 0.4 }, "patch" },
		} },
		{ name = "Neck", parent = "Body", pivot = { 0, 5.8, -1.5 }, parts = {
			{ "box", { 1.1, 5.2, 1.1 }, { 0, 8.0, -2.2 }, "base", rot = { -15, 0, 0 }, name = "neck" },
			{ "box", { 0.14, 0.8, 0.7 }, { 0.55, -0.9, 0 }, "patch", rel = "neck", mirror = true },
			{ "box", { 0.14, 0.7, 0.6 }, { 0.55, 1.0, 0.1 }, "patch", rel = "neck", mirror = true },
			{ "box", { 0.3, 4.4, 0.3 }, { 0, 0.2, 0.6 }, "patch", rel = "neck" },
		} },
		{ name = "Head", parent = "Neck", pivot = { 0, 10.3, -2.8 }, parts = {
			{ "box", { 1.3, 1.3, 2.2 }, { 0, 10.8, -3.5 }, "base" },
			{ "box", { 1.0, 0.8, 0.8 }, { 0, 10.55, -4.8 }, "muzzle" },
			{ "box", { 0.1, 0.46, 0.46 }, { 0.66, 11.0, -3.9 }, "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.3, 0.3 }, { 0.03, -0.03, -0.04 }, "black", mat = "smooth", rel = "eye", mirror = true },
			{ "box", { 0.26, 0.7, 0.26 }, { 0.35, 11.7, -3.0 }, "base", mirror = true },
			{ "box", { 0.36, 0.26, 0.36 }, { 0.35, 12.1, -3.0 }, "dark", mirror = true },
			{ "box", { 0.7, 0.3, 0.2 }, { 0.95, 11.2, -2.7 }, "base", rot = { 0, 0, 12 }, mirror = true },
		} },
		{ name = "LegF", parent = "Body", mirror = true, pivot = { 0.8, 4.0, -1.3 }, parts = {
			{ "box", { 0.7, 3.8, 0.7 }, { 0.8, 2.3, -1.3 }, "base" },
			{ "box", { 0.78, 0.5, 0.78 }, { 0.8, 0.25, -1.3 }, "dark" },
		} },
		{ name = "LegB", parent = "Body", mirror = true, pivot = { 0.8, 4.0, 1.3 }, parts = {
			{ "box", { 0.7, 3.8, 0.7 }, { 0.8, 2.3, 1.3 }, "base" },
			{ "box", { 0.78, 0.5, 0.78 }, { 0.8, 0.25, 1.3 }, "dark" },
		} },
		{ name = "Tail", parent = "Body", pivot = { 0, 5.8, 1.9 }, parts = {
			{ "box", { 0.26, 2.4, 0.26 }, { 0, 4.7, 2.1 }, "base", rot = { -8, 0, 0 } },
			{ "box", { 0.4, 0.6, 0.4 }, { 0, 3.4, 2.28 }, "dark" },
		} },
	},
}
