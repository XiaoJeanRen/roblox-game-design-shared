-- Echidna (v1, 2026-11-27, Opus batch): Quadruped template. Round brown body with a raised dome, covered in thick
-- cream spines with dark tips standing almost upright (placed by loop with gaps, staggered rows), small head with
-- tiny eyes and a long thin smooth tube beak, short strong dark legs with big pale claws, no visible tail.
local body, head, claws = {}, {}, {}
local n = 0

-- one spine: a thick cream shaft out of the face, tilted back a little, with a dark tip box on its end
local function spine(list, host, face, uv, len, rot, axis)
	n += 1
	local name = "s" .. n
	table.insert(list, { "box", { 0.22, 0.22, len }, on = host, face = face, uv = uv, sink = len * 0.35, rot = rot, color = "spine", name = name, mirror = face == "right" or nil })
	local tip = (axis == "x") and { len / 2 - 0.08, 0, 0 } or { 0, len / 2 - 0.08, 0 }
	local size = (axis == "x") and { 0.22, 0.28, 0.28 } or { 0.28, 0.22, 0.28 }
	table.insert(list, { "box", size, tip, "tip", rel = name, mirror = face == "right" or nil })
end

-- raised dome for a round back
table.insert(body, { "box", { 1.8, 2.2, 0.45 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.08, color = "base", name = "dome" })
-- spines on the dome: 3 staggered rows
for r, v in { 0.6, 0, -0.6 } do
	local us = (r % 2 == 0) and { -0.35, 0.35 } or { -0.7, 0, 0.7 }
	for _, u in us do spine(body, "dome", "top", { u, v }, 0.95, { 25, 0, 0 }, "y") end
end
-- spines on the body top rim around the dome
for _, u in { -0.8, -0.27, 0.27, 0.8 } do
	spine(body, "body", "top", { u, 0.85 }, 0.85, { 25, 0, 0 }, "y")
	spine(body, "body", "top", { u, -0.85 }, 0.85, { 30, 0, 0 }, "y")
end
for _, v in { -0.3, 0.3 } do
	spine(body, "body", "top", { -0.88, v }, 0.85, { 25, 0, 0 }, "y")
	spine(body, "body", "top", { 0.88, v }, 0.85, { 25, 0, 0 }, "y")
end
-- spines on the upper flanks, two staggered rows
for _, u in { -0.7, -0.2, 0.3, 0.8 } do spine(body, "body", "right", { u, 0.5 }, 0.8, { 0, -25, 0 }, "x") end
for _, u in { -0.45, 0.05, 0.55 } do spine(body, "body", "right", { u, -0.05 }, 0.7, { 0, -25, 0 }, "x") end
-- a few short spines on the back of the head
for _, u in { -0.5, 0.5 } do spine(head, "skull", "top", { u, -0.45 }, 0.6, { 30, 0, 0 }, "y") end

-- long thin smooth tube beak, a small dark nose end
table.insert(head, { "box", { 0.34, 0.3, 1.6 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.1, color = "beak", mat = "smooth", name = "beak" })
table.insert(head, { "box", { 0.24, 0.2, 0.1 }, on = "beak", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth" })
table.insert(head, { "box", { 0.16, 0.16, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })

-- big pale claws on the dark feet
for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.16, 0.18, 0.34 }, on = "hoof", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Echidna",
	scale = 0.8,
	palette = { base = "5C3F26", spine = "EBDDB6", tip = "2A1C12", beak = "3A2C24", black = "0E0A08", white = "FFFFFF", claw = "EFE6D2", hoof = "2E2018" },
	body = { len = 3.0, w = 2.6, h = 1.8 },
	leg = { len = 0.5, thick = 0.62, depth = 0.66, hoofH = 0.25, out = 0.15, inset = 0.3 },
	neck = { len = 0.8, w = 1.0, d = 0.95, angle = 88, at = -0.1 },
	head = { w = 1.1, h = 0.9, len = 0.8, pitch = 12, up = 0.2, fwd = 0.3 },
	add = { Body = body, Head = head, LegF = claws, LegB = claws },
}
