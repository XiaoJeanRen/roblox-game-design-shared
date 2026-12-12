-- Rat (shaped, 2026-11-28 rollout): Animals/Rat.luau with the shaping pass. Quadruped template.
-- Joints and ends: short legs, front nearly straight, hind bent (thigh back, foot forward), small pink feet; body
-- low in front and hunched high over the hips; short neck, head held low and forward; long muzzle tapering to a
-- pink nose; big round thin ears; long bare tail held out low and thinning to a point.
-- Reads as itself by: the long bare pink tail with darker rings, big round pink-lined ears, the hunched back and
-- the long pointed face with eyes on the head sides (shrew: tiny, much longer snout; mole: black, no eyes).
local body, head, tail = {}, {}, {}

-- hunched back: two stacked tapered blocks over the hind half (high point behind the middle)
table.insert(body, { "box", { 1.45, 0.42, 2.3 }, { 0, 0.83, 0.35 }, "base", rel = "body", bevel = 0.1, taper = { 0.85, 0.55, axis = "y" } })
table.insert(body, { "box", { 1.1, 0.26, 1.05 }, { 0, 1.12, 0.42 }, "base", rel = "body", bevel = 0.08, taper = { 0.8, 0.5, axis = "y" } })
-- paler belly and chest
table.insert(body, { "box", { 1.0, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "belly" })
table.insert(body, { "box", { 1.0, 0.8, 0.14 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "belly" })

-- face: pink nose on the tapered snout tip, eyes on the head sides, whiskers
table.insert(head, { "box", { 0.28, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, -0.15 }, sink = 0.06, color = "pink", mat = "smooth" })
table.insert(head, { "box", { 0.24, 0.24, 0.1 }, on = "skull", face = "right", uv = { 0.5, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.06, 0.06, 0.65 }, on = "muzzle", face = "right", uv = { 0.1, 0.1 }, sink = 0.25, color = "dark", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.06, 0.06, 0.6 }, on = "muzzle", face = "right", uv = { 0.1, -0.35 }, sink = 0.25, rot = { 0, 0, -12 }, color = "dark", mat = "smooth", mirror = true })
-- big round thin ears with pink insides
table.insert(head, { "box", { 0.64, 0.2, 0.64 }, on = "skull", face = "top", uv = { 0.62, -0.45 }, sink = 0.06, color = "base", name = "ear", mirror = true, bevel = 0.08 })
table.insert(head, { "box", { 0.44, 0.42, 0.1 }, on = "ear", face = "front", uv = { 0, 0.05 }, sink = 0.05, color = "pink", mat = "smooth", mirror = true })

-- tail rings: two per chain piece (local +y = base end), width = thickness there + 0.06
local rings = {
	{ "tail", 0.3, 0.367 }, { "tail", -0.25, 0.338 },
	{ "tail2", 0.3, 0.311 }, { "tail2", -0.25, 0.287 },
	{ "tail3", 0.3, 0.266 }, { "tail3", -0.25, 0.246 },
	{ "tail4", 0.3, 0.229 }, { "tail4", -0.25, 0.213 },
}
for _, r in rings do
	table.insert(tail, { "box", { r[3], 0.08, r[3] }, { 0, r[2], 0 }, "ring", rel = r[1] })
end

-- small pink toes high on the foot front
local toes = {}
for _, u in { -0.5, 0, 0.5 } do
	table.insert(toes, { "box", { 0.1, 0.09, 0.12 }, on = "hoof", face = "front", uv = { u, 0.2 }, sink = 0.05, color = "toe", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Rat",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "5E534A", dark = "3E352E", belly = "A09284", pink = "E8A5A5", toe = "F2C6C6", ring = "B9787A", black = "0E0B0A", white = "FFFFFF", hoof = "E8A5A5" },
	body = { len = 3.6, w = 1.6, h = 1.4, tuck = 0.85 },
	leg = { len = 0.55, thick = 0.48, depth = 0.55, hoofH = 0.22, knee = true, kneeAt = 0.5, out = 0.08, inset = 0.3,
		shape = { taper = 0.6, flare = 1.38, shoulder = 0.42, lean = -4, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.1, lean = 14, hock = 12 } },
	neck = { len = 0.8, w = 0.95, d = 0.95, angle = 55, at = 0.2, inset = 0.04, taper = 0.88 },
	head = { w = 1.25, h = 0.95, len = 1.1, pitch = 12, up = 0.15, fwd = 0.35,
		muzzle = { w = 0.8, h = 0.6, len = 1.0, v = -0.25, sink = 0.2, taper = { 0.45, { 1, 0.55 } } } },
	tail = { len = 3.6, thick = 0.32, angle = 78, at = 0.2, segments = 4, curve = -6, taper = 0.45, color = "pink" },
	add = { Body = body, Head = head, Tail = tail, ShinF = toes, ShinB = toes },
}
