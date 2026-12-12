-- Porcupine (v1, 2026-11-27, Opus batch): Quadruped template. Big round very dark body on short legs, covered in
-- long brown quills with cream tips that sweep back (thin tilted boxes placed by loop, staggered rows, longer at
-- the rear), a crest of shorter quills on the head, a short thick quilled tail, and a small blunt brown face.
local body, head, tailParts = {}, {}, {}
local n = 0

-- one quill: a thin shaft standing out of the face, tilted back by `rot`, with a cream tip box wrapping its end
local function quill(list, host, face, uv, len, rot, axis)
	n += 1
	local name = "q" .. n
	table.insert(list, { "box", { 0.13, 0.13, len }, on = host, face = face, uv = uv, sink = len * 0.32, rot = rot, color = "quill", name = name, mirror = face == "right" or nil })
	local tip = (axis == "x") and { len / 2 - 0.2, 0, 0 } or { 0, len / 2 - 0.2, 0 }
	local size = (axis == "x") and { 0.48, 0.19, 0.19 } or { 0.19, 0.48, 0.19 }
	table.insert(list, { "box", size, tip, "tip", rel = name, mirror = face == "right" or nil })
end

-- back: 5 staggered rows, front (v = 0.7) to rear (v = -0.75); rear quills longer
for r, v in { 0.7, 0.35, 0, -0.38, -0.75 } do
	local off = (r % 2 == 0) and 0.17 or 0
	for _, u in { -0.85, -0.51, -0.17, 0.17, 0.51, 0.85 } do
		local uu = u + off
		if math.abs(uu) <= 0.9 then
			quill(body, "body", "top", { uu, v }, 1.5 + r * 0.12, { 55, 0, 0 }, "y")
		end
	end
end
-- upper sides: two staggered rows pointing back and out
for _, u in { 0.55, 0.05, -0.45, -0.85 } do
	quill(body, "body", "right", { u, 0.6 }, 1.6, { 0, -40, 0 }, "x")
end
-- short crest on the back of the head
for _, u in { -0.55, 0.55 } do
	quill(head, "skull", "top", { u, -0.5 }, 0.9, { 50, 0, 0 }, "y")
end
-- quills on the short thick tail
for _, u in { -0.5, 0.5 } do
	quill(tailParts, "tail", "back", { u, 0.1 }, 0.9, { -40, 0, 0 }, "y")
end

table.insert(body, { "box", { 1.7, 2.75, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "face" })
table.insert(head, { "box", { 0.36, 0.26, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" })
table.insert(head, { "box", { 0.24, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.28, 0.22, 0.2 }, on = "skull", face = "top", uv = { 0.78, 0.1 }, sink = 0.08, color = "base", mirror = true })

return {
	archetype = "Quadruped",
	name = "Porcupine",
	scale = 0.85,
	palette = { base = "241C18", face = "6A4E3A", quill = "5E4A3A", tip = "F2EADA", black = "0E0A08", white = "FFFFFF", hoof = "0E0A08" },
	body = { len = 3.6, w = 2.7, h = 2.2 },
	leg = { len = 0.55, thick = 0.65, depth = 0.7, hoofH = 0.22, inset = 0.35 },
	neck = { len = 0.9, w = 1.2, d = 1.1, angle = 85, at = -0.05 },
	head = { w = 1.35, h = 1.15, len = 1.05, pitch = 5, up = 0.2, fwd = 0.3, color = "face",
		muzzle = { w = 0.8, h = 0.6, len = 0.5, v = -0.3, sink = 0.2 } },
	tail = { len = 1.0, thick = 0.7, angle = 120, at = 0.25 },
	add = { Body = body, Head = head, Tail = tailParts },
}
