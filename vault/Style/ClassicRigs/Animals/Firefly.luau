-- Firefly (v1, 2026-11-27): Insect template. Small flat beetle: red-orange head shield (pronotum) with a dark
-- centre spot reaching forward over a small dark head, long dark wing covers with pale yellow edges and a seam,
-- and a big glowing yellow-green tail end (neon). Thin black legs, long feelers.
return {
	archetype = "Insect",
	name = "Firefly",
	scale = 1.0,
	palette = { base = "2A221E", shield = "D9502A", spot = "1A1412", wing = "2E2620", edge = "E8D27A", glow = "8EE03A",
		head = "3A2E28", black = "121010", white = "F6F3EA", patch = "E8D9A8" },
	body = { len = 1.1, w = 1.3, h = 0.6, float = 0.5, color = "shield" },
	head = { len = 0.6, w = 0.8, h = 0.55, up = -0.1, color = "head" },
	abdomen = { len = 2.4, w = 1.4, h = 0.7, up = 0.05, color = "wing" },
	leg = { pairs = 3, up = 0.35, rise = 30, splay = 25, thick = 0.2, fan = 38, at = { 0.2, 0.55, 0.95 }, color = "black" },
	add = {
		Body = {
			{ "box", { 1.46, 0.16, 0.45 }, { 0, 0.26, -0.62 }, "shield", rel = "body", name = "shieldlip" },
			{ "box", { 0.45, 0.55, 0.12 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.06, color = "spot" },
		},
		Head = {
			{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.05 }, color = "patch", mat = "smooth", name = "patch", mirror = true },
			{ "box", { 0.2, 0.22, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			-- feelers: raw boxes forward, out and up (the template feeler rotation does not splay a box long along Z)
			{ "box", { 0.1, 0.1, 1.4 }, { 0.466, 1.216, -1.49 }, "black", rot = { -22.3, 155.8, 0 }, mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "front", uv = { -0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Abdomen = {
			{ "box", { 0.08, 1.35, 0.14 }, on = "abdomen", face = "top", uv = { 0, 0.354 }, sink = 0.07, color = "spot" },
			{ "box", { 0.1, 1.35, 0.12 }, on = "abdomen", face = "top", uv = { 0.78, 0.354 }, sink = 0.05, color = "edge", mirror = true },
			{ "box", { 1.35, 0.12, 0.12 }, on = "abdomen", face = "right", uv = { 0.354, 0.6 }, sink = 0.05, color = "edge", mirror = true },
			-- glowing lantern at the tail end
			{ "box", { 1.48, 0.78, 1.3 }, { 0, 0, 1.0 }, "glow", rel = "abdomen", mat = "neon", name = "lantern" },
		},
	},
}
