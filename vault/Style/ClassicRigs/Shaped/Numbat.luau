-- Numbat (shaped, 2026-11-28 rollout): Animals/Numbat.luau with the shaping pass. Quadruped template.
-- Species notes: small, low, slim marsupial; rusty-red front half, the rear half black crossed by bold white
-- bands over the back and down the sides; short slim legs, front braced, hind bent; slim neck, head over the
-- chest; long pointed snout tapering to a black nose; a black eye stripe with a white line under it; small
-- pointed ears; a long bushy bottle-brush tail held up, grizzled tufts along it.
-- Reads as itself by: the white rump stripes on black (quoll: round white spots), the eye stripe, the raised
-- bottle-brush tail, the slim pointed head.
local body = {
	-- black rear half, tapered underneath like the tucked belly
	{ "box", { 1.28, 1.18, 1.8 }, { 0, 0, 0.86 }, "dark", rel = "body", name = "rear", taper = { 1, { 0.875, 1 }, axis = "z" } },
	-- pale belly under the front half
	{ "box", { 0.6, 1.0, 0.12 }, on = "body", face = "bottom", uv = { 0, 0.35 }, sink = 0.06, color = "cream" },
}
-- white bands over the back and down the sides
for _, z in { 0.3, 0.72, 1.14, 1.52 } do
	table.insert(body, { "box", { 1.36, 0.75, 0.18 }, { 0, 0.26, z }, "white", rel = "body" })
end

local head = {
	-- small black nose on the tapered snout tip
	{ "box", { 0.24, 0.18, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.05, color = "black", mat = "smooth" },
	-- dark eye stripe along the face side, white line below it, the eye on the stripe
	{ "box", { 0.95, 0.2, 0.12 }, on = "skull", face = "right", uv = { 0, 0.3 }, sink = 0.06, color = "black", mirror = true },
	{ "box", { 0.85, 0.12, 0.12 }, on = "skull", face = "right", uv = { 0.05, 0.02 }, sink = 0.06, color = "white", mirror = true },
	{ "box", { 0.26, 0.26, 0.14 }, on = "skull", face = "right", uv = { 0.4, 0.3 }, sink = 0.05, color = "white", name = "ring", mirror = true },
	{ "box", { 0.16, 0.18, 0.08 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	-- pale cheek under the eye line
	{ "box", { 0.5, 0.3, 0.14 }, on = "skull", face = "front", uv = { 0, -0.6 }, sink = 0.07, color = "cream" },
	-- small pointed ears
	{ "box", { 0.36, 0.2, 0.42 }, on = "skull", face = "top", uv = { 0.6, -0.45 }, sink = 0.06, color = "base", mirror = true,
		taper = { 0.3, 0.5, axis = "y" } },
}

-- bottle-brush tail: a fat grizzled tuft on each chain piece, darker between
local tail = {
	{ "box", { 0.8, 0.85, 0.8 }, { 0, -0.05, 0 }, "brush", rel = "tail", bevel = 0.1 },
	{ "box", { 0.85, 0.85, 0.85 }, { 0, -0.05, 0 }, "brush", rel = "tail2", bevel = 0.1 },
	{ "box", { 0.75, 0.8, 0.75 }, { 0, -0.05, 0 }, "brush", rel = "tail3", bevel = 0.1, taper = { 0.7, 0.7, axis = "-y" } },
}

return {
	archetype = "Quadruped",
	name = "Numbat",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "9C4420", dark = "1E1612", white = "F4EEE2", cream = "E8C8A0", brush = "5A4A40", black = "0A0806", hoof = "2A1E18" },
	body = { len = 3.4, w = 1.2, h = 1.1, tuck = 0.9 },
	leg = { len = 0.75, thick = 0.42, depth = 0.48, hoofH = 0.22, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.2,
		shape = { taper = 0.6, flare = 1.4, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 8 } },
	neck = { len = 0.8, w = 0.7, d = 0.75, angle = 50, at = 0.2, inset = 0.04, taper = 0.88 },
	head = { w = 0.95, h = 0.8, len = 0.85, pitch = 10, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.5, h = 0.42, len = 0.9, v = -0.3, sink = 0.2, taper = { 0.55, { 1, 0.6 } } } },
	tail = { len = 2.2, thick = 0.42, angle = 135, at = 0.3, segments = 3, curve = -8, taper = 0.8, color = "dark" },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
	},
}
