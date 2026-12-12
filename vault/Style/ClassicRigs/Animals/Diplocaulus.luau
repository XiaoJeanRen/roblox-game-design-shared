-- Diplocaulus (v1, 2026-11-27, Opus batch): Quadruped template. Permian amphibian: low flat salamander body,
-- a very wide flat boomerang head (two swept-back horn wings off the skull sides), short sprawled legs, long tail.
-- Olive with dark spots, pale belly-tone eye patches.
local body, head, tail = {}, {}, {}

-- dark spots on the back, staggered
local back = { { 0.45, 0.7 }, { -0.4, 0.4 }, { 0.35, 0.0 }, { -0.45, -0.35 }, { 0.4, -0.72 } }
for i, p in back do
	table.insert(body, { "box", { 0.32, 0.3 + (i % 2) * 0.1, 0.12 }, on = "body", face = "top", uv = p, sink = 0.06, color = "spot" })
end
for _, u in { -0.55, 0.1, 0.6 } do
	table.insert(body, { "box", { 0.3, 0.22, 0.11 }, on = "body", face = "right", uv = { u, 0.2 }, sink = 0.05, color = "spot", mirror = true })
end

-- boomerang wings: flat plates off the skull sides, swept back (u = forward on side faces)
table.insert(head, { "box", { 1.3, 0.34, 1.4 }, on = "skull", face = "right", uv = { -0.2, 0 }, sink = 0.15, color = "base", rot = { 0, -35, 0 }, name = "wing", mirror = true })
table.insert(head, { "box", { 0.7, 0.24, 0.8 }, on = "wing", face = "right", uv = { -0.3, 0 }, sink = 0.12, color = "base", rot = { 0, -20, 0 }, name = "wingtip", mirror = true })
-- spots on wings
table.insert(head, { "box", { 0.3, 0.3, 0.1 }, on = "wing", face = "top", uv = { 0.1, 0 }, sink = 0.04, color = "spot", mirror = true })
-- small eyes on the skull top, close together near the front, pale patch then pupil
table.insert(head, { "box", { 0.36, 0.36, 0.16 }, on = "skull", face = "top", uv = { 0.35, 0.45 }, sink = 0.06, color = "patch", mat = "smooth", name = "eyepatch", mirror = true })
table.insert(head, { "box", { 0.22, 0.22, 0.2 }, on = "eyepatch", face = "top", uv = { 0, 0 }, sink = 0.08, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "top", uv = { -0.3, 0.3 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- smile
table.insert(head, { "box", { 0.9, 0.07, 0.09 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.03, color = "mouth", mat = "smooth" })

-- long tail stepping down
table.insert(tail, { "box", { 0.42, 0.34, 1.2 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.12, color = "base", name = "tip1" })
table.insert(tail, { "box", { 0.24, 0.2, 0.9 }, on = "tip1", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "base", name = "tip2" })
for _, p in { { 0.3, 0.4 }, { -0.3, -0.3 } } do
	table.insert(tail, { "box", { 0.22, 0.3, 0.11 }, on = "tail", face = "back", uv = p, sink = 0.05, color = "spot" })
end

local toes = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(toes, { "box", { 0.12, 0.12, 0.22 }, on = "hoof", face = "front", uv = { u, -0.4 }, sink = 0.04, color = "toe" })
end

return {
	archetype = "Quadruped",
	name = "Diplocaulus",
	scale = 0.9,
	bevel = 0.1,
	palette = { base = "4E5A26", spot = "232814", toe = "6E6A44", mouth = "1E2210", black = "0A0909", white = "FFFFFF", patch = "C8C090", hoof = "3E4820" },
	body = { len = 3.6, w = 1.5, h = 0.7 },
	leg = { len = 0.35, thick = 0.4, depth = 0.44, hoofH = 0.2, out = 0.6, inset = 0.3 },
	neck = { len = 0.6, w = 1.1, d = 0.6, angle = 92, at = 0.0 },
	head = { w = 1.4, h = 0.5, len = 1.2, pitch = 0, up = 0.15, fwd = 0.3 },
	tail = { len = 2.0, thick = 0.55, angle = 95, at = 0.3 },
	add = { Body = body, Head = head, Tail = tail, LegF = toes, LegB = toes },
}
