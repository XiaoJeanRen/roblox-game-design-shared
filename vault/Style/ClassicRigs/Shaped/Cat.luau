-- Cat (shaped, 2026-11-28 rollout): Animals/Cat.luau with the shaping pass. Quadruped template.
-- Species notes: small house cat - front legs nearly straight with a slight brace, hind bent; small round white
-- paws with toes; compact body with a mild tuck; short neck, big round head carried over the chest; short muzzle;
-- long tail held straight up and hooking forward at the tip (question-mark tail).
-- Reads as itself by: the upright question-mark tail, big head with tall pointed triangle ears (pink insides),
-- grey tabby stripes with the "M" on the forehead, white socks / muzzle / chest, green slit eyes and whiskers.
local stripes = {}
for _, v in { -0.45, -0.05, 0.35 } do
	table.insert(stripes, { "box", { 1.5, 0.32, 0.14 }, on = "body", face = "top", uv = { 0, v }, sink = 0.07, color = "dark" })
end
for _, u in { -0.55, -0.15, 0.25 } do
	table.insert(stripes, { "box", { 0.26, 0.8, 0.14 }, on = "body", face = "right", uv = { u, 0.4 }, sink = 0.07, color = "dark", mirror = true })
end
table.insert(stripes, { "box", { 1.1, 1.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "white" })
table.insert(stripes, { "box", { 1.1, 1.0, 0.14 }, on = "body", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "white" })

local paws = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(paws, { "box", { 0.2, 0.17, 0.15 }, on = "hoof", face = "front", uv = { u, -0.25 }, sink = 0.07, color = "white" })
end
-- tabby bands on the thighs
local legs = {
	{ "box", { 0.3, 0.14, 0.1 }, on = "leg", face = "right", uv = { 0, 0.2 }, sink = 0.05, color = "dark" },
	{ "box", { 0.3, 0.14, 0.1 }, on = "leg", face = "left", uv = { 0, 0.2 }, sink = 0.05, color = "dark" },
}
-- tail chain (3 pieces 1.2 long, ~0.42 / 0.39 thick at their bases): rings
local tail = {
	{ "box", { 0.48, 0.16, 0.48 }, { 0, -0.2, 0 }, "dark", rel = "tail" },
	{ "box", { 0.45, 0.16, 0.45 }, { 0, 0.0, 0 }, "dark", rel = "tail2" },
	{ "box", { 0.42, 0.16, 0.42 }, { 0, 0.25, 0 }, "dark", rel = "tail3" },
}

return {
	archetype = "Quadruped",
	name = "Cat",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "625D5C", dark = "2C2928", white = "EDEDED", pink = "F28CB0", green = "7BD13F", black = "111111", hoof = "EDEDED" },
	body = { len = 3.4, w = 1.75, h = 1.7, tuck = 0.8 },
	leg = { len = 1.5, thick = 0.66, depth = 0.7, hoofH = 0.32, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.35,
		shape = { taper = 0.6, flare = 1.38, shoulder = 0.45, lean = -4, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.05, lean = 15, hock = 17 } },
	neck = { len = 0.9, w = 1.0, d = 1.1, angle = 24, at = 0.3, inset = 0.08, taper = 0.88 },
	head = { w = 2.1, h = 1.75, len = 1.55, pitch = 0, up = 0.25, fwd = 0.35,
		muzzle = { w = 1.05, h = 0.65, len = 0.45, v = -0.45, sink = 0.3, color = "white", taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 3.0, thick = 0.45, angle = 145, at = 0.55, segments = 3, curve = -20, taper = 0.8, tuft = { thick = 0.4, len = 0.5, color = "dark" } },
	add = {
		Body = stripes,
		Neck = {
			{ "box", { 0.7, 0.7, 0.18 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.11, color = "white" },
		},
		Head = {
			-- tall pointed ears: tapered to a point, pink triangle inside
			{ "box", { 0.75, 0.4, 0.8 }, on = "skull", face = "top", uv = { 0.58, -0.25 }, sink = 0.08, color = "base", name = "ear", mirror = true,
				taper = { 0.15, 0.45, axis = "y" } },
			{ "box", { 0.44, 0.5, 0.1 }, on = "ear", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "pink", mat = "smooth", mirror = true,
				taper = { 0.2, 1, axis = "y" } },
			-- tabby "M" on the forehead: three short bars
			{ "box", { 0.14, 0.5, 0.12 }, on = "skull", face = "front", uv = { 0, 0.72 }, sink = 0.06, color = "dark" },
			{ "box", { 0.14, 0.4, 0.12 }, on = "skull", face = "front", uv = { 0.3, 0.76 }, sink = 0.06, color = "dark", mirror = true },
			{ "box", { 1.0, 0.25, 0.14 }, on = "skull", face = "top", uv = { 0, 0.3 }, sink = 0.07, color = "dark" },
			{ "box", { 0.5, 0.55, 0.1 }, on = "skull", face = "front", uv = { 0.48, 0.3 }, color = "green", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.42, 0.06 }, on = "eye", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.08, 0.1, 0.1 }, on = "pupil", face = "front", uv = { 0, 0.55 }, color = "white", mat = "smooth", mirror = true },
			-- pink nose low on the tapered muzzle
			{ "box", { 0.32, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.22 }, sink = 0.06, color = "pink", mat = "smooth" },
			{ "box", { 0.07, 0.2, 0.07 }, on = "muzzle", face = "front", uv = { 0, -0.4 }, sink = 0.03, color = "dark", mat = "smooth" },
			-- whiskers
			{ "box", { 0.07, 0.07, 0.65 }, on = "muzzle", face = "right", uv = { 0, 0.2 }, sink = 0.1, color = "dark", mat = "smooth", mirror = true },
			{ "box", { 0.07, 0.07, 0.65 }, on = "muzzle", face = "right", uv = { 0, -0.3 }, sink = 0.1, rot = { 0, 0, -12 }, color = "dark", mat = "smooth", mirror = true },
		},
		LegF = legs,
		LegB = legs,
		ShinF = paws,
		ShinB = paws,
		Tail = tail,
	},
}
