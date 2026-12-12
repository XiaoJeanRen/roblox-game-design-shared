-- Fox (v1, 2026-11-27, Opus batch): Quadruped template. Small red fox: orange-red coat, white chest / belly /
-- cheeks and chin, black socks, big pointed ears with black backs, narrow pointed snout with a black nose, very
-- bushy tail (fatter than the body is tall) with a white tip.
return {
	archetype = "Quadruped",
	name = "Fox",
	scale = 0.75,
	palette = { base = "D2561A", white = "F4EEE4", black = "17120F", amber = "E8B030", hoof = "17120F" },
	body = { len = 3.6, w = 1.7, h = 1.6 },
	leg = { len = 1.4, thick = 0.6, depth = 0.65, hoofH = 0.3, sock = { h = 0.75, color = "black" } },
	neck = { len = 1.4, w = 1.3, d = 1.3, angle = 35, at = 0.3 },
	head = { w = 1.9, h = 1.6, len = 1.5, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 0.8, h = 0.65, len = 1.2, v = -0.45, sink = 0.25 } },
	tail = { len = 2.0, thick = 0.9, angle = 100, at = 0.3 },
	add = {
		Body = {
			{ "box", { 1.0, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "white" },
			{ "box", { 1.1, 1.0, 0.14 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "white" },
		},
		Neck = {
			{ "box", { 0.9, 1.1, 0.2 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "white" },
		},
		Head = {
			{ "box", { 0.4, 0.3, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" },
			-- white chin under the snout
			{ "box", { 0.6, 0.9, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "white" },
			{ "box", { 0.36, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, color = "amber", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.28, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true },
			-- white cheeks on the lower sides of the face
			{ "box", { 0.55, 0.5, 0.14 }, on = "skull", face = "front", uv = { 0.68, -0.6 }, sink = 0.07, color = "white", mirror = true },
			-- big pointed ears (diamond plates half sunk) with black backs
			{ "box", { 1.15, 0.28, 1.15 }, on = "skull", face = "top", uv = { 0.5, -0.2 }, sink = 0.57, rot = { 0, 0, 45 }, color = "base", name = "ear", mirror = true },
			{ "box", { 0.7, 0.7, 0.14 }, on = "ear", face = "back", uv = { 0, 0 }, sink = 0.07, color = "black", mirror = true },
		},
		Tail = {
			-- very bushy brush and a white tip
			{ "box", { 1.45, 1.4, 1.45 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 1.0, color = "base", name = "brush" },
			{ "box", { 1.1, 1.1, 0.5 }, on = "brush", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "white" },
		},
	},
}
