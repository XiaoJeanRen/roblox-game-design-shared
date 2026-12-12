-- Fox (shaped pilot, 2026-11-27): Animals/Fox.luau with the shaping pass. Quadruped template.
-- Species notes: small and light - slim digitigrade legs with black socks, front nearly straight, hind bent;
-- narrow body, belly rising toward the rear; slim neck, head carried over the chest; narrow pointed muzzle
-- tapering to a small black nose; very big pointed ears with black tips; long bushy tail held out behind and
-- drooping, as thick as the body is tall in the middle, white tip. Differs from the wolf: slimmer legs, much
-- bigger ears, narrow snout, tail held out (not hanging), no ruff.
return {
	archetype = "Quadruped",
	name = "Fox",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "D2561A", white = "F4EEE4", black = "17120F", amber = "E8B030", hoof = "17120F" },
	body = { len = 3.6, w = 1.5, h = 1.5, tuck = 0.8 },
	leg = { len = 1.5, thick = 0.5, depth = 0.55, hoofH = 0.3, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.35, shinColor = "black",
		shape = { taper = 0.55, flare = 1.4, shoulder = 0.45, lean = -4, shinLean = 3, shinTaper = 0.8, hoofSlope = 0.8 },
		hind = { thick = 1.05, depth = 1.05, lean = 14, hock = 16 } },
	neck = { len = 1.1, w = 0.88, d = 1.0, angle = 28, at = 0.3, inset = 0.08, taper = 0.85 },
	head = { w = 1.8, h = 1.45, len = 1.4, pitch = 0, up = 0.25, fwd = 0.35,
		muzzle = { w = 0.75, h = 0.6, len = 1.3, v = -0.45, sink = 0.25, taper = { 0.55, { 1, 0.6 } } } },
	tail = { len = 2.7, thick = 0.85, angle = 82, at = 0.32, segments = 3, curve = 12, taper = 0.85, tuft = { thick = 0.8, len = 0.6, color = "white" } },
	add = {
		Body = {
			{ "box", { 0.9, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "white" },
			{ "box", { 1.0, 1.0, 0.14 }, on = "body", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "white" },
		},
		Neck = {
			{ "box", { 0.7, 1.0, 0.2 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.13, color = "white" },
		},
		Head = {
			-- small nose on the narrow tapered snout tip (its top edge is lower after the taper)
			{ "box", { 0.34, 0.26, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.05, color = "black", mat = "smooth" },
			-- white chin under the snout
			{ "box", { 0.55, 0.9, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "white" },
			{ "box", { 0.36, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, color = "amber", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.28, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true },
			-- white cheeks on the lower sides of the face
			{ "box", { 0.55, 0.5, 0.14 }, on = "skull", face = "front", uv = { 0.68, -0.6 }, sink = 0.07, color = "white", mirror = true },
			-- very big pointed ears: tapered orange base, black tip, white inside
			{ "box", { 0.8, 0.42, 0.8 }, on = "skull", face = "top", uv = { 0.52, -0.2 }, sink = 0.1, color = "base", name = "ear", mirror = true,
				taper = { 0.45, 0.6, axis = "y" } },
			{ "box", { 0.36, 0.25, 0.55 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.04, color = "black", mirror = true,
				taper = { 0.12, 0.3, axis = "y" } },
			{ "box", { 0.4, 0.5, 0.14 }, on = "ear", face = "front", uv = { 0, -0.2 }, sink = 0.04, color = "white", mirror = true },
		},
		Tail = {
			-- bushy middle: a fatter block over the middle piece
			{ "box", { 1.1, 1.0, 1.1 }, { 0, 0, 0 }, "base", rel = "tail2", bevel = 0.12 },
		},
	},
}
