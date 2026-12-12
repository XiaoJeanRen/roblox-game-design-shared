-- Iguana (v1, 2026-11-27, Opus batch): Quadruped template. Green iguana, green-grey: a tall crest of thin
-- separate spines from the neck down the back onto the tail, a big round pale cheek scale, a flat dewlap hanging
-- under the jaw, sprawled short legs with pale claws, and a long tail with dark bands.
local body, neck, head, tail, claws = {}, {}, {}, {}, {}

table.insert(body, { "box", { 1.2, 3.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })
-- crest spines down the back: thin, tall, with gaps (v = forward on a top face)
local i = 0
for v = 0.85, -0.86, -0.28 do
	i += 1
	local hgt = 0.85 - i * 0.04
	table.insert(body, { "box", { 0.12, 0.16, hgt }, on = "body", face = "top", uv = { 0, v }, sink = 0.05, color = "crest", mat = "smooth" })
end
-- level neck: face "back" points up
for _, v in { -0.45, 0.35 } do
	table.insert(neck, { "box", { 0.14, 0.16, 0.95 }, on = "neck", face = "back", uv = { 0, v }, sink = 0.05, color = "crest", mat = "smooth" })
end

-- eyes on the head sides, nostril bumps, mouth line
table.insert(head, { "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.25, 0.35 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.14, 0.22, 0.1 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.12, 0.12, 0.1 }, on = "muzzle", face = "top", uv = { 0.5, 0.6 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.8, 0.07, 0.09 }, on = "muzzle", face = "right", uv = { -0.2, -0.4 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
-- big round pale cheek scale low on the head side
table.insert(head, { "box", { 0.5, 0.5, 0.14 }, on = "skull", face = "right", uv = { -0.45, -0.4 }, sink = 0.05, color = "cheek", mat = "smooth", mirror = true })
-- flat dewlap hanging under the jaw (bottom face: third number hangs down, v = forward)
table.insert(head, { "box", { 0.14, 1.2, 0.85 }, on = "skull", face = "bottom", uv = { 0, 0.1 }, sink = 0.05, color = "dewlap" })

-- tail: dark wrap-around bands, crest spines on the near half, a thinner tip
for _, y in { -0.9, -0.15, 0.6 } do
	table.insert(tail, { "box", { 0.78, 0.3, 0.78 }, { 0, y, 0 }, "dark", rel = "tail" })
end
for _, v in { 0.75, 0.45 } do
	table.insert(tail, { "box", { 0.12, 0.16, 0.6 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.1, color = "crest", mat = "smooth" })
end
table.insert(tail, { "box", { 0.46, 0.42, 1.8 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.15, color = "base", name = "tip1" })
table.insert(tail, { "box", { 0.26, 0.24, 0.9 }, on = "tip1", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "dark" })

for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.11, 0.1, 0.26 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Iguana",
	scale = 0.95,
	palette = { base = "4A5A3C", dark = "262E1C", belly = "8E9A72", crest = "A8B07E", cheek = "D8DCC0", dewlap = "C2BE72", eye = "D88A2A", claw = "E8E0C8", black = "10120C", hoof = "3E5230" },
	body = { len = 3.6, w = 1.7, h = 1.3 },
	leg = { len = 0.7, thick = 0.6, depth = 0.65, hoofH = 0.28, out = 0.5, inset = 0.3 },
	neck = { len = 1.1, w = 1.2, d = 1.0, angle = 88, at = 0.1 },
	head = { w = 1.3, h = 1.0, len = 1.4, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 1.0, h = 0.62, len = 0.5, v = -0.2, sink = 0.2 } },
	tail = { len = 2.6, thick = 0.7, angle = 96, at = 0.1 },
	add = {
		Body = body,
		Neck = neck,
		Head = head,
		Tail = tail,
		LegF = claws,
		LegB = claws,
	},
}
