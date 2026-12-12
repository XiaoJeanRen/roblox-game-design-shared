-- ManedWolf (v1, 2026-11-27, Opus batch): Quadruped template. Maned wolf, the "fox on stilts": a red-orange fox
-- body raised on very long thin black legs, a black mane strip down the back of the neck and over the shoulders,
-- very large upright ears, a long narrow muzzle with a black lower half, white throat and a white tail tip.
return {
	archetype = "Quadruped",
	name = "ManedWolf",
	scale = 0.85,
	palette = { base = "C8561C", black = "15110E", pale = "F2EDE4", hoof = "2E2620", amber = "E0A030", white = "FFFFFF", inner = "E8C8A8" },
	body = { len = 3.6, w = 1.4, h = 1.35, chest = true },
	leg = { len = 3.5, thick = 0.46, depth = 0.5, hoofH = 0.3, out = 0.1, color = "black" },
	neck = { len = 1.6, w = 1.0, d = 1.05, angle = 30, at = 0.3 },
	head = { w = 1.3, h = 1.1, len = 1.25, pitch = 5, up = 0.2, fwd = 0.3, muzzle = { w = 0.7, h = 0.55, len = 1.3, v = -0.4, sink = 0.25 } },
	tail = { len = 1.9, thick = 0.55, angle = 35, at = 0.3 },
	add = {
		Body = {
			-- black mane over the shoulders, running back along the spine
			{ "box", { 0.8, 1.5, 0.45 }, on = "body", face = "top", uv = { 0, 0.45 }, sink = 0.1, color = "black" },
			{ "box", { 0.3, 0.9, 0.2 }, on = "body", face = "top", uv = { 0, -0.2 }, sink = 0.08, color = "black" },
			{ "box", { 0.9, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
		},
		Neck = {
			{ "box", { 0.7, 1.5, 0.5 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.1, color = "black" },
			{ "box", { 0.7, 1.1, 0.16 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.08, color = "pale" },
		},
		Head = {
			-- black lower muzzle and nose
			{ "box", { 0.79, 0.3, 1.0 }, { 0, -0.17, -0.2 }, "black", rel = "muzzle" },
			{ "box", { 0.38, 0.26, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" },
			-- eyes
			{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, color = "amber", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.22, 0.09 }, on = "eye", face = "front", uv = { 0.1, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true },
			-- very large upright ears with pale insides
			{ "box", { 1.5, 0.24, 1.5 }, on = "skull", face = "top", uv = { 0.5, -0.25 }, sink = 0.68, rot = { 0, 0, 45 }, color = "base", name = "ear", mirror = true },
			{ "box", { 0.62, 0.62, 0.1 }, on = "ear", face = "front", uv = { -0.15, 0.15 }, sink = 0.04, color = "inner", mirror = true },
			-- white cheeks / throat under the jaw
			{ "box", { 0.9, 0.6, 0.14 }, on = "skull", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "pale" },
		},
		Tail = {
			{ "box", { 0.85, 0.85, 1.1 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.7, color = "base", name = "brush" },
			{ "box", { 0.62, 0.62, 0.45 }, on = "brush", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "pale" },
		},
	},
}
