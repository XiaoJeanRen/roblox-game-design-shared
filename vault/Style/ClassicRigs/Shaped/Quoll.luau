-- Quoll (shaped, 2026-11-28 rollout): Animals/Quoll.luau with the shaping pass. Quadruped template.
-- Species notes: small slim long-bodied brown marsupial, belly rising to the rear; short slim legs, front
-- braced, hind bent; slim neck with a cream throat, head over the chest; long pointed muzzle tapering to a pink
-- nose; rounded ears with pink insides; long tail held out and drooping, tapering, spotted near the base.
-- Reads as itself by: bold round white spots on back, sides and tail (numbat: white bands on a black rump), the
-- pink nose, the plain tapering tail (not bushy).
local body = {}
for i, u in { -0.75, -0.4, -0.05, 0.3, 0.65 } do
	local v = (i % 2 == 0) and 0.4 or -0.05
	table.insert(body, { "box", { 0.32, 0.32, 0.14 }, on = "body", face = "right", uv = { u, v }, sink = 0.07, color = "white", mirror = true, bevel = 0.04 })
end
for i, v in { -0.7, -0.25, 0.2, 0.65 } do
	local u = (i % 2 == 0) and 0.35 or -0.35
	table.insert(body, { "box", { 0.32, 0.32, 0.14 }, on = "body", face = "top", uv = { u, v }, sink = 0.07, color = "white", bevel = 0.04 })
end
-- cream belly
table.insert(body, { "box", { 0.8, 1.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.15 }, sink = 0.07, color = "cream" })

-- tail spots on the chain pieces (rel: local +z = up, +y = base end)
local tail = {
	{ "box", { 0.14, 0.16, 0.1 }, { 0.05, 0.2, 0.15 }, "white", rel = "tail" },
	{ "box", { 0.1, 0.16, 0.14 }, { 0.14, -0.25, 0 }, "white", rel = "tail" },
	{ "box", { 0.1, 0.16, 0.14 }, { -0.14, -0.25, 0 }, "white", rel = "tail" },
	{ "box", { 0.14, 0.16, 0.1 }, { -0.04, -0.2, 0.12 }, "white", rel = "tail2" },
	{ "box", { 0.12, 0.14, 0.1 }, { 0.03, 0.1, 0.1 }, "white", rel = "tail3" },
}

return {
	archetype = "Quadruped",
	name = "Quoll",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "5C3820", cream = "EADCC0", white = "FAF6EE", nose = "E89AA0", black = "100C0A", hoof = "4A2C18", eye = "100C0A" },
	body = { len = 3.2, w = 1.2, h = 1.1, tuck = 0.85 },
	leg = { len = 0.85, thick = 0.42, depth = 0.48, hoofH = 0.22, knee = true, kneeAt = 0.5, inset = 0.15, out = 0.08,
		shape = { taper = 0.6, flare = 1.4, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.05, lean = 12, hock = 10 } },
	neck = { len = 0.8, w = 0.72, d = 0.75, angle = 40, at = 0.25, inset = 0.05, taper = 0.88 },
	head = { w = 1.1, h = 0.9, len = 0.95, pitch = 5, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.55, h = 0.45, len = 0.85, v = -0.3, sink = 0.2, taper = { 0.55, { 1, 0.6 } } } },
	tail = { len = 2.6, thick = 0.36, angle = 85, at = 0.3, segments = 3, curve = 8, taper = 0.6 },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.5, 0.5, 0.2 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.12, color = "cream" },
		},
		Head = {
			-- pink nose on the tapered snout tip
			{ "box", { 0.26, 0.2, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.05, color = "nose", mat = "smooth" },
			-- cream chin under the snout (0.2+ thick: shares the skull's bottom plane)
			{ "box", { 0.4, 0.6, 0.2 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.1, color = "cream" },
			-- black eyes with a glint
			{ "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
			-- white spot on the forehead
			{ "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "top", uv = { 0.25, 0.3 }, sink = 0.06, color = "white" },
			-- rounded ears, pink inside
			{ "box", { 0.38, 0.2, 0.38 }, on = "skull", face = "top", uv = { 0.62, -0.4 }, sink = 0.06, color = "base", name = "ear", mirror = true, bevel = 0.08 },
			{ "box", { 0.24, 0.22, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.03, color = "nose", mirror = true },
		},
		Tail = tail,
	},
}
