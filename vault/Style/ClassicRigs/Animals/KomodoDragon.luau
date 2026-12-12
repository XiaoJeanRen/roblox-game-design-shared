-- KomodoDragon (v1, 2026-11-27, Opus batch): Quadruped template. A huge, heavy, low grey-brown lizard: long wide
-- body on short thick legs set wide, a long flat head with a long forked yellow tongue, loose darker folds around
-- the thick neck, paler belly, rows of pale skin spots on the back, pale clawed feet, and a long thick tail
-- stepping down in two narrower boxes.
local body, head, tail, claws = {}, {}, {}, {}

table.insert(body, { "box", { 1.6, 4.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })
-- pale skin spots on the back, staggered rows (v = forward on a top face)
local row = 0
for v = -0.8, 0.81, 0.4 do
	row += 1
	local us = (row % 2 == 1) and { -0.55, 0, 0.55 } or { -0.28, 0.28 }
	for _, u in us do
		table.insert(body, { "box", { 0.3, 0.3, 0.12 }, on = "body", face = "top", uv = { u, v }, sink = 0.06, color = "spot" })
	end
end
-- a darker band low along each flank, clear of the belly
table.insert(body, { "box", { 4.2, 0.24, 0.12 }, on = "body", face = "right", uv = { 0, -0.3 }, sink = 0.06, color = "dark", mirror = true })

-- long forked yellow tongue out of the muzzle front
table.insert(head, { "box", { 0.16, 0.07, 0.75 }, on = "muzzle", face = "front", uv = { 0, -0.55 }, sink = 0.05, color = "tongue", mat = "smooth", name = "tongue" })
table.insert(head, { "box", { 0.07, 0.07, 0.42 }, { 0.11, 0, -0.5 }, "tongue", rel = "tongue", rot = { 0, -28, 0 }, mat = "smooth" })
table.insert(head, { "box", { 0.07, 0.07, 0.42 }, { -0.11, 0, -0.5 }, "tongue", rel = "tongue", rot = { 0, 28, 0 }, mat = "smooth" })
-- mouth line, nostrils, eyes on the head sides with brow ridges
table.insert(head, { "box", { 0.9, 0.07, 0.09 }, on = "muzzle", face = "right", uv = { -0.1, -0.35 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.12, 0.12, 0.1 }, on = "muzzle", face = "top", uv = { 0.45, 0.75 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.36, 0.3, 0.1 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.14, 0.2, 0.1 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.5, 0.12, 0.18 }, on = "skull", face = "right", uv = { 0.2, 0.75 }, sink = 0.08, color = "dark", mirror = true })

-- tail: two narrower steps beyond the far end (face "bottom" = far end), dark bands
table.insert(tail, { "box", { 0.72, 0.62, 1.6 }, on = "tail", face = "bottom", uv = { 0, 0.15 }, sink = 0.15, color = "base", name = "tip1" })
table.insert(tail, { "box", { 0.42, 0.36, 1.2 }, on = "tip1", face = "bottom", uv = { 0, 0.1 }, sink = 0.12, color = "base", name = "tip2" })
for _, y in { -0.9, 0.0, 0.9 } do
	table.insert(tail, { "box", { 1.08, 0.24, 1.08 }, { 0, y, 0 }, "dark", rel = "tail" })
end

for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.13, 0.12, 0.28 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "KomodoDragon",
	scale = 0.88,
	palette = { base = "584836", dark = "362B20", belly = "8A7A62", spot = "7A6A54", tongue = "F2C21A", eye = "C8A040", claw = "E8DCC8", black = "120E0C", hoof = "4A3C2C" },
	body = { len = 5.0, w = 2.4, h = 1.5 },
	leg = { len = 0.65, thick = 0.8, depth = 0.85, hoofH = 0.3, out = 0.5, inset = 0.35 },
	neck = { len = 1.3, w = 1.9, d = 1.25, angle = 92, at = 0.0 },
	head = { w = 1.65, h = 0.9, len = 1.7, pitch = 0, up = 0.15, fwd = 0.3,
		muzzle = { w = 1.25, h = 0.62, len = 0.8, v = -0.2, sink = 0.2 } },
	tail = { len = 3.0, thick = 1.0, angle = 97, at = 0.05 },
	add = {
		Body = body,
		Neck = {
			-- loose neck folds: wrap-around rings a little bigger than the neck
			{ "box", { 1.98, 0.22, 1.33 }, { 0, -0.25, 0 }, "dark", rel = "neck" },
			{ "box", { 1.98, 0.22, 1.33 }, { 0, 0.15, 0 }, "dark", rel = "neck" },
			{ "box", { 1.3, 0.5, 0.2 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.06, color = "belly" },
		},
		Head = head,
		Tail = tail,
		LegF = claws,
		LegB = claws,
	},
}
