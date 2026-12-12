-- Leopard (v1, 2026-11-27, Opus batch): Quadruped template. Low, sleek, long-bodied cat, smaller and lower than
-- the Lion and Tiger: short legs, small head with small round ears, golden coat covered in dark rosettes (a dark
-- square with a darker-gold centre, made in a loop), pale belly and throat, very long low tail curling up at the tip.
local body, head, legs, tail = {}, {}, {}, {}

-- rosettes on the body sides (mirrored) and top
for _, uv in { { -0.7, 0.5 }, { -0.25, 0.55 }, { 0.2, 0.5 }, { 0.65, 0.55 }, { -0.5, -0.05 }, { -0.02, 0.0 }, { 0.45, -0.05 }, { 0.8, -0.1 },
	{ -0.7, -0.55 }, { -0.25, -0.5 }, { 0.2, -0.55 }, { 0.65, -0.55 } } do
	table.insert(body, { "box", { 0.46, 0.42, 0.14 }, on = "body", face = "right", uv = uv, sink = 0.07, color = "dark", mirror = true })
	table.insert(body, { "box", { 0.2, 0.18, 0.24 }, on = "body", face = "right", uv = uv, sink = 0.09, color = "inner", mirror = true })
end
for _, uv in { { -0.5, -0.6 }, { 0.5, -0.25 }, { -0.5, 0.1 }, { 0.5, 0.45 }, { -0.45, 0.7 } } do
	table.insert(body, { "box", { 0.42, 0.46, 0.14 }, on = "body", face = "top", uv = uv, sink = 0.07, color = "dark" })
	table.insert(body, { "box", { 0.18, 0.2, 0.24 }, on = "body", face = "top", uv = uv, sink = 0.09, color = "inner" })
end
-- pale belly and chest
table.insert(body, { "box", { 1.1, 3.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" })
table.insert(body, { "box", { 0.9, 0.7, 0.14 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "pale" })

-- small solid spots on the head top and cheeks
for _, uv in { { -0.45, 0.1 }, { 0.45, 0.1 }, { 0, -0.35 } } do
	table.insert(head, { "box", { 0.18, 0.18, 0.12 }, on = "skull", face = "top", uv = uv, sink = 0.05, color = "dark" })
end
table.insert(head, { "box", { 0.18, 0.18, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, sink = 0.05, color = "dark", mirror = true })
for _, uv in { { -0.15, 0.82 }, { 0.15, 0.72 }, { 0, 0.62 } } do
	table.insert(head, { "box", { 0.12, 0.12, 0.1 }, on = "skull", face = "front", uv = uv, sink = 0.04, color = "dark" })
end

-- spots on the legs (legs are built once per side already)
table.insert(legs, { "box", { 0.18, 0.18, 0.1 }, on = "leg", face = "front", uv = { -0.3, 0.3 }, sink = 0.04, color = "dark" })
table.insert(legs, { "box", { 0.16, 0.16, 0.1 }, on = "leg", face = "front", uv = { 0.35, -0.15 }, sink = 0.04, color = "dark" })

-- tail: rings toward the end and a dark tip curling up
for _, s in { 0.7, 1.3 } do
	table.insert(tail, { "box", { 0.5, 0.5, 0.2 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = s, color = "dark" })
end
table.insert(tail, { "box", { 0.46, 0.46, 0.5 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "dark" })

return {
	archetype = "Quadruped",
	name = "Leopard",
	scale = 0.85,
	palette = { base = "CC8428", pale = "F3E6C6", dark = "241810", inner = "8A5016", black = "120C08", white = "FFFFFF",
		eye = "B9C23A", nose = "B5685A", hoof = "C98C34" },
	body = { len = 4.6, w = 1.6, h = 1.4 },
	leg = { len = 1.15, thick = 0.62, depth = 0.7, hoofH = 0.3 },
	neck = { len = 1.2, w = 1.2, d = 1.3, angle = 55, at = 0.25 },
	head = { w = 1.5, h = 1.25, len = 1.3, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 0.9, h = 0.6, len = 0.5, v = -0.4, sink = 0.3, color = "pale" } },
	tail = { len = 3.6, thick = 0.4, angle = 75, at = 0.3 },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.8, 0.9, 0.16 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.08, color = "pale" },
			{ "box", { 0.3, 0.3, 0.12 }, on = "neck", face = "right", uv = { 0, 0.2 }, sink = 0.05, color = "dark", mirror = true },
		},
		Head = (function()
			local h = head
			table.insert(h, { "box", { 0.34, 0.24, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "nose", mat = "smooth" })
			table.insert(h, { "box", { 0.08, 0.3, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, sink = 0.0, color = "dark", mat = "smooth" })
			table.insert(h, { "box", { 0.36, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
			table.insert(h, { "box", { 0.1, 0.24, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true })
			-- dark tear line under each eye
			table.insert(h, { "box", { 0.08, 0.3, 0.08 }, on = "skull", face = "front", uv = { 0.38, -0.3 }, sink = 0.03, color = "dark", mat = "smooth", mirror = true })
			-- small round ears: low wide plates, dark backs
			table.insert(h, { "box", { 0.42, 0.16, 0.36 }, on = "skull", face = "top", uv = { 0.6, -0.3 }, sink = 0.05, color = "base", name = "ear", mirror = true })
			table.insert(h, { "box", { 0.3, 0.24, 0.08 }, on = "ear", face = "back", uv = { 0, 0 }, sink = 0.02, color = "dark", mirror = true })
			return h
		end)(),
		LegF = legs,
		LegB = legs,
		Tail = tail,
	},
}
