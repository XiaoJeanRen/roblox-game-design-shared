-- Wolf (v1, 2026-11-27, Opus batch): Quadruped template. Lean grey wolf, bigger and longer-legged than the Dog:
-- warm grey coat with a darker back saddle, pale underside / chest / muzzle, tall pointed ears, long snout with a
-- black nose, amber eyes, bushy straight tail held low-back with a dark tip. No collar.
return {
	archetype = "Quadruped",
	name = "Wolf",
	scale = 1.0,
	palette = { base = "57514C", pale = "DCD4C6", dark = "2E2A27", black = "14110F", white = "FFFFFF", amber = "E0A030", hoof = "4A4540" },
	body = { len = 4.6, w = 1.9, h = 1.9 },
	leg = { len = 1.85, thick = 0.75, depth = 0.8, hoofH = 0.38 },
	neck = { len = 1.8, w = 1.5, d = 1.6, angle = 38, at = 0.3 },
	head = { w = 1.8, h = 1.6, len = 1.7, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 1.1, h = 0.8, len = 1.5, v = -0.4, sink = 0.25, color = "pale" } },
	tail = { len = 2.0, thick = 0.9, angle = 70, at = 0.3 },
	add = {
		Body = {
			{ "box", { 1.3, 2.6, 0.14 }, on = "body", face = "top", uv = { 0, 0.1 }, sink = 0.07, color = "dark" },
			{ "box", { 1.2, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "pale" },
			{ "box", { 1.2, 1.1, 0.14 }, on = "body", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "pale" },
		},
		Neck = {
			-- pale throat ruff
			{ "box", { 1.0, 1.3, 0.2 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "pale" },
		},
		Head = {
			{ "box", { 0.5, 0.36, 0.18 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.7, 0.08, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.5 }, sink = 0.0, color = "dark", mat = "smooth" },
			{ "box", { 0.38, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, color = "amber", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.16, 0.26, 0.09 }, on = "eye", face = "front", uv = { 0.1, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true },
			-- grey brow above the pale muzzle top
			{ "box", { 0.45, 0.12, 0.16 }, on = "skull", face = "front", uv = { 0.55, 0.85 }, sink = 0.05, color = "dark", mirror = true },
			-- tall pointed ears (diamond plates half sunk)
			{ "box", { 1.0, 0.26, 1.0 }, on = "skull", face = "top", uv = { 0.5, -0.25 }, sink = 0.5, rot = { 0, 0, 45 }, color = "base", mirror = true },
			-- pale cheeks
			{ "box", { 1.0, 0.6, 0.14 }, on = "skull", face = "right", uv = { -0.5, -0.55 }, sink = 0.07, color = "pale", mirror = true },
		},
		Tail = {
			-- bushy brush: a fatter block over the outer half, dark tip
			{ "box", { 1.25, 1.25, 1.3 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.9, color = "base", name = "brush" },
			{ "box", { 0.9, 0.9, 0.45 }, on = "brush", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "dark" },
		},
	},
}
