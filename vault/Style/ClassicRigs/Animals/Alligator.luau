-- Alligator (v1, 2026-11-27, Opus batch): Quadruped template. Long, low and heavy: very dark olive body, short
-- sprawled legs, a broad rounded U-shaped snout (wide muzzle with a narrower rounded cap on its tip, unlike the
-- Crocodile's narrow one), few teeth showing, eye bumps, three staggered rows of back ridges, a thick tail.
local body, tail, head, claws = {}, {}, {}, {}

-- back ridges: centre row plus two staggered side rows (v positive = forward)
for i = 0, 5 do
	local v = 0.75 - i * 0.3
	table.insert(body, { "box", { 0.2, 0.3, 0.3 }, on = "body", face = "top", uv = { 0, v }, sink = 0.15, rot = { 45, 0, 0 }, color = "dark" })
	for _, u in { -0.6, 0.6 } do
		table.insert(body, { "box", { 0.18, 0.26, 0.26 }, on = "body", face = "top", uv = { u, v - 0.15 }, sink = 0.13, rot = { 45, 0, 0 }, color = "dark" })
	end
end
-- dull cream belly panel
table.insert(body, { "box", { 1.7, 3.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })

-- tail ridges (tail box turned: back face points up, v positive = toward the body)
for i = 0, 5 do
	local v = 0.8 - i * 0.3
	table.insert(tail, { "box", { 0.24, 0.32, 0.32 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.16, rot = { 45, 0, 0 }, color = "dark" })
end
table.insert(tail, { "box", { 0.72, 0.66, 1.2 }, on = "tail", face = "bottom", uv = { 0, 0.1 }, sink = 0.1, color = "base", name = "tip" })
table.insert(tail, { "box", { 0.22, 0.3, 0.3 }, on = "tip", face = "back", uv = { 0, 0 }, sink = 0.15, rot = { 45, 0, 0 }, color = "dark" })

-- broad rounded snout: narrower cap on the muzzle tip
table.insert(head, { "box", { 1.3, 0.5, 0.3 }, on = "muzzle", face = "front", uv = { 0, 0.05 }, sink = 0.05, color = "base", name = "cap" })
-- a few upper teeth along the sides (u = forward on side faces)
for i = 0, 3 do
	local u = -0.6 + i * 0.4
	table.insert(head, { "box", { 0.12, 0.2, 0.1 }, on = "muzzle", face = "right", uv = { u, -0.85 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
end
table.insert(head, { "box", { 1.6, 0.07, 0.08 }, on = "muzzle", face = "right", uv = { -0.05, -0.45 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
-- nostril bump on the cap top
table.insert(head, { "box", { 0.18, 0.16, 0.12 }, on = "cap", face = "top", uv = { 0.3, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- eye bumps with pale-green eyes and slit pupils
table.insert(head, { "box", { 0.52, 0.5, 0.44 }, on = "skull", face = "top", uv = { 0.5, -0.15 }, sink = 0.1, color = "base", name = "bump", mirror = true })
table.insert(head, { "box", { 0.38, 0.3, 0.1 }, on = "bump", face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.26, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })

for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.14, 0.14, 0.18 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Alligator",
	scale = 0.9,
	palette = { base = "2C3518", dark = "151B0C", belly = "B8B08A", black = "101010", white = "FFFFFF", eye = "C8D25A", claw = "D8D0B4", hoof = "3A4622" },
	body = { len = 4.6, w = 2.5, h = 1.1 },
	leg = { len = 0.55, thick = 0.8, depth = 0.85, hoofH = 0.3, out = 0.45, inset = 0.3 },
	neck = { len = 1.1, w = 1.8, d = 0.95, angle = 90, at = 0 },
	head = { w = 2.0, h = 0.9, len = 1.3, pitch = 0, up = 0.13, fwd = 0.22, muzzle = { w = 1.7, h = 0.55, len = 1.9, v = -0.3, sink = 0.2 } },
	tail = { len = 4.0, thick = 1.1, angle = 96, at = 0.1 },
	add = { Body = body, Head = head, Tail = tail, LegF = claws, LegB = claws },
}
