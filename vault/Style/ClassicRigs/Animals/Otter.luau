-- Otter (v1, 2026-11-27, Opus batch): Quadruped template. Long sleek brown body on short dark legs with webbed
-- feet, a flat wide head with a pale muzzle and throat, tiny side ears, white whiskers, and a long thick tail that
-- tapers in steps to a point.
local head, tail, feet = {}, {}, {}

-- whiskers: thin smooth sticks out of both muzzle sides
for _, v in { 0.2, -0.3 } do
	table.insert(head, { "box", { 0.05, 0.05, 0.5 }, on = "muzzle", face = "right", uv = { 0.2, v }, sink = 0.05, color = "white", mat = "smooth", mirror = true })
end
-- nose, eyes, tiny side ears
table.insert(head, { "box", { 0.4, 0.26, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" })
table.insert(head, { "box", { 0.24, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.45 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.28, 0.26, 0.14 }, on = "skull", face = "right", uv = { -0.55, 0.55 }, sink = 0.05, color = "dark", mirror = true })
-- pale cheeks under the eyes
table.insert(head, { "box", { 1.3, 0.3, 0.12 }, on = "skull", face = "front", uv = { 0, -0.75 }, sink = 0.06, color = "pale" })
-- pale chin and cheek sides
table.insert(head, { "box", { 1.2, 0.7, 0.14 }, on = "skull", face = "bottom", uv = { 0, 0.32 }, sink = 0.07, color = "pale" })
table.insert(head, { "box", { 0.8, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.35, -0.7 }, sink = 0.05, color = "pale", mirror = true })

-- tail tapers in steps: tail box, then two narrower boxes beyond its far end (face "bottom" = far end)
table.insert(tail, { "box", { 0.62, 0.6, 1.1 }, on = "tail", face = "bottom", uv = { 0, 0.1 }, sink = 0.15, color = "base", name = "tip1" })
table.insert(tail, { "box", { 0.38, 0.36, 0.8 }, on = "tip1", face = "bottom", uv = { 0, 0.1 }, sink = 0.1, color = "dark" })

-- webbed feet: a wide flat plate on each foot front
table.insert(feet, { "box", { 0.62, 0.14, 0.2 }, on = "hoof", face = "front", uv = { 0, -0.5 }, sink = 0.05, color = "dark" })

return {
	archetype = "Quadruped",
	name = "Otter",
	scale = 0.85,
	palette = { base = "6B4226", dark = "3A2414", pale = "E8D6B4", light = "9A6A44", black = "121010", white = "FFFFFF", hoof = "3A2414" },
	body = { len = 4.3, w = 1.5, h = 1.25 },
	leg = { len = 0.55, thick = 0.5, depth = 0.56, hoofH = 0.22, out = 0.12, inset = 0.25, color = "dark" },
	neck = { len = 1.3, w = 1.2, d = 1.05, angle = 72, at = 0.15 },
	head = { w = 1.62, h = 1.08, len = 1.1, pitch = 0, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.95, h = 0.5, len = 0.5, v = -0.4, sink = 0.2, color = "pale" } },
	tail = { len = 2.0, thick = 0.85, angle = 86, at = 0.3 },
	add = {
		Body = {
			{ "box", { 1.0, 3.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "light" },
		},
		Neck = {
			-- pale throat on the neck front
			{ "box", { 0.9, 1.0, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "pale" },
		},
		Head = head,
		Tail = tail,
		LegF = feet,
		LegB = feet,
	},
}
