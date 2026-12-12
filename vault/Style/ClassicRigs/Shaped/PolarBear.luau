-- PolarBear (shaped, 2026-11-28 rollout): Animals/PolarBear.luau with the shaping pass. Quadruped template.
-- Species notes: plantigrade, long thick legs, huge flat paws with short dark claws; long low body with the
-- hindquarters higher than the shoulders (no shoulder hump); a modest forward neck, longer than a brown bear's; small narrow
-- head with a long tapering muzzle and a big black nose; tiny ears; short stub tail.
-- Reads as itself by: long forward neck with a small head, rump higher than the shoulders, all cream-white
-- (bear / panda: short neck, big head, hump or black markings).
local claws = {}
for i, u in { -0.6, -0.2, 0.2, 0.6 } do
	local l = (i == 1 or i == 4) and 0.18 or 0.22
	table.insert(claws, { "box", { 0.14, 0.14, l }, on = "hoof", face = "front", uv = { u, -0.1 }, sink = 0.1, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "PolarBear",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "EADFBF", shade = "D6C79E", black = "120D0A", white = "FFFFFF", claw = "3A332C", hoof = "D2C39C" },
	body = { len = 5.2, w = 2.4, h = 2.3, tuck = 0.9 },
	leg = { len = 1.9, thick = 1.1, depth = 1.25, hoofH = 0.45, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.35,
		shape = { taper = 0.75, flare = 1.3, shoulder = 0.5, lean = 0, shinLean = 2, shinTaper = 0.9, hoofSlope = 0.88 },
		hind = { thick = 1.08, depth = 1.12, lean = 8, hock = 6 } },
	-- owner fix 2026-11-28 ("neck weirdly long"): 0.37 x body length, raised a little; head just ahead of and
	-- slightly below the shoulder line, thick at the base
	neck = { len = 1.9, w = 1.55, d = 1.75, angle = 60, at = 0.1, taper = 0.72 },
	head = { w = 1.6, h = 1.35, len = 1.6, pitch = 15, up = 0.15, fwd = 0.3,
		muzzle = { w = 1.05, h = 0.8, len = 1.1, v = -0.3, sink = 0.3, taper = { 0.8, { 1, 0.75 } } } },
	tail = { len = 0.6, thick = 0.5, angle = 110, at = 0.32, segments = 2, curve = 20, taper = 0.7 },
	add = {
		Body = {
			-- high hindquarters: a block over the rear of the back, sloping down toward the shoulders
			{ "box", { 2.2, 2.0, 0.5 }, on = "body", face = "top", uv = { 0, -0.48 }, sink = 0.08, color = "base", bevel = 0.12,
				taper = { 0.85, { 0.45, 1 }, axis = "y" } },
			-- warmer shade on the front of the belly
			{ "box", { 1.5, 3.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "shade" },
		},
		Head = {
			{ "box", { 0.62, 0.4, 0.2 }, on = "muzzle", face = "front", uv = { 0, 0.25 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.46, 0.08, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.5 }, color = "black", mat = "smooth" },
			{ "box", { 0.32, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- tiny round ears set far apart
			{ "box", { 0.45, 0.35, 0.38 }, on = "skull", face = "top", uv = { 0.72, -0.35 }, sink = 0.1, color = "base", name = "ear", mirror = true,
				taper = { 0.75, 0.8, axis = "y" } },
			{ "box", { 0.25, 0.2, 0.14 }, on = "ear", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "shade", mirror = true },
		},
		ShinF = claws,
		ShinB = claws,
	},
}
