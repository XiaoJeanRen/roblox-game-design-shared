-- GilaMonster (v1, 2026-11-27, Opus batch): Quadruped template. A fat, low lizard: wide body on short stubby legs,
-- a blunt rounded head, a thick short fat tail, black bead skin with bold orange-pink blotches and tail bands.
local body, head, tail, claws = {}, {}, {}, {}

table.insert(body, { "box", { 1.4, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pink" })
-- orange-pink blotches on the back, staggered rows with gaps
local row = 0
for v = -0.75, 0.76, 0.5 do
	row += 1
	local us = (row % 2 == 1) and { -0.5, 0.5 } or { 0 }
	for _, u in us do
		table.insert(body, { "box", { 0.62, 0.5, 0.12 }, on = "body", face = "top", uv = { u, v }, sink = 0.06, color = "pink" })
	end
end
-- side blotches
for _, u in { -0.5, 0.35 } do
	table.insert(body, { "box", { 0.6, 0.4, 0.12 }, on = "body", face = "right", uv = { u, 0.1 }, sink = 0.06, color = "orange", mirror = true })
end

-- blunt head: black nose spot, mouth line, small dark eyes on pink patches, a pink cap blotch
table.insert(head, { "box", { 0.9, 0.07, 0.09 }, on = "muzzle", face = "right", uv = { -0.1, -0.35 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.12, 0.12, 0.1 }, on = "muzzle", face = "top", uv = { 0.45, 0.7 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.36, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, sink = 0.06, color = "pink", name = "eyep", mirror = true })
table.insert(head, { "box", { 0.18, 0.18, 0.1 }, on = "eyep", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.3 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.6, 0.5, 0.12 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.06, color = "pink" })
-- dark forked tongue tip just out of the mouth
table.insert(head, { "box", { 0.14, 0.06, 0.3 }, on = "muzzle", face = "front", uv = { 0, -0.55 }, sink = 0.05, color = "tongue", mat = "smooth" })

-- fat tail: one stub beyond the far end, pink bands wrapping it
table.insert(tail, { "box", { 0.6, 0.55, 0.6 }, on = "tail", face = "bottom", uv = { 0, 0.1 }, sink = 0.12, color = "base", name = "tip1" })
for _, y in { -0.35, 0.3 } do
	table.insert(tail, { "box", { 1.08, 0.26, 0.98 }, { 0, y, 0 }, "pink", rel = "tail" })
end

for _, u in { -0.5, 0, 0.5 } do
	table.insert(claws, { "box", { 0.13, 0.12, 0.24 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "GilaMonster",
	scale = 0.8,
	palette = { base = "1A1614", pink = "C8603E", orange = "B85A2A", tongue = "3A2A3A", claw = "C8B8A8", black = "0C0A0A", white = "F6F0E4", hoof = "2A2420" },
	body = { len = 3.2, w = 2.0, h = 1.3 },
	leg = { len = 0.45, thick = 0.7, depth = 0.75, hoofH = 0.25, out = 0.45, inset = 0.3 },
	neck = { len = 0.7, w = 1.5, d = 1.05, angle = 92, at = 0.0 },
	head = { w = 1.4, h = 0.9, len = 1.0, pitch = 0, up = 0.2, fwd = 0.25,
		muzzle = { w = 1.1, h = 0.66, len = 0.4, v = -0.15, sink = 0.2 } },
	tail = { len = 1.4, thick = 0.9, angle = 97, at = 0.05 },
	add = {
		Body = body,
		Neck = {
			{ "box", { 1.58, 0.24, 1.13 }, { 0, 0, 0 }, "pink", rel = "neck" },
		},
		Head = head,
		Tail = tail,
		LegF = claws,
		LegB = claws,
	},
}
