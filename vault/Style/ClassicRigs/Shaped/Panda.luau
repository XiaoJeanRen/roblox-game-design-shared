-- Panda (shaped, 2026-11-28 rollout): Animals/Panda.luau with the shaping pass. Quadruped template.
-- Species notes: plantigrade like the bear - thick black column legs, barely bent, wide flat paws with short
-- grey claws; round barrel body, no shoulder hump; short thick white neck, big round white head carried low over
-- the chest; short white muzzle narrowing to a black nose; stubby white tail.
-- Reads as itself by: slanted black eye patches on a white face, round black ears, black legs joined by the black
-- band over the shoulders (polar bear: all white, long neck, small head).
local claws = {}
for i, u in { -0.6, -0.2, 0.2, 0.6 } do
	local l = (i == 1 or i == 4) and 0.18 or 0.22
	table.insert(claws, { "box", { 0.13, 0.14, l }, on = "hoof", face = "front", uv = { u, -0.1 }, sink = 0.1, color = "grey", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Panda",
	scale = 0.95,
	bevel = 0.14,
	palette = { base = "F4F2EC", black = "1B1A1F", white = "FFFFFF", grey = "9A948A", hoof = "141317" },
	body = { len = 3.8, w = 2.8, h = 2.6, tuck = 0.9 },
	leg = { len = 1.4, thick = 1.2, depth = 1.3, hoofH = 0.42, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.3, color = "black",
		shape = { taper = 0.78, flare = 1.3, shoulder = 0.55, lean = 0, shinLean = 1, shinTaper = 0.92, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.08, lean = 6, hock = 5 } },
	neck = { len = 1.0, w = 1.7, d = 1.7, angle = 40, at = 0.22, inset = 0.06, taper = 0.9 },
	head = { w = 2.3, h = 2.0, len = 1.8, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.1, h = 0.75, len = 0.65, v = -0.45, sink = 0.3, taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 0.5, thick = 0.5, angle = 110, at = 0.3 },
	add = {
		Body = {
			-- shoulder band: over the top and down both sides behind the front legs (meets the black shoulder plates)
			{ "box", { 2.6, 1.3, 0.14 }, on = "body", face = "top", uv = { 0, 0.42 }, sink = 0.07, color = "black" },
			{ "box", { 1.3, 2.3, 0.14 }, on = "body", face = "right", uv = { 0.42, 0.02 }, sink = 0.07, color = "black", mirror = true },
		},
		Head = {
			{ "box", { 0.5, 0.32, 0.18 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.3, 0.07, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, color = "black", mat = "smooth" },
			-- slanted eye patches, a small white eye with a black pupil on each
			{ "box", { 0.62, 0.8, 0.12 }, on = "skull", face = "front", uv = { 0.45, 0.15 }, sink = 0.05, rot = { 0, 0, -25 }, color = "black", mat = "smooth", name = "patch", mirror = true },
			{ "box", { 0.24, 0.24, 0.1 }, on = "patch", face = "front", uv = { 0, 0.25 }, sink = 0.04, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.16, 0.18, 0.09 }, on = "eye", face = "front", uv = { -0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- round black ears, narrowing a little to the top
			{ "box", { 0.75, 0.55, 0.6 }, on = "skull", face = "top", uv = { 0.62, -0.1 }, sink = 0.12, color = "black", mirror = true,
				taper = { 0.8, 0.8, axis = "y" } },
		},
		ShinF = claws,
		ShinB = claws,
	},
}
