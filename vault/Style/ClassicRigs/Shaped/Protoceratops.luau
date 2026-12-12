-- Protoceratops (shaped, 2026-11-28 rollout): Animals/Protoceratops.luau with the shaping pass. Quadruped template.
-- Reads as itself by: no horns at all; a big head with a deep dark parrot beak hooked at the tip; a broad smooth frill
-- swept far back over the neck (darker rim); small and stocky (sheep-sized), sandy with brown back bands; a tall
-- tail with a low ridge along its top.
-- Joints and ends: short legs, front nearly straight, hind bent (thigh forward, shin back); feet with three small
-- pale claws; tail in three pieces thinning to a point.
local head = {
	-- broad frill swept back over the neck, darker rim behind it
	{ "box", { 3.2, 0.36, 1.6 }, on = "skull", face = "top", uv = { 0, -0.7 }, sink = 0.45, rot = { 45, 0, 0 }, color = "base", name = "frill", bevel = 0.1,
		taper = { 0.85, 1, axis = "y" } },
	{ "box", { 3.5, 1.75, 0.18 }, on = "frill", face = "back", uv = { 0, 0.04 }, sink = 0.07, color = "rim", name = "rim", taper = { 0.85, 1, axis = "y" } },
	-- deep parrot beak: upper beak sloping down to the tip, hook hanging from its front edge, lower jaw set back
	{ "box", { 0.8, 0.85, 0.5 }, on = "muzzle", face = "front", uv = { 0, -0.05 }, sink = 0.1, color = "beak", mat = "smooth", name = "beak",
		taper = { 0.65, { 1, 0.4 }, axis = "-z" } },
	{ "box", { 0.5, 0.25, 0.38 }, on = "beak", face = "bottom", uv = { 0, 0.5 }, sink = 0.05, color = "beak", mat = "smooth", taper = { 0.6, 0.45, axis = "-y" } },
	{ "box", { 0.7, 0.6, 0.3 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.1, color = "beak", mat = "smooth" },
	-- eyes on the skull sides: pale patch, pupil, glint
	{ "box", { 0.5, 0.5, 0.1 }, on = "skull", face = "right", uv = { 0.0, 0.2 }, color = "belly", name = "eyepatch", mirror = true },
	{ "box", { 0.3, 0.3, 0.06 }, on = "eyepatch", face = "right", uv = { 0.1, 0 }, sink = 0.02, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.05 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
	{ "box", { 0.16, 0.16, 0.12 }, on = "muzzle", face = "right", uv = { -0.2, 0.35 }, sink = 0.08, color = "black", mat = "smooth", mirror = true },
	-- small rounded cheek bosses (no horns)
	{ "box", { 0.4, 0.36, 0.22 }, on = "skull", face = "right", uv = { -0.15, -0.55 }, sink = 0.06, color = "rim", mirror = true },
}
-- spots on the frill front
for _, p in { { -0.5, 0.3 }, { 0.5, 0.3 } } do
	table.insert(head, { "box", { 0.4, 0.4, 0.12 }, on = "frill", face = "front", uv = p, sink = 0.06, color = "band" })
end

-- brown bands across the back (v = forward on a top face), pale belly
local body = {
	{ "box", { 1.6, 2.9, 0.16 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.08, color = "belly" },
}
for _, v in { 0.45, 0.0, -0.45 } do
	table.insert(body, { "box", { 1.7, 0.35, 0.14 }, on = "body", face = "top", uv = { 0, v }, sink = 0.07, color = "band" })
end

-- tail: a low ridge along the top of each piece (rel: local +y = base end, z = up), bands
local tail = {
	{ "box", { 0.18, 0.95, 0.3 }, { 0, 0, 0.42 }, "band", rel = "tail" },
	{ "box", { 0.16, 0.85, 0.24 }, { 0, 0, 0.3 }, "band", rel = "tail2" },
}

local claws = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.14, 0.14, 0.22 }, on = "hoof", face = "front", uv = { u, 0.0 }, sink = 0.09, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.35 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Protoceratops",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "8C6A3E", band = "5A3E22", belly = "D2C09A", rim = "6E4A2A", beak = "2B2620", claw = "E6DCC4", black = "120F0D", white = "FFFFFF", hoof = "4A3826" },
	body = { len = 3.6, w = 2.1, h = 1.8, tuck = 0.85 },
	leg = { len = 1.15, thick = 0.75, depth = 0.85, hoofH = 0.3, out = 0.05, inset = 0.3, knee = true, kneeAt = 0.5,
		shape = { taper = 0.75, flare = 1.3, shoulder = 0.45, lean = -3, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.8 },
		hind = { thick = 1.15, depth = 1.12, lean = 12, hock = 8 } },
	neck = { len = 0.8, w = 1.3, d = 1.2, angle = 78, at = 0.05, inset = 0.03, taper = 0.9 },
	head = { w = 1.65, h = 1.45, len = 1.6, pitch = 10, up = 0.2, fwd = 0.35,
		muzzle = { w = 1.05, h = 0.95, len = 0.75, v = -0.15, sink = 0.25, taper = { 0.8, { 1, 0.8 } } } },
	tail = { len = 2.4, thick = 0.85, angle = 90, at = 0.3, segments = 3, curve = 6, taper = 0.35 },
	add = { Body = body, Head = head, Tail = tail, ShinF = claws, ShinB = claws },
}
