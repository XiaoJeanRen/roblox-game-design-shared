-- Penguin (v1, 2026-11-26): Biped template. Upright body, almost no legs or neck, flippers, tiny tail.
return {
	archetype = "Biped",
	name = "Penguin",
	scale = 0.7,
	palette = { base = "23293A", belly = "F5F7FA", orange = "F59A2E", black = "0E1016", white = "FFFFFF" },
	body = { w = 2.6, h = 3.4, d = 2.4, lean = 0, hipAt = 0.1 },
	leg = { len = 0.8, thick = 0.8, x = 0.75, footLen = 1.5, footH = 0.3, color = "orange" },
	neck = { len = 0.9, w = 2.3, d = 2.1, angle = 0 },
	head = { w = 2.5, h = 1.9, len = 2.3, up = 0.3, fwd = 0, muzzle = { w = 0.8, h = 0.5, len = 0.8, color = "orange", v = -0.15 } },
	arm = { len = 2.3, thick = 0.35, depth = 1.3, at = 0.88, angle = 0 },
	tail = { len = 0.7, w = 1.2, t = 0.35, angle = 60 },
	add = {
		Body = {
			{ "box", { 2.0, 2.9, 0.14 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "belly" },
		},
		Head = {
			{ "box", { 1.9, 1.2, 0.12 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "belly", name = "face" },
			{ "box", { 0.36, 0.42, 0.08 }, on = "face", face = "front", uv = { 0.5, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { 0.35, 0.4 }, color = "white", mat = "smooth", mirror = true },
		},
	},
}
