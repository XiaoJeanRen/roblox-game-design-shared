-- Crocodile (v1, 2026-11-27, Opus batch): Quadruped template. Very long and low: dark green body with a pale
-- yellow belly, short splayed legs with claws, level head with a long flat snout and white teeth along both
-- sides, eye bumps on the skull top, two rows of dark back ridges running down a thick tapering tail.
local body, tail, head, claws = {}, {}, {}, {}

-- back ridges: two rows of 45-degree boxes on the body top (v positive = forward)
for i = 0, 6 do
	local v = 0.8 - i * 0.26
	for _, u in { -0.45, 0.45 } do
		table.insert(body, { "box", { 0.24, 0.36, 0.36 }, on = "body", face = "top", uv = { u, v }, sink = 0.18, rot = { 45, 0, 0 }, color = "dark" })
	end
end
-- pale belly panel
table.insert(body, { "box", { 1.5, 4.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })

-- tail: back face points up (tail box is turned about X), v positive = toward the body
for i = 0, 5 do
	local v = 0.8 - i * 0.3
	table.insert(tail, { "box", { 0.22, 0.32, 0.32 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.16, rot = { 45, 0, 0 }, color = "dark" })
end
table.insert(tail, { "box", { 0.62, 0.56, 1.3 }, on = "tail", face = "bottom", uv = { 0, 0.1 }, sink = 0.1, color = "base", name = "tip" })
table.insert(tail, { "box", { 0.2, 0.3, 0.3 }, on = "tip", face = "back", uv = { 0, 0 }, sink = 0.15, rot = { 45, 0, 0 }, color = "dark" })

-- teeth along both sides of the snout, poking below its edge (u = forward on side faces)
for i = 0, 5 do
	local u = -0.75 + i * 0.3
	table.insert(head, { "box", { 0.13, 0.24, 0.1 }, on = "muzzle", face = "right", uv = { u, -0.9 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
end
-- mouth line
table.insert(head, { "box", { 2.2, 0.07, 0.08 }, on = "muzzle", face = "right", uv = { -0.05, -0.45 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
-- nostrils on the snout tip
table.insert(head, { "box", { 0.16, 0.16, 0.1 }, on = "muzzle", face = "top", uv = { 0.3, 0.8 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- eye bumps on the skull top with yellow eyes and slit pupils
table.insert(head, { "box", { 0.5, 0.5, 0.42 }, on = "skull", face = "top", uv = { 0.5, -0.1 }, sink = 0.1, color = "base", name = "bump", mirror = true })
table.insert(head, { "box", { 0.36, 0.3, 0.1 }, on = "bump", face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.26, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })

for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.14, 0.14, 0.18 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Crocodile",
	scale = 0.88,
	palette = { base = "3B5A24", dark = "1E3314", belly = "D8CC86", black = "121212", white = "FFFFFF", eye = "F2C230", claw = "E8DFC4", hoof = "2E5220" },
	body = { len = 5.0, w = 2.3, h = 1.3 },
	leg = { len = 0.7, thick = 0.75, depth = 0.8, hoofH = 0.3, out = 0.3, inset = 0.3 },
	neck = { len = 1.0, w = 1.75, d = 1.1, angle = 90, at = 0 },
	head = { w = 1.85, h = 0.95, len = 1.4, pitch = 0, up = 0.05, fwd = 0.22, muzzle = { w = 1.3, h = 0.55, len = 2.4, v = -0.3, sink = 0.2 } },
	tail = { len = 3.8, thick = 1.0, angle = 96, at = 0.1 },
	add = { Body = body, Head = head, Tail = tail, LegF = claws, LegB = claws },
}
