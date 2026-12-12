-- FrilledLizard (v1, 2026-11-27, Opus batch): Quadruped template. Slim brown lizard on thin legs, a huge round frill
-- spread open around the neck (two crossed plates, orange with a red rim), gaping pink mouth with a dropped jaw,
-- and a long thin tail stepping down to a point.
local head, tail, claws = {}, {}, {}

-- gaping mouth: pink inside on the muzzle front, a dropped lower jaw
table.insert(head, { "box", { 0.6, 0.3, 0.14 }, on = "muzzle", face = "front", uv = { 0, -0.2 }, sink = 0.06, color = "mouth", mat = "smooth" })
table.insert(head, { "box", { 0.7, 0.62, 0.16 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.05, rot = { 30, 0, 0 }, color = "base", name = "jaw" })
table.insert(head, { "box", { 0.5, 0.4, 0.1 }, on = "jaw", face = "top", uv = { 0, 0.1 }, sink = 0.04, color = "mouth", mat = "smooth" })
-- eyes on pale patches
table.insert(head, { "box", { 0.32, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, sink = 0.06, color = "pale", name = "eyep", mirror = true })
table.insert(head, { "box", { 0.18, 0.18, 0.1 }, on = "eyep", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.3 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })

-- long thin tail: two narrower steps beyond the far end, dark bands
table.insert(tail, { "box", { 0.3, 0.28, 1.4 }, on = "tail", face = "bottom", uv = { 0, 0.1 }, sink = 0.1, color = "base", name = "tip1" })
table.insert(tail, { "box", { 0.18, 0.16, 1.0 }, on = "tip1", face = "bottom", uv = { 0, 0 }, sink = 0.08, color = "dark" })
for _, y in { -0.6, 0.4 } do
	table.insert(tail, { "box", { 0.5, 0.2, 0.5 }, { 0, y, 0 }, "dark", rel = "tail" })
end

for _, u in { -0.5, 0.5 } do
	table.insert(claws, { "box", { 0.1, 0.1, 0.22 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "FrilledLizard",
	scale = 0.8,
	palette = { base = "5E4430", dark = "3A2A1E", pale = "C8B08A", frill = "C86A1E", rim = "8A2418", mouth = "E89AA0", claw = "D8C8B0", black = "0C0A0A", white = "F6F0E4", hoof = "3A2A1E" },
	body = { len = 2.8, w = 1.2, h = 1.0 },
	leg = { len = 0.9, thick = 0.36, depth = 0.4, hoofH = 0.2, out = 0.3, inset = 0.25 },
	neck = { len = 0.9, w = 0.8, d = 0.75, angle = 80, at = 0.05 },
	head = { w = 0.95, h = 0.75, len = 1.1, pitch = -10, up = 0.15, fwd = 0.25,
		muzzle = { w = 0.75, h = 0.5, len = 0.45, v = 0.0, sink = 0.2 } },
	tail = { len = 2.4, thick = 0.44, angle = 97, at = 0.05 },
	add = {
		Body = {
			{ "box", { 0.8, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
			{ "box", { 0.4, 1.8, 0.12 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.06, color = "dark" },
		},
		Neck = {
			-- huge open frill: two crossed thin plates with a red rim plate behind
			{ "box", { 3.0, 0.14, 2.0 }, { 0, 0.15, 0 }, "frill", rel = "neck", name = "frillA" },
			{ "box", { 2.1, 0.18, 2.8 }, { 0, 0.15, 0 }, "frill", rel = "neck" },
			{ "box", { 3.3, 0.1, 2.3 }, { 0, 0.05, 0 }, "rim", rel = "neck" },
			{ "box", { 2.4, 0.08, 3.1 }, { 0, 0.04, 0 }, "rim", rel = "neck" },
		},
		Head = head,
		Tail = tail,
		LegF = claws,
		LegB = claws,
	},
}
