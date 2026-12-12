-- Mongoose (v1, 2026-11-27, Opus batch): Quadruped template. Grey mongoose: long low grizzled grey-brown body (pale
-- and dark speckle flecks by loop), short dark legs, head held high on a raised neck, pointed face stepping down to a
-- dark nose, pale eye rims, small round ears, and a long bushy tail carried level that tapers in steps to a dark tip.
local body, head, tail = {}, {}, {}

-- grizzle flecks: alternating pale and dark small boxes, staggered rows
local i = 0
for _, v in { 0.6, 0.3, 0.0, -0.3, -0.62 } do
	for _, u in { -0.5, 0.45 } do
		i += 1
		local uu = u + ((i % 3) - 1) * 0.08
		table.insert(body, { "box", { 0.2, 0.16, 0.12 }, on = "body", face = "top", uv = { uu, v }, sink = 0.06, color = (i % 2 == 0) and "pale" or "dark" })
	end
end
for k, u in { -0.7, -0.35, 0, 0.35, 0.7 } do
	table.insert(body, { "box", { 0.18, 0.15, 0.12 }, on = "body", face = "right", uv = { u, (k % 2 == 0) and 0.4 or -0.05 }, sink = 0.06, color = (k % 2 == 0) and "dark" or "pale", mirror = true })
end

-- pointed face: muzzle (template) plus a smaller nose block, dark nose
table.insert(head, { "box", { 0.4, 0.3, 0.35 }, on = "muzzle", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "base", name = "snout" })
table.insert(head, { "box", { 0.26, 0.18, 0.12 }, on = "snout", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "nose", mat = "smooth" })
-- pale eye rims with dark eyes and glints
table.insert(head, { "box", { 0.32, 0.3, 0.12 }, on = "skull", face = "front", uv = { 0.58, 0.35 }, sink = 0.06, color = "rim", name = "rim", mirror = true })
table.insert(head, { "box", { 0.22, 0.2, 0.1 }, on = "rim", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- small round ears low on the skull top corners
table.insert(head, { "box", { 0.3, 0.22, 0.24 }, on = "skull", face = "top", uv = { 0.7, -0.45 }, sink = 0.06, color = "base", mirror = true })

-- bushy tail tapering in steps (face "bottom" = far end, face "back" = up on a level tail)
table.insert(tail, { "box", { 0.6, 0.6, 1.0 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.12, color = "base", name = "tip1" })
table.insert(tail, { "box", { 0.4, 0.4, 0.7 }, on = "tip1", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "ear", name = "tip2" })
for k, v in { -0.5, 0.1, 0.6 } do
	table.insert(tail, { "box", { 0.2, 0.16, 0.12 }, on = "tail", face = "back", uv = { (k % 2 == 0) and 0.4 or -0.4, v }, sink = 0.06, color = (k % 2 == 0) and "dark" or "pale" })
end

return {
	archetype = "Quadruped",
	name = "Mongoose",
	scale = 0.8,
	palette = { base = "6E5E48", pale = "9A8A6C", dark = "4A3E30", ear = "2E261E", rim = "C8B890", nose = "2A201C", black = "100D0B", white = "FFFFFF", hoof = "2A221C" },
	body = { len = 3.8, w = 1.3, h = 1.1 },
	leg = { len = 0.7, thick = 0.45, depth = 0.5, hoofH = 0.2, out = 0.12, inset = 0.25, color = "ear" },
	neck = { len = 1.2, w = 0.85, d = 0.9, angle = 38, at = 0.2 },
	head = { w = 1.1, h = 0.9, len = 1.0, pitch = 5, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.65, h = 0.5, len = 0.55, v = -0.3, sink = 0.2 } },
	tail = { len = 1.6, thick = 0.78, angle = 92, at = 0.3 },
	add = { Body = body, Head = head, Tail = tail },
}
