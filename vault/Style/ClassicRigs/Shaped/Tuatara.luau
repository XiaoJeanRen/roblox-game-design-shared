-- Tuatara (shaped, 2026-11-28 rollout): stocky olive-grey "living fossil". Reads as itself by: a crest of pale
-- triangular spines running from the nape along the back onto the thick tail, large dark eyes on pale rims, a
-- blunt snout with a beak-like overbite, and a thick tail thinning in three pieces; pale speckles.
-- Joints and ends: sturdy sprawled legs, elbow / knee beside the body, lower leg down to a broad foot with three
-- pale pointed claws; short thick neck; snout tapers and drops slightly to the nose; tail tip pointed.
-- Gait: sprawl walk (QuadrupedS).
local body, neck, head, tail, claws = {}, {}, {}, {}, {}

-- a crest spine: a thin pale box tapered to a point (axis = the face's outward direction)
local function spine(list, host, face, uv, w, h, axis)
	table.insert(list, { "box", { 0.14, w, h }, on = host, face = face, uv = uv, sink = 0.08, color = "spine", mat = "smooth",
		taper = { 1, 0.15, axis = axis } })
end
-- crest on the back (top face: v + = forward), tallest at the shoulders
for i, v in { 0.78, 0.45, 0.12, -0.21, -0.54, -0.85 } do
	spine(body, "body", "top", { 0, v }, 0.34, 0.5 - i * 0.03, "y")
end
table.insert(body, { "box", { 1.1, 2.9, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- pale speckles on the flanks and back
for _, s in { { -0.6, 0.3 }, { -0.15, -0.1 }, { 0.3, 0.35 }, { 0.65, -0.05 }, { -0.4, -0.35 }, { 0.15, 0.6 } } do
	table.insert(body, { "box", { 0.16, 0.16, 0.12 }, on = "body", face = "right", uv = s, sink = 0.06, color = "pale", mirror = true })
end
for _, s in { { 0.5, -0.6 }, { 0.45, 0.45 }, { 0.55, -0.05 } } do
	table.insert(body, { "box", { 0.16, 0.16, 0.12 }, on = "body", face = "top", uv = s, sink = 0.06, color = "pale", mirror = true })
end
-- nape crest on the neck (face "back" = up on a forward neck, v + = toward the body)
spine(neck, "neck", "back", { 0, 0.35 }, 0.3, 0.42, "z")
spine(neck, "neck", "back", { 0, -0.2 }, 0.28, 0.36, "z")

-- pale rim, then the large dark eye on it
table.insert(head, { "box", { 0.46, 0.42, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, sink = 0.06, color = "pale", name = "rim", mirror = true })
table.insert(head, { "box", { 0.36, 0.32, 0.1 }, on = "rim", face = "right", uv = { 0, 0 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- mouth line along each side of the skull, overbite tip hanging from the snout front
table.insert(head, { "box", { 0.7, 0.06, 0.1 }, on = "skull", face = "right", uv = { 0.1, -0.55 }, sink = 0.05, color = "dark", mirror = true })
table.insert(head, { "box", { 0.4, 0.14, 0.1 }, on = "muzzle", face = "bottom", uv = { 0, 0.75 }, sink = 0.02, color = "dark", mat = "smooth",
	taper = { 0.7, 1, axis = "-y" } })
-- nostrils
table.insert(head, { "box", { 0.08, 0.08, 0.12 }, on = "muzzle", face = "front", uv = { 0.4, 0.4 }, sink = 0.07, color = "dark", mat = "smooth", mirror = true })
-- pale throat
table.insert(head, { "box", { 0.7, 0.6, 0.14 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" })

-- tail crest: spines on each piece (face "back" = up, v + = toward the body)
-- piece thickness at the base end: 0.8, 0.54, 0.36 (taper 0.3 over 3 pieces)
for _, r in { { "tail", 0.4, 0.3 }, { "tail", -0.2, 0.28 }, { "tail2", 0.4, 0.24 }, { "tail2", -0.2, 0.2 }, { "tail3", 0.35, 0.16 } } do
	spine(tail, r[1], "back", { 0, r[2] }, 0.26, r[3] + 0.06, "z")
end

for _, c in { { -0.6, 0.26 }, { 0, 0.32 }, { 0.6, 0.26 } } do
	table.insert(claws, { "box", { 0.12, 0.12, c[2] }, on = "hoof", face = "front", uv = { c[1], -0.4 }, sink = 0.08, color = "spine", mat = "smooth",
		taper = { 0.35, { 1, 0.35 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Tuatara",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "4A4836", pale = "CFC79C", belly = "A49E78", spine = "E2DAB0", eye = "141210", dark = "23251A", white = "FFFFFF", hoof = "3A3A2A" },
	body = { len = 3.6, w = 1.7, h = 1.05, tuck = 0.85 },
	leg = { len = 0.65, thick = 0.5, depth = 0.56, hoofH = 0.22, out = 0.28, inset = 0.35, knee = true, kneeAt = 0.72,
		shape = { taper = 0.78, flare = 1.25, shoulder = 0.45, splay = 38, shinTaper = 1.1, hoofSlope = 0.6 },
		hind = { thick = 1.12, depth = 1.15, lean = 0, hock = 0 } },
	neck = { len = 0.85, w = 1.05, d = 0.85, angle = 82, at = 0.12, taper = 0.9 },
	head = { w = 1.1, h = 0.8, len = 1.05, pitch = 3, up = 0.2, fwd = 0.25,
		muzzle = { w = 0.85, h = 0.55, len = 0.5, v = -0.2, sink = 0.2, taper = { 0.8, { 1, 0.7 } } } },
	tail = { len = 3.0, thick = 0.8, angle = 98, at = 0.25, segments = 3, curve = 4, taper = 0.3 },
	add = { Body = body, Neck = neck, Head = head, Tail = tail, ShinF = claws, ShinB = claws },
}
