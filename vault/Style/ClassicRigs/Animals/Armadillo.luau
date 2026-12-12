-- Armadillo (v1, 2026-11-27, Opus batch): Quadruped template. Low pink-skinned body under a tan-pink armour shell
-- of two stepped layers crossed by raised darker bands, armour cap on the small head, long pointed snout with a
-- dark nose, tall narrow ears, short legs with claws and a thin tail ringed with armour bands.
local body, tail, claws = {}, {}, {}

-- armour: a wide shell over the body top, a smaller step on it
table.insert(body, { "box", { 2.3, 3.3, 0.5 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.15, color = "shell", name = "shell1" })
table.insert(body, { "box", { 1.7, 2.3, 0.32 }, on = "shell1", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "shell2" })
-- shell skirts hanging over the body sides
table.insert(body, { "box", { 3.1, 0.95, 0.16 }, on = "body", face = "right", uv = { 0, 0.35 }, sink = 0.05, color = "shell", name = "skirt", mirror = true })
-- raised bands across the step and down the skirts (v = forward on top faces, u = forward on side faces)
for _, v in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(body, { "box", { 1.78, 0.22, 0.14 }, on = "shell2", face = "top", uv = { 0, v }, sink = 0.05, color = "band" })
end
for _, u in { -0.75, -0.45, -0.15, 0.15, 0.45, 0.75 } do
	table.insert(body, { "box", { 0.2, 0.99, 0.1 }, on = "skirt", face = "right", uv = { u, 0 }, sink = 0.04, color = "band", mirror = true })
end
-- shell front and back rims
table.insert(body, { "box", { 2.0, 0.3, 0.14 }, on = "shell1", face = "front", uv = { 0, 0 }, sink = 0.06, color = "band" })
table.insert(body, { "box", { 2.0, 0.3, 0.14 }, on = "shell1", face = "back", uv = { 0, 0 }, sink = 0.06, color = "band" })

-- thin tail with armour rings (tail local y runs toward the body)
for _, y in { -0.6, -0.1, 0.4 } do
	table.insert(tail, { "box", { 0.5, 0.16, 0.5 }, { 0, y, 0 }, "band", rel = "tail" })
end

for _, u in { -0.5, 0.5 } do
	table.insert(claws, { "box", { 0.13, 0.13, 0.18 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Armadillo",
	scale = 0.9,
	palette = { base = "C98676", shell = "A8744F", band = "613C2A", black = "141212", white = "FFFFFF", claw = "F0E4CC", hoof = "8E5A4C", inner = "A3545A" },
	body = { len = 3.4, w = 2.0, h = 1.3 },
	leg = { len = 0.6, thick = 0.55, depth = 0.6, hoofH = 0.25, out = 0.12, inset = 0.25 },
	neck = { len = 0.9, w = 0.9, d = 0.9, angle = 95, at = 0.05 },
	head = { w = 1.05, h = 0.9, len = 0.95, pitch = 8, up = 0.2, fwd = 0.3, muzzle = { w = 0.46, h = 0.4, len = 1.25, v = -0.3, sink = 0.2 } },
	tail = { len = 1.8, thick = 0.36, angle = 100, at = 0.25, color = "shell" },
	add = {
		Body = body,
		Head = {
			-- armour cap on the skull
			{ "box", { 0.85, 0.75, 0.16 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.06, color = "shell" },
			{ "box", { 0.24, 0.2, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.24, 0.28, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- tall narrow ears
			{ "box", { 0.3, 0.18, 0.8 }, on = "skull", face = "top", uv = { 0.7, -0.6 }, sink = 0.08, color = "base", name = "ear", mirror = true },
			{ "box", { 0.18, 0.55, 0.1 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.04, color = "inner", mirror = true },
		},
		Tail = tail,
		LegF = claws,
		LegB = claws,
	},
}
