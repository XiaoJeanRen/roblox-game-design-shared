-- Otter (shaped, 2026-11-28 rollout): Animals/Otter.luau with the shaping pass. Quadruped template.
-- Species notes: long sleek streamlined body barely tucked, short dark legs (front straight, hind bigger and bent)
-- ending in wide webbed feet; thick neck almost as wide as the head, flowing into a FLAT broad head with a wide
-- blunt pale muzzle; tiny ears on the head sides; white whiskers; long thick tail, as thick as the body at the
-- base and tapering strongly to a point, held out level.
-- Reads as itself by: the flat head and pale throat, the thick tapering rudder tail, the webbed feet and the
-- streamlined neck-to-body line (ferret / weasel: thin tube bodies, small round heads).
local head, feetF, feetB = {}, {}, {}

-- whiskers: thin smooth sticks out of both muzzle sides
for _, v in { 0.2, -0.3 } do
	table.insert(head, { "box", { 0.05, 0.05, 0.5 }, on = "muzzle", face = "right", uv = { 0.2, v }, sink = 0.1, color = "white", mat = "smooth", mirror = true })
end
-- nose, eyes high on the flat head, tiny side ears
table.insert(head, { "box", { 0.38, 0.22, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" })
table.insert(head, { "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.26, 0.22, 0.14 }, on = "skull", face = "right", uv = { -0.55, 0.5 }, sink = 0.05, color = "dark", mirror = true, bevel = 0.05 })
-- pale chin and cheek sides
table.insert(head, { "box", { 1.2, 0.7, 0.2 }, on = "skull", face = "bottom", uv = { 0, 0.32 }, sink = 0.1, color = "pale" })
table.insert(head, { "box", { 0.8, 0.26, 0.12 }, on = "skull", face = "right", uv = { 0.35, -0.65 }, sink = 0.05, color = "pale", mirror = true })

-- webbed feet: a flat web fanning out from the paw front (narrow at the paw, wide at the toes), toe lines on it
local function web(w)
	return {
		{ "box", { w, 0.1, 0.3 }, on = "hoof", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "dark", name = "web", taper = { 0.7, 1, axis = "z" } },
		{ "box", { 0.07, 0.11, 0.2 }, on = "web", face = "top", uv = { -0.6, 0 }, sink = 0.08, color = "toe" },
		{ "box", { 0.07, 0.11, 0.2 }, on = "web", face = "top", uv = { 0, 0 }, sink = 0.08, color = "toe" },
		{ "box", { 0.07, 0.11, 0.2 }, on = "web", face = "top", uv = { 0.6, 0 }, sink = 0.08, color = "toe" },
	}
end
feetF, feetB = web(0.62), web(0.7)

return {
	archetype = "Quadruped",
	name = "Otter",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "6B4226", dark = "3A2414", pale = "E8D6B4", light = "9A6A44", toe = "52341E", black = "121010", white = "FFFFFF", hoof = "3A2414" },
	body = { len = 4.3, w = 1.5, h = 1.2, tuck = 0.9 },
	leg = { len = 0.55, thick = 0.5, depth = 0.56, hoofH = 0.22, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.28, color = "dark",
		shape = { taper = 0.62, flare = 1.38, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.1, depth = 1.1, lean = 12, hock = 10 } },
	neck = { len = 1.0, w = 1.1, d = 0.95, angle = 45, at = 0.25, inset = 0.03, taper = 0.9 },
	head = { w = 1.55, h = 0.85, len = 1.05, pitch = 0, up = 0.1, fwd = 0.3,
		muzzle = { w = 1.0, h = 0.48, len = 0.45, v = -0.35, sink = 0.2, color = "pale", taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 2.4, thick = 0.85, angle = 95, at = 0.3, segments = 3, curve = 4, taper = 0.35 },
	add = {
		Body = {
			{ "box", { 1.0, 3.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "light" },
		},
		Neck = {
			-- pale throat on the neck front
			{ "box", { 0.85, 0.95, 0.2 }, on = "neck", face = "front", uv = { 0, 0.05 }, sink = 0.12, color = "pale" },
		},
		Head = head,
		ShinF = feetF,
		ShinB = feetB,
	},
}
