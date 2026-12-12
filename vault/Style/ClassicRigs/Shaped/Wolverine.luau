-- Wolverine (shaped, 2026-11-28 rollout): Animals/Wolverine.luau with the shaping pass. Quadruped template.
-- Species notes: a small bear-like weasel - low broad heavy body, the back arched high over the hips, short thick
-- dark legs (front braced, hind mildly bent) on big paws with long pale claws; short thick neck, broad head
-- carried low, blunt tapering muzzle; small round ears; short bushy tail held out and down.
-- Reads as itself by: dark brown coat with a pale tan band along each side from shoulder to rump, the pale
-- forehead band, the bulky arched bear-like build (badger: flat body, white striped face).
local claws = {}
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(claws, { "box", { 0.1, 0.09, 0.3 }, on = "hoof", face = "front", uv = { u, 0.15 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Wolverine",
	scale = 1.0,
	bevel = 0.12,
	palette = { base = "3A2618", band = "C99A5C", brow = "A88E6A", dark = "1E140D", snout = "5A3E2A", claw = "EEE4D2", black = "100B08", white = "FFFFFF", eye = "E8D8B8", hoof = "24170E" },
	body = { len = 3.8, w = 2.3, h = 1.6, tuck = 0.85 },
	leg = { len = 0.85, thick = 0.8, depth = 0.85, hoofH = 0.38, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.25, color = "dark",
		shape = { taper = 0.68, flare = 1.35, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.86, hoofSlope = 0.88 },
		hind = { thick = 1.0, depth = 1.05, lean = 8, hock = 6 } },
	neck = { len = 0.8, w = 1.35, d = 1.05, angle = 40, at = 0.25, inset = 0.04, taper = 0.9 },
	head = { w = 1.75, h = 1.35, len = 1.25, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.0, h = 0.65, len = 0.65, v = -0.3, sink = 0.3, color = "snout", taper = { 0.75, { 1, 0.75 } } } },
	tail = { len = 1.3, thick = 0.7, angle = 70, at = 0.3, segments = 2, curve = 10, taper = 0.75 },
	add = {
		Body = {
			-- back arched high over the hips
			{ "box", { 2.0, 0.32, 2.1 }, { 0, 0.9, 0.45 }, "base", rel = "body", bevel = 0.12, taper = { 0.85, 0.5, axis = "y" } },
			-- pale side band from shoulder to rump
			{ "box", { 3.2, 0.5, 0.14 }, on = "body", face = "right", uv = { 0.05, 0.2 }, sink = 0.07, color = "band", mirror = true },
		},
		Head = {
			-- pale forehead band, wrapping to the sides
			{ "box", { 1.45, 0.28, 0.14 }, on = "skull", face = "front", uv = { 0, 0.62 }, sink = 0.07, color = "brow" },
			{ "box", { 0.9, 0.28, 0.14 }, on = "skull", face = "right", uv = { 0.2, 0.62 }, sink = 0.07, color = "brow", mirror = true },
			-- eyes: pale patch, dark pupil
			{ "box", { 0.36, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.18 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.2, 0.24, 0.09 }, on = "eye", face = "front", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- nose on the tapered muzzle tip
			{ "box", { 0.46, 0.26, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "black", mat = "smooth" },
			-- small round ears
			{ "box", { 0.45, 0.36, 0.35 }, on = "skull", face = "top", uv = { 0.78, -0.3 }, sink = 0.08, color = "base", name = "ear", mirror = true, bevel = 0.08 },
			{ "box", { 0.25, 0.2, 0.1 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.04, color = "brow", mirror = true },
		},
		Tail = {
			-- bushy brush over the outer piece
			{ "box", { 0.82, 0.6, 0.82 }, { 0, 0, 0 }, "base", rel = "tail2", bevel = 0.12 },
		},
		ShinF = claws,
		ShinB = claws,
	},
}
