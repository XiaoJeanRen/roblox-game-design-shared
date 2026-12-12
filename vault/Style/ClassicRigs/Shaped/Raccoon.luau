-- Raccoon (shaped, 2026-11-28 rollout): Animals/Raccoon.luau with the shaping pass. Quadruped template.
-- Species notes: stocky hunched body, the back rising over the hips, belly tucked; legs a little longer than the
-- weasels' (front straight, hind clearly bent) with black lower legs and hand-like paws with short toes; short
-- thick neck, broad head with a pointed white snout and black nose; rounded pointed ears with white rims; thick
-- bushy tail held out and a little drooping, ringed to a black tip.
-- Reads as itself by: the black bandit mask on a white face, the black-ringed bushy tail, the hunched grey body
-- with dark "gloves" (ferret: mask but thin tube body and plain dark tail).
local tail = {}
-- rings: chain of 3 pieces, len 2.4 / 3 + 0.2 = 1.0, r = 0.8^(1/3); ring width = thickness at y + 0.06
local r = 0.8 ^ (1 / 3)
local t = 0.85
for p = 1, 3 do
	local name = (p == 1) and "tail" or ("tail" .. p)
	for _, y in { 0.2, -0.25 } do
		local s = t * (r + (1 - r) * (y / 1.0 + 0.5)) + 0.06
		table.insert(tail, { "box", { s, 0.22, s }, { 0, y, 0 }, "black", rel = name })
	end
	t *= r
end

local paws = {}
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(paws, { "box", { 0.09, 0.09, 0.14 }, on = "hoof", face = "front", uv = { u, 0.15 }, sink = 0.05, color = "black", mat = "smooth",
		taper = { 0.7, { 1, 0.6 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Raccoon",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "564C44", light = "948A80", white = "F2EEE6", black = "1A1817", mask = "262322", pink = "D88A8A", hoof = "1A1817" },
	body = { len = 3.3, w = 1.9, h = 1.6, tuck = 0.82 },
	leg = { len = 0.95, thick = 0.6, depth = 0.66, hoofH = 0.28, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.25, shinColor = "black",
		shape = { taper = 0.62, flare = 1.38, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.08, lean = 14, hock = 12 } },
	neck = { len = 0.8, w = 1.1, d = 1.05, angle = 40, at = 0.25, inset = 0.04, taper = 0.9 },
	head = { w = 1.85, h = 1.4, len = 1.25, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.75, h = 0.5, len = 0.75, v = -0.4, sink = 0.25, color = "white", taper = { 0.55, { 1, 0.6 } } } },
	tail = { len = 2.4, thick = 0.85, angle = 105, at = 0.3, segments = 3, curve = 8, taper = 0.8, tuft = { thick = 0.76, len = 0.4, color = "black" } },
	add = {
		Body = {
			-- back rising over the hips (hunched)
			{ "box", { 1.6, 0.3, 1.7 }, { 0, 0.9, 0.5 }, "base", rel = "body", bevel = 0.12, taper = { 0.85, 0.5, axis = "y" } },
			{ "box", { 1.2, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, -0.1 }, sink = 0.07, color = "light" },
		},
		Head = {
			-- white face panel, black mask band across it, eyes on the mask
			{ "box", { 1.6, 1.15, 0.12 }, on = "skull", face = "front", uv = { 0, 0.1 }, sink = 0.06, color = "white", name = "face" },
			{ "box", { 1.45, 0.4, 0.12 }, on = "face", face = "front", uv = { 0, -0.05 }, sink = 0.04, color = "mask", name = "maskband" },
			{ "box", { 0.26, 0.28, 0.1 }, on = "maskband", face = "front", uv = { 0.5, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- grey stripe down the middle of the forehead
			{ "box", { 0.28, 0.36, 0.1 }, on = "face", face = "front", uv = { 0, 0.68 }, sink = 0.04, color = "base" },
			-- black nose on the pointed snout tip
			{ "box", { 0.3, 0.2, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.05, color = "black", mat = "smooth" },
			-- rounded pointed ears with white rims
			{ "box", { 0.55, 0.36, 0.48 }, on = "skull", face = "top", uv = { 0.6, -0.25 }, sink = 0.08, color = "base", name = "ear", mirror = true,
				taper = { 0.55, 0.65, axis = "y" } },
			{ "box", { 0.36, 0.3, 0.1 }, on = "ear", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "white", mirror = true,
				taper = { 0.55, 1, axis = "y" } },
		},
		Tail = tail,
		ShinF = paws,
		ShinB = paws,
	},
}
