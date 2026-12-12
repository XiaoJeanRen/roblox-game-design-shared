-- Springtail (v1, 2026-11-27): Insect template. Tiny plump blue-grey springtail: round segmented abdomen with pale
-- bands, short thick feelers, small dark eye patches, a forked tail spring (two prongs) tucked under the rear.
return {
	archetype = "Insect",
	name = "Springtail",
	scale = 0.75,
	palette = { base = "4A5868", band = "8A9AAE", dark = "232A34", spring = "C8D2DC", eye = "14181E", white = "F6F3EA" },
	body = { len = 1.0, w = 1.4, h = 1.1, float = 0.45 },
	head = { len = 1.0, w = 1.2, h = 0.9, up = 0.2, feelers = { len = 0.8, t = 0.16, lean = 45, splay = 30 } },
	abdomen = { len = 2.4, w = 1.8, h = 1.5, up = 0.15 },
	leg = { pairs = 3, up = 0.4, rise = 20, splay = 35, thick = 0.22, fan = 30, hip = 0.3 },
	add = {
		Head = {
			{ "box", { 0.32, 0.32, 0.12 }, on = "skull", face = "right", uv = { 0.4, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.3 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Abdomen = {
			-- segment bands (wrap-around rings)
			{ "box", { 1.88, 1.58, 0.3 }, { 0, 0, -0.5 }, "band", rel = "abdomen" },
			{ "box", { 1.88, 1.58, 0.3 }, { 0, 0, 0.3 }, "band", rel = "abdomen" },
			-- forked tail spring folded forward under the rear
			{ "box", { 0.24, 1.4, 0.34 }, on = "abdomen", face = "bottom", uv = { 0.25, -0.35 }, sink = 0.05, color = "spring", mat = "smooth", mirror = true },
			{ "box", { 0.6, 0.36, 0.46 }, on = "abdomen", face = "bottom", uv = { 0, -0.7 }, sink = 0.12, color = "spring", mat = "smooth" },
		},
	},
}
