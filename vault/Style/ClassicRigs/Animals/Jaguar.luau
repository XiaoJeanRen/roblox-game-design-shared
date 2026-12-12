-- Jaguar (v1, 2026-11-27, Opus batch): Quadruped template. Stocky, heavy big cat: short thick body, very big broad
-- head with a wide pale muzzle, thick legs, long tail with dark rings. Golden coat with large open rosettes (dark
-- ring of four bars around a darker-gold centre with a dark dot), pale belly and throat.
local body, head, legs, tail = {}, {}, {}, {}

-- large rosettes on the body sides (mirrored): dark square, darker-gold centre, dark centre dot
for _, uv in { { -0.6, 0.45 }, { 0.0, 0.5 }, { 0.6, 0.45 }, { -0.3, -0.1 }, { 0.3, -0.1 }, { -0.6, -0.55 }, { 0.6, -0.55 } } do
	table.insert(body, { "box", { 0.6, 0.55, 0.14 }, on = "body", face = "right", uv = uv, sink = 0.07, color = "dark", mirror = true })
	table.insert(body, { "box", { 0.34, 0.3, 0.22 }, on = "body", face = "right", uv = uv, sink = 0.09, color = "inner", mirror = true })
	table.insert(body, { "box", { 0.1, 0.1, 0.3 }, on = "body", face = "right", uv = uv, sink = 0.1, color = "dark", mirror = true })
end
for _, uv in { { -0.5, -0.55 }, { 0.5, -0.15 }, { -0.45, 0.25 }, { 0.45, 0.6 } } do
	table.insert(body, { "box", { 0.55, 0.6, 0.14 }, on = "body", face = "top", uv = uv, sink = 0.07, color = "dark" })
	table.insert(body, { "box", { 0.3, 0.34, 0.22 }, on = "body", face = "top", uv = uv, sink = 0.09, color = "inner" })
end
-- pale belly and chest
table.insert(body, { "box", { 1.3, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" })
table.insert(body, { "box", { 1.1, 0.8, 0.14 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "pale" })

-- solid spots on the big head
for _, uv in { { -0.5, 0.15 }, { 0.5, 0.15 }, { 0, -0.4 }, { -0.2, 0.5 }, { 0.25, 0.55 } } do
	table.insert(head, { "box", { 0.22, 0.22, 0.12 }, on = "skull", face = "top", uv = uv, sink = 0.05, color = "dark" })
end
table.insert(head, { "box", { 0.24, 0.24, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, sink = 0.05, color = "dark", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.12 }, on = "skull", face = "right", uv = { -0.3, -0.2 }, sink = 0.05, color = "dark", mirror = true })

-- spots on the thick legs
table.insert(legs, { "box", { 0.24, 0.24, 0.1 }, on = "leg", face = "front", uv = { -0.3, 0.3 }, sink = 0.04, color = "dark" })
table.insert(legs, { "box", { 0.22, 0.22, 0.1 }, on = "leg", face = "front", uv = { 0.35, -0.1 }, sink = 0.04, color = "dark" })

-- tail: dark rings and a dark tip
for _, s in { 0.9, 1.6, 2.3 } do
	table.insert(tail, { "box", { 0.58, 0.58, 0.22 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = s, color = "dark" })
end
table.insert(tail, { "box", { 0.56, 0.56, 0.45 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "dark" })

return {
	archetype = "Quadruped",
	name = "Jaguar",
	scale = 0.95,
	palette = { base = "B06E1C", pale = "EADBB8", dark = "1E140C", inner = "754310", black = "120C08", white = "FFFFFF",
		eye = "C9B02E", nose = "9E5448", hoof = "A87228" },
	body = { len = 3.8, w = 2.0, h = 1.7 },
	leg = { len = 1.1, thick = 0.8, depth = 0.85, hoofH = 0.3 },
	neck = { len = 1.0, w = 1.5, d = 1.5, angle = 50, at = 0.25 },
	head = { w = 2.1, h = 1.6, len = 1.6, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 1.3, h = 0.75, len = 0.6, v = -0.4, sink = 0.3, color = "pale" } },
	tail = { len = 3.4, thick = 0.48, angle = 70, at = 0.3 },
	add = {
		Body = body,
		Neck = {
			{ "box", { 1.0, 1.0, 0.16 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.08, color = "pale" },
			{ "box", { 0.36, 0.36, 0.12 }, on = "neck", face = "right", uv = { 0, 0.2 }, sink = 0.05, color = "dark", mirror = true },
		},
		Head = (function()
			local h = head
			table.insert(h, { "box", { 0.44, 0.3, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "nose", mat = "smooth" })
			table.insert(h, { "box", { 0.1, 0.34, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, sink = 0.0, color = "dark", mat = "smooth" })
			table.insert(h, { "box", { 0.42, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
			table.insert(h, { "box", { 0.12, 0.28, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true })
			-- small round ears with dark backs
			table.insert(h, { "box", { 0.46, 0.18, 0.38 }, on = "skull", face = "top", uv = { 0.65, -0.3 }, sink = 0.05, color = "base", name = "ear", mirror = true })
			table.insert(h, { "box", { 0.34, 0.26, 0.08 }, on = "ear", face = "back", uv = { 0, 0 }, sink = 0.02, color = "dark", mirror = true })
			return h
		end)(),
		LegF = legs,
		LegB = legs,
		Tail = tail,
	},
}
