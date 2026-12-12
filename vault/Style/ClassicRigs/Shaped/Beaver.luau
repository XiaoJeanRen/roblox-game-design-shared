-- Beaver (shaped, 2026-11-28 rollout): Animals/Beaver.luau with the shaping pass. Quadruped template.
-- Joints and ends: short legs, front nearly straight with small clawed hands, hind bent (thigh back, foot forward)
-- ending in big flat dark webbed feet; back arched highest over the hips; short thick neck, head low and forward;
-- muzzle narrowing to a black nose; small round ears; tail = short stalk then a wide flat paddle held level.
-- Reads as itself by: the wide flat dark paddle tail with a raised cross-hatch, the two big orange front teeth on a
-- pale muzzle, the arched dark-brown back, the big webbed hind feet (capybara: no tail; nutria: round thin tail).
local body, head, tail, clawsF = {}, {}, {}, {}

-- arched back: two stacked tapered blocks over the hind half
table.insert(body, { "box", { 1.95, 0.42, 2.4 }, { 0, 1.07, 0.3 }, "base", rel = "body", bevel = 0.1, taper = { 0.85, 0.55, axis = "y" } })
table.insert(body, { "box", { 1.45, 0.26, 1.1 }, { 0, 1.38, 0.38 }, "base", rel = "body", bevel = 0.08, taper = { 0.8, 0.5, axis = "y" } })
-- paler belly on the front part of the underside (thick enough to stay attached where the tucked belly rises)
table.insert(body, { "box", { 1.4, 1.7, 0.3 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.22, color = "light" })

-- face: black nose on the muzzle tip, two big orange teeth hanging from the muzzle front, eyes, small round ears
table.insert(head, { "box", { 0.52, 0.3, 0.22 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.08, color = "black", mat = "smooth" })
table.insert(head, { "box", { 0.2, 0.44, 0.14 }, on = "muzzle", face = "front", uv = { 0.2, -0.98 }, sink = 0.09, color = "teeth", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.28, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.45 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.38, 0.32, 0.3 }, on = "skull", face = "top", uv = { 0.8, -0.5 }, sink = 0.08, color = "base", mirror = true,
	taper = { 0.7, 0.7, axis = "y" } })

-- tail: flat paddle on the stalk (rel tail: +y = base end, z = up), narrower at its base, cross-hatch on both faces
table.insert(tail, { "box", { 1.5, 2.0, 0.36 }, { 0, -0.15, 0 }, "scale", rel = "tail", name = "paddle", bevel = 0.08, taper = { 0.7, 1, axis = "y" } })
for _, x in { -0.4, 0, 0.4 } do
	table.insert(tail, { "box", { 0.07, 1.82, 0.46 }, { x, 0, 0 }, "hatch", rel = "paddle" })
end
for _, y in { -0.72, -0.36, 0, 0.36, 0.72 } do
	local f = 1 - 0.3 * (y + 1) / 2
	table.insert(tail, { "box", { 1.5 * f - 0.12, 0.07, 0.46 }, { 0, y, 0 }, "hatch", rel = "paddle" })
end

-- small pale claws on the front hands
for _, u in { -0.55, 0, 0.55 } do
	table.insert(clawsF, { "box", { 0.12, 0.12, 0.2 }, on = "hoof", face = "front", uv = { u, 0.1 }, sink = 0.08, color = "claw", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Beaver",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "472A16", light = "8E6440", black = "120E0C", teeth = "F07E22", scale = "2C2628", hatch = "6E6466", hoof = "2C2628", white = "FFFFFF", claw = "D8C8B0" },
	body = { len = 3.6, w = 2.3, h = 1.9, tuck = 0.85 },
	leg = { len = 0.55, thick = 0.65, depth = 0.7, hoofH = 0.3, inset = 0.3, out = 0.08, knee = true, kneeAt = 0.5,
		shape = { taper = 0.7, flare = 1.35, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.84, hoofSlope = 0.85 },
		hind = { thick = 1.1, depth = 1.1, lean = 12, hock = 10 } },
	neck = { len = 0.9, w = 1.3, d = 1.2, angle = 60, at = 0.15, inset = 0.04, taper = 0.9 },
	head = { w = 1.75, h = 1.4, len = 1.3, pitch = 5, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.15, h = 0.8, len = 0.6, v = -0.3, sink = 0.25, color = "light", taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 2.2, thick = 0.3, angle = 96, at = 0.25, color = "scale" },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
		ShinF = clawsF,
		ShinB = {
			-- big flat webbed hind feet
			{ "box", { 1.0, 0.2, 1.1 }, { 0, -0.03, -0.1 }, "scale", rel = "hoof", bevel = 0.06 },
		},
	},
}
