-- Flamingo (v1, 2026-11-27): Biped template. Tall pink wader: very long thin knee legs, small level body,
-- long neck tilted back (S read: chest forward, neck back, kink + head forward), bent pale bill with a black tip,
-- darker pink wings with black flight-feather tips.
return {
	archetype = "Biped",
	name = "Flamingo",
	scale = 1.0,
	palette = { base = "EC6CA0", wing = "D8467E", leg = "C94A78", bill = "F3E9DC", black = "14161C", eye = "F5D33B", white = "FFFFFF" },
	body = { w = 2.0, h = 3.0, d = 1.9, lean = 80, hipAt = 0.45 },
	leg = { len = 5.0, thick = 0.36, x = 0.45, knee = true, kneeAt = 0.5, shin = 0.85, footLen = 1.0, footH = 0.18, color = "leg" },
	neck = { len = 3.6, w = 0.6, d = 0.65, angle = -15, rise = 0.45 },
	head = { w = 1.1, h = 1.0, len = 1.3, fwd = 0.35, pitch = 12 },
	arm = { len = 2.4, thick = 0.25, depth = 1.3, at = 0.6, angle = -80, color = "wing" },
	tail = { len = 0.9, w = 1.2, t = 0.3, angle = 110, rise = 0.5, color = "wing" },
	add = {
		Neck = {
			{ "box", { 0.52, 0.8, 0.55 }, on = "neck", face = "front", uv = { 0, 0.78 }, sink = 0.05, color = "base" },
		},
		Head = {
			{ "box", { 0.55, 0.5, 0.75 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill" },
			{ "box", { 0.48, 0.75, 0.42 }, on = "bill", face = "front", uv = { 0, -0.45 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.28, 0.28, 0.08 }, on = "skull", face = "right", uv = { 0.25, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", mirror = true },
		},
		Arm = {
			{ "box", { 0.31, 1.2, 0.4 }, on = "arm", face = "bottom", uv = { 0, 0 }, sink = 0.3, color = "black" },
		},
		Tail = {
			{ "box", { 1.0, 0.38, 0.36 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.25, color = "black" },
		},
	},
}
