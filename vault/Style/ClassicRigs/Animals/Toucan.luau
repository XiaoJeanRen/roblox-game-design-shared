-- Toucan (v1, 2026-11-27): Biped template. Toco-style toucan standing upright: small black body, white-yellow
-- throat and cheeks, blue eye ring, an enormous smooth orange-yellow bill (longer than the head) with a red-orange
-- ridge and a black tip, short blue-grey legs, red undertail patch.
local add = { Head = {}, Neck = {}, Body = {}, Leg = {}, Tail = {} }

-- bill: main block, darker ridge on top, black tip, black base band (all smooth)
table.insert(add.Head, { "box", { 0.95, 0.95, 2.4 }, on = "skull", face = "front", uv = { 0, 0.02 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.7, 2.0, 0.16 }, on = "bill", face = "top", uv = { 0, -0.05 }, sink = 0.06, color = "ridge", mat = "smooth" })
table.insert(add.Head, { "box", { 0.7, 0.6, 0.32 }, on = "bill", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 1.05, 1.05, 0.14 }, on = "skull", face = "front", uv = { 0, 0.02 }, sink = 0.07, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 0.85, 1.9, 0.09 }, on = "bill", face = "bottom", uv = { 0, 0.1 }, sink = 0.04, color = "ridge", mat = "smooth" })
-- throat / cheeks, eye ring, eye
table.insert(add.Head, { "box", { 1.1, 0.72, 0.12 }, on = "skull", face = "right", uv = { 0.3, -0.48 }, sink = 0.06, color = "throat", name = "cheek", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.5, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.45 }, sink = 0.04, color = "ring", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.09 }, on = "ring", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Neck, { "box", { 1.1, 0.7, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "throat" })
table.insert(add.Body, { "box", { 1.5, 0.7, 0.14 }, on = "body", face = "front", uv = { 0, 0.72 }, sink = 0.07, color = "throat", name = "bib" })
table.insert(add.Body, { "box", { 1.5, 0.16, 0.16 }, on = "body", face = "front", uv = { 0, 0.38 }, sink = 0.07, color = "ridge" })

-- red undertail patch
table.insert(add.Body, { "box", { 1.2, 0.5, 0.14 }, on = "body", face = "front", uv = { 0, -0.82 }, sink = 0.07, color = "red" })

-- toes
for _, u in { -0.55, 0.55 } do
	table.insert(add.Leg, { "box", { 0.18, 0.14, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Toucan",
	scale = 0.65,
	palette = { base = "1B1B22", throat = "F7EBA8", bill = "F59A1C", ridge = "E2451E", black = "121216", white = "FFFFFF",
		ring = "3FA7E0", red = "C9262A", feet = "5E7AA8" },
	body = { w = 2.0, h = 2.7, d = 1.9, lean = 12, hipAt = 0.12 },
	leg = { len = 1.2, thick = 0.4, x = 0.55, footLen = 0.9, footH = 0.22, color = "feet" },
	neck = { len = 0.6, w = 1.45, d = 1.45, angle = 0 },
	head = { w = 1.65, h = 1.5, len = 1.6, up = 0.2, fwd = 0.05 },
	arm = { len = 2.3, thick = 0.3, depth = 1.5, at = 0.85, angle = -12 },
	tail = { len = 1.45, w = 1.0, t = 0.35, angle = 18 }, -- 1.8 reached 0.17 under the ground (ground repair 2026-11-27)
	add = add,
}
