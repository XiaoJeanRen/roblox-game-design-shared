-- Skunk (shaped, 2026-11-28 rollout): Animals/Skunk.luau with the shaping pass. Quadruped template.
-- Species notes: small low black body, belly rising to the rear, short legs (front straight, hind a little bent)
-- with small pale claws; short neck, small head with a pointed tapering snout; tiny round ears; a HUGE bushy
-- tail as thick as the body, raised straight up from the rump and curling forward at the top.
-- Reads as itself by: black with a white cap that splits into two white stripes along the back, the thin white
-- blaze down the face, the raised plume tail with its white end (raccoon: grey, ringed tail held out).
local tail = {
	-- bushy black middle, white outer piece and a wider white plume at the end
	{ "box", { 1.45, 0.8, 1.45 }, { 0, 0, 0 }, "base", rel = "tail2", bevel = 0.14 },
	{ "box", { 1.3, 1.0, 1.3 }, { 0, 0, 0 }, "white", rel = "tail3", bevel = 0.12 },
	-- white stripe up the outer (rear) face of the raised tail, joining the back stripes to the white end
	-- (chain pieces 2.9 / 3 + 0.2 = 1.167 long; local -z is the outer face of a raised tail)
	{ "box", { 0.5, 1.07, 0.12 }, { 0, 0, -1.278 / 2 - 0.01 }, "white", rel = "tail" },
	{ "box", { 0.56, 0.9, 0.12 }, { 0, 0, -1.45 / 2 - 0.01 }, "white", rel = "tail2" },
}

local paws = {}
for _, u in { -0.5, 0, 0.5 } do
	table.insert(paws, { "box", { 0.09, 0.08, 0.16 }, on = "hoof", face = "front", uv = { u, 0.15 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.5, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Skunk",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "1A1618", white = "F4F2EE", nose = "4A3236", eye = "050505", claw = "C8C0B4", hoof = "1A1618" },
	body = { len = 3.2, w = 1.9, h = 1.5, tuck = 0.82 },
	leg = { len = 0.6, thick = 0.55, depth = 0.6, hoofH = 0.2, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.25,
		shape = { taper = 0.62, flare = 1.38, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 8 } },
	neck = { len = 0.8, w = 1.05, d = 0.95, angle = 40, at = 0.28, inset = 0.04, taper = 0.9 },
	head = { w = 1.3, h = 1.05, len = 1.1, pitch = 8, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.6, h = 0.48, len = 0.7, v = -0.3, sink = 0.25, taper = { 0.6, { 1, 0.65 } } } },
	tail = { len = 2.9, thick = 1.3, angle = 135, at = 0.33, segments = 3, curve = -25, taper = 0.9, tuft = { thick = 1.36, len = 0.6, color = "white" } },
	add = {
		Body = {
			-- two bold white stripes along the back
			{ "box", { 0.42, 3.12, 0.14 }, on = "body", face = "top", uv = { 0.55, 0 }, sink = 0.07, color = "white", mirror = true },
		},
		Neck = {
			{ "box", { 0.3, 0.75, 0.14 }, on = "neck", face = "back", uv = { 0.45, 0 }, sink = 0.07, color = "white", mirror = true },
		},
		Head = {
			-- white cap on the head top and a thin blaze down the face
			{ "box", { 0.7, 1.02, 0.14 }, on = "skull", face = "top", uv = { 0, 0 }, sink = 0.07, color = "white" },
			{ "box", { 0.2, 0.72, 0.12 }, on = "skull", face = "front", uv = { 0, 0.3 }, sink = 0.06, color = "white" },
			-- nose on the pointed snout tip
			{ "box", { 0.28, 0.18, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.05, color = "nose", mat = "smooth" },
			-- shiny eyes with big glints so they read on black
			{ "box", { 0.24, 0.28, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.2 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.35, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- tiny round ears
			{ "box", { 0.3, 0.24, 0.24 }, on = "skull", face = "top", uv = { 0.72, -0.55 }, sink = 0.08, color = "base", mirror = true, bevel = 0.06 },
		},
		Tail = tail,
		ShinF = paws,
		ShinB = paws,
	},
}
