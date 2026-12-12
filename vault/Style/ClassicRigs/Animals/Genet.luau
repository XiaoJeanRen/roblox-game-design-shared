-- Genet (v1, 2026-11-27, Opus batch): Quadruped template. Common genet: long slim low cat-like body, pale buff coat
-- with rows of dark spots and a dark stripe down the spine, short dark legs, small pointed face with a dark mask and
-- white cheek patches, big upright ears, and a very long level tail banded in pale and dark rings to a dark tip.
local body, head, tail = {}, {}, {}

-- dark spine stripe and rows of dark spots (staggered)
table.insert(body, { "box", { 0.22, 3.4, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" })
for k, u in { -0.75, -0.45, -0.15, 0.15, 0.45, 0.72 } do
	table.insert(body, { "box", { 0.28, 0.24, 0.12 }, on = "body", face = "right", uv = { u, (k % 2 == 0) and 0.4 or 0.05 }, sink = 0.06, color = "dark", mirror = true })
end
for k, u in { -0.6, -0.3, 0.0, 0.3, 0.6 } do
	table.insert(body, { "box", { 0.24, 0.2, 0.12 }, on = "body", face = "right", uv = { u, (k % 2 == 0) and -0.3 or -0.15 }, sink = 0.06, color = "dark", mirror = true })
end
for k, v in { -0.55, -0.1, 0.35 } do
	table.insert(body, { "box", { 0.24, 0.26, 0.12 }, on = "body", face = "top", uv = { (k % 2 == 0) and 0.5 or -0.5, v }, sink = 0.06, color = "dark" })
end

-- pointed face: narrow snout, dark nose, dark mask band, white cheek patches
table.insert(head, { "box", { 0.36, 0.28, 0.4 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.1, color = "base", name = "snout" })
table.insert(head, { "box", { 0.22, 0.16, 0.12 }, on = "snout", face = "front", uv = { 0, 0.25 }, sink = 0.05, color = "nose", mat = "smooth" })
table.insert(head, { "box", { 0.4, 0.42, 0.12 }, on = "skull", face = "front", uv = { 0.5, 0.15 }, sink = 0.06, color = "dark", name = "mask", mirror = true })
table.insert(head, { "box", { 0.24, 0.22, 0.1 }, on = "mask", face = "front", uv = { 0, 0.2 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.3, 0.2, 0.12 }, on = "skull", face = "front", uv = { 0.55, -0.65 }, sink = 0.07, color = "white", mirror = true })
-- big upright pointed-ish ears
table.insert(head, { "box", { 0.42, 0.3, 0.55 }, on = "skull", face = "top", uv = { 0.6, -0.35 }, sink = 0.08, color = "base", name = "ear", mirror = true })
table.insert(head, { "box", { 0.26, 0.14, 0.34 }, on = "ear", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "dark", mirror = true })

-- very long ringed tail: chained segments out the far end (face "bottom"), pale / dark, sizes alternate
local prev = "tail"
for i = 1, 6 do
	local dark = (i % 2 == 1)
	local s = dark and 0.44 or 0.38
	if i == 6 then s = 0.32 end
	table.insert(tail, { "box", { s, s, 0.42 }, on = prev, face = "bottom", uv = { 0, 0 }, sink = 0.04, color = dark and "dark" or "base", name = "ring" .. i })
	prev = "ring" .. i
end

return {
	archetype = "Quadruped",
	name = "Genet",
	scale = 0.75,
	palette = { base = "B8A47E", dark = "2E241C", nose = "1A1412", eye = "3A2A10", white = "F4EEE2", black = "100D0B", hoof = "2A221C" },
	body = { len = 4.0, w = 1.15, h = 1.0 },
	leg = { len = 0.9, thick = 0.38, depth = 0.42, hoofH = 0.2, out = 0.1, inset = 0.25, color = "dark" },
	neck = { len = 0.9, w = 0.7, d = 0.75, angle = 30, at = 0.2 },
	head = { w = 1.0, h = 0.85, len = 0.9, pitch = 5, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.6, h = 0.45, len = 0.4, v = -0.3, sink = 0.2 } },
	tail = { len = 1.0, thick = 0.42, angle = 95, at = 0.3 },
	add = { Body = body, Head = head, Tail = tail },
}
