-- Spinosaurus (v1, 2026-11-27, Opus batch): Quadruped template, walking on all fours. A long grey-blue body with
-- dark stripes, a tall orange-red sail along the back (thin slices with a broad flat-topped hump, dark spine ribs),
-- a long narrow crocodile snout with a nostril bump and teeth, a small head crest, heavier hind legs, a pale belly
-- and a long tail that narrows in two steps with a low fin on top.
local body, head, tail, claws = {}, {}, {}, {}

table.insert(body, { "box", { 1.3, 3.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })
-- sail: vertical slices (v = forward on a top face) with a broad flat-topped hump, dark ribs on every other slice
local H, step = 3.0, 0.14
local k = 0
for v = -0.84, 0.845, step do
	k += 1
	local h = math.max(0.5, H * math.max(0, 1 - (math.abs(v) / 0.97) ^ 2.5) ^ 0.5)
	table.insert(body, { "box", { 0.16, 0.33, h }, on = "body", face = "top", uv = { 0, v }, sink = 0.05, color = "sail" })
	if k % 2 == 1 then
		table.insert(body, { "box", { 0.24, 0.1, h + 0.25 }, on = "body", face = "top", uv = { 0, v }, sink = 0.08, color = "rib" })
	end
end
-- dark stripes down the flanks, clear of the belly
for _, u in { -0.55, -0.15, 0.25, 0.65 } do
	table.insert(body, { "box", { 0.26, 0.8, 0.12 }, on = "body", face = "right", uv = { u, 0.35 }, sink = 0.06, color = "dark", mirror = true })
end

-- long narrow crocodile snout: muzzle from the template, a nostril bump near the tip, a wider rounded tip
table.insert(head, { "box", { 0.82, 0.62, 0.4 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.1, color = "base", name = "tip" })
table.insert(head, { "box", { 0.4, 0.4, 0.2 }, on = "muzzle", face = "top", uv = { 0, 0.15 }, sink = 0.08, color = "base" })
table.insert(head, { "box", { 0.12, 0.12, 0.1 }, on = "tip", face = "top", uv = { 0.45, 0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- mouth line and teeth along both sides of the snout (bottom face: third number hangs down, v = forward)
table.insert(head, { "box", { 1.7, 0.07, 0.09 }, on = "muzzle", face = "right", uv = { 0.1, -0.3 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
for _, v in { -0.6, -0.15, 0.3, 0.7 } do
	table.insert(head, { "box", { 0.12, 0.12, 0.22 }, on = "muzzle", face = "bottom", uv = { 0.75, v }, sink = 0.05, color = "tooth", mat = "smooth", mirror = true })
end
-- eyes high on the head sides with a brow ridge, and a small crest on the head top
table.insert(head, { "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.1, 0.35 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.14, 0.24, 0.1 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.5, 0.14, 0.18 }, on = "skull", face = "right", uv = { 0.1, 0.8 }, sink = 0.08, color = "dark", mirror = true })
table.insert(head, { "box", { 0.18, 0.8, 0.4 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.08, color = "sail" })

-- tail: two narrower steps beyond the far end (face "bottom" = far end), a low fin on top (face "back" = up), bands
table.insert(tail, { "box", { 0.72, 0.64, 1.6 }, on = "tail", face = "bottom", uv = { 0, 0.15 }, sink = 0.15, color = "base", name = "tip1" })
table.insert(tail, { "box", { 0.42, 0.38, 1.2 }, on = "tip1", face = "bottom", uv = { 0, 0.1 }, sink = 0.12, color = "base" })
table.insert(tail, { "box", { 0.22, 2.6, 0.5 }, on = "tail", face = "back", uv = { 0, 0.1 }, sink = 0.05, color = "sail" })
table.insert(tail, { "box", { 0.14, 1.4, 0.35 }, on = "tip1", face = "back", uv = { 0, 0.1 }, sink = 0.05, color = "sail" })
for _, y in { -0.8, 0.4 } do
	table.insert(tail, { "box", { 1.08, 0.24, 1.08 }, { 0, y, 0 }, "dark", rel = "tail" })
end

for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.13, 0.12, 0.28 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Spinosaurus",
	scale = 0.78,
	palette = { base = "46505E", dark = "263040", belly = "A4ACB4", sail = "D8482A", rib = "5A1C10", tooth = "F4EEDC", eye = "E8C040", claw = "E8DCC8", black = "0E0E12", hoof = "343F52" },
	body = { len = 5.4, w = 2.0, h = 1.6 },
	leg = { len = 1.2, thick = 0.75, depth = 0.8, hoofH = 0.32, out = 0.3, inset = 0.35, hind = { thick = 1.2, depth = 1.3, lean = 0 } },
	neck = { len = 1.5, w = 1.3, d = 1.15, angle = 70, at = 0.15 },
	head = { w = 1.25, h = 1.0, len = 1.3, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 0.7, h = 0.55, len = 2.0, v = -0.25, sink = 0.15 } },
	tail = { len = 3.0, thick = 1.0, angle = 96, at = 0.05 },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
		LegF = claws,
		LegB = claws,
	},
}
