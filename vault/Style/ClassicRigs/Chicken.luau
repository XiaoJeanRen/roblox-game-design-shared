-- Chicken (v1, 2026-11-26): Biped template. Level body, thin legs, upright neck, wings as side plates.
return {
	archetype = "Biped",
	name = "Chicken",
	scale = 0.6,
	palette = { base = "F7F3EA", wing = "E3DBC8", leg = "F2A03D", red = "D9342B", black = "14161C", white = "FFFFFF" },
	body = { w = 2.2, h = 3.0, d = 2.4, lean = 78, hipAt = 0.45 },
	leg = { len = 2.3, thick = 0.36, x = 0.6, footLen = 1.1, footH = 0.22, color = "leg" },
	neck = { len = 1.9, w = 1.4, d = 1.4, angle = 8, rise = 0.35 },
	head = { w = 1.5, h = 1.5, len = 1.5, fwd = 0.15, muzzle = { w = 0.6, h = 0.4, len = 0.7, color = "leg" } },
	arm = { len = 2.0, thick = 0.3, depth = 1.5, at = 0.62, angle = -78, color = "wing" },
	tail = { len = 1.3, w = 1.3, t = 0.4, angle = 135, rise = 0.5 },
	add = {
		Head = {
			{ "box", { 0.3, 0.9, 0.55 }, on = "skull", face = "top", uv = { 0, 0.15 }, sink = 0.1, color = "red" },
			{ "box", { 0.3, 0.5, 0.35 }, on = "skull", face = "top", uv = { 0, -0.55 }, sink = 0.1, color = "red" },
			{ "box", { 0.4, 0.5, 0.3 }, on = "skull", face = "front", uv = { 0, -0.75 }, sink = 0.1, color = "red" },
			{ "box", { 0.32, 0.32, 0.08 }, on = "skull", face = "right", uv = { 0.35, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true },
		},
		Tail = {
			{ "box", { 0.9, 1.0, 0.36 }, on = "tail", face = "back", uv = { 0, 0.3 }, sink = 0.2, color = "wing" },
		},
	},
}
