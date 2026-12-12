-- Pangolin (shaped, 2026-11-28 rollout): Animals/Pangolin.luau with the shaping pass. Quadruped template.
-- Species notes: dark body covered in rows of brown scale plates, each pointed and thinning toward the rear so
-- they read as overlapping shingles; belly rising a little to the rear; short pale legs, front braced, hind
-- bent, big curved front claws; small pale scale-free head on a scaled neck, narrow cone snout; a very long thick
-- tail, as thick as the body at the base, tapering, ringed with shingled scale bands.
-- Reads as itself by: the shingled scales everywhere (armadillo: one smooth dome with bands), the huge thick
-- tail, the small pale cone head.
local body, tail, clawsF, clawsB = {}, {}, {}, {}

-- back: staggered rows of pointed shingles (top face: v = forward; taper toward the rear, thinning on top)
local row = 0
for v = 0.8, -0.81, -0.32 do
	row += 1
	local us = (row % 2 == 1) and { -0.55, 0, 0.55 } or { -0.28, 0.28 }
	for _, u in us do
		table.insert(body, { "box", { 0.46, 0.44, 0.22 }, on = "body", face = "top", uv = { u, v }, sink = 0.1, color = "scale",
			taper = { 0.5, { 1, 0.3 }, axis = "z" } })
	end
end
-- sides: three staggered rows (side faces: u = forward), lowest row at v = -0.35 for the tucked belly
for r, v in { 0.5, 0.07, -0.35 } do
	local start = (r % 2 == 1) and 0.8 or 0.64
	for u = start, -0.81, -0.32 do
		table.insert(body, { "box", { 0.4, 0.36, 0.2 }, on = "body", face = "right", uv = { u, v }, sink = 0.08, color = "scale", mirror = true,
			taper = { 0.7, 0.55, axis = "z" } })
	end
end
-- pale belly
table.insert(body, { "box", { 0.7, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "skin" })

-- tail: shingled rings, each a short frustum narrowing toward the tip (rel: local +y = base end)
local rings = {
	{ "tail", { 0.4, 0, -0.4 }, { 1.044, 0.97, 0.896 } },
	{ "tail2", { 0.4, 0, -0.4 }, { 0.824, 0.767, 0.71 } },
	{ "tail3", { 0.4, 0, -0.4 }, { 0.654, 0.61, 0.567 } },
}
for _, rg in rings do
	for i, y in rg[2] do
		local s = rg[3][i]
		table.insert(tail, { "box", { s, 0.34, s }, { 0, y, 0 }, "scale", rel = rg[1], taper = { 0.9, 0.9, axis = "-y" } })
	end
end

-- big curved front claws, smaller hind claws (high on the paw front)
for _, u in { -0.5, 0, 0.5 } do
	table.insert(clawsF, { "box", { 0.11, 0.1, 0.28 }, on = "hoof", face = "front", uv = { u, 0.45 }, sink = 0.07, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
	table.insert(clawsB, { "box", { 0.1, 0.09, 0.2 }, on = "hoof", face = "front", uv = { u, 0.4 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Pangolin",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "35200F", scale = "8A5A30", skin = "A07C62", claw = "F0E6D4", black = "141010", white = "FFFFFF", nose = "3A2A24", hoof = "8A6A52" },
	body = { len = 3.0, w = 1.6, h = 1.4, tuck = 0.88 },
	leg = { len = 0.55, thick = 0.5, depth = 0.58, hoofH = 0.22, knee = true, kneeAt = 0.5, color = "skin", out = 0.12, inset = 0.2,
		shape = { taper = 0.65, flare = 1.35, shoulder = 0.38, lean = -3, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 8 } },
	neck = { len = 0.85, w = 0.95, d = 0.95, angle = 80, at = 0.12, inset = 0.03, taper = 0.85 },
	head = { w = 0.85, h = 0.75, len = 0.8, pitch = 14, up = 0.15, fwd = 0.3, color = "skin",
		muzzle = { w = 0.44, h = 0.38, len = 0.9, v = -0.3, sink = 0.2, taper = { 0.55, { 1, 0.6 } } } },
	tail = { len = 3.0, thick = 0.95, angle = 92, at = 0.3, segments = 3, curve = 6, taper = 0.45 },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.7, 0.5, 0.18 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.08, color = "scale",
				taper = { 0.5, { 1, 0.3 }, axis = "-y" } },
			{ "box", { 0.6, 0.5, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "skin" },
		},
		Head = {
			{ "box", { 0.18, 0.13, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.05, color = "nose", mat = "smooth" },
			{ "box", { 0.18, 0.18, 0.1 }, on = "skull", face = "front", uv = { 0.66, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
			-- one pointed scale on the back of the head top
			{ "box", { 0.56, 0.36, 0.18 }, on = "skull", face = "top", uv = { 0, -0.45 }, sink = 0.07, color = "scale",
				taper = { 0.5, { 1, 0.3 }, axis = "z" } },
		},
		Tail = tail,
		ShinF = clawsF,
		ShinB = clawsB,
	},
}
