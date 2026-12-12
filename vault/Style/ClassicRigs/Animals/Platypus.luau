-- Platypus (v1, 2026-11-27, Opus batch): Quadruped template. Low flat brown body on very short legs set wide,
-- a wide flat smooth dark duck bill sticking far out of a small head, tiny eyes high on the head, webbed
-- yellow-tan feet, pale belly, and a broad flat furry tail held level behind.
local body, head, feet = {}, {}, {}

table.insert(body, { "box", { 1.1, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })

-- wide flat smooth duck bill on the skull front, with a lighter lip line and nostrils on top
table.insert(head, { "box", { 1.5, 0.3, 1.15 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill" })
table.insert(head, { "box", { 0.08, 0.08, 0.1 }, on = "bill", face = "top", uv = { 0.15, 0.7 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- tiny eyes on a pale patch
table.insert(head, { "box", { 0.26, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.5 }, sink = 0.04, color = "belly", name = "patch", mirror = true })
table.insert(head, { "box", { 0.15, 0.15, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })

-- webbed feet: a wide flat plate spreading forward from each foot
table.insert(feet, { "box", { 0.95, 0.16, 1.05 }, { 0, -0.05, -0.2 }, "foot", rel = "hoof" })

return {
	archetype = "Quadruped",
	name = "Platypus",
	scale = 0.85,
	palette = { base = "4E2E18", belly = "B48A5E", bill = "2A2628", black = "100C0C", foot = "D6AE5E", hoof = "D6AE5E" },
	body = { len = 3.4, w = 1.9, h = 1.05 },
	leg = { len = 0.35, thick = 0.45, depth = 0.5, hoofH = 0.2, out = 0.4, inset = 0.35 },
	neck = { len = 0.7, w = 1.3, d = 0.8, angle = 95, at = 0.05 },
	head = { w = 1.2, h = 0.85, len = 0.9, pitch = 0, up = 0.15, fwd = 0.3 },
	tail = { len = 1.6, thick = 0.3, angle = 95, at = 0.15 },
	add = {
		Body = body,
		Head = head,
		LegF = feet,
		LegB = feet,
		Tail = {
			{ "box", { 1.5, 1.5, 0.34 }, { 0, -0.1, 0 }, "base", rel = "tail", name = "paddle" },
		},
	},
}
