-- Dimetrodon (v1, 2026-11-27, Opus batch): Quadruped template. Low grey-brown lizard body on sprawled short legs,
-- a huge tall rounded sail on the back (thin slices stepped to a dome, rusty orange) with dark vertical spine ribs
-- that poke out above its edge, a big head with rows of white teeth along the jaw, and a long tapering tail.
local body, head, tail, claws = {}, {}, {}, {}

table.insert(body, { "box", { 1.4, 3.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })
-- sail: vertical slices stepped to a dome (v = forward on a top face), dark spine ribs on every other slice
local H, step = 3.3, 0.14
local k = 0
for v = -0.84, 0.845, step do
	k += 1
	local h = math.max(0.4, H * math.max(0, 1 - (v / 0.97) ^ 2) ^ 0.35)
	table.insert(body, { "box", { 0.16, 0.33, h }, on = "body", face = "top", uv = { 0, v }, sink = 0.05, color = "sail" })
	if k % 2 == 1 then
		table.insert(body, { "box", { 0.24, 0.1, h + 0.3 }, on = "body", face = "top", uv = { 0, v }, sink = 0.08, color = "rib" })
	end
end

-- eyes high on the head sides with a brow ridge
table.insert(head, { "box", { 0.36, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.2, 0.4 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.16, 0.24, 0.1 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.55, 0.14, 0.18 }, on = "skull", face = "right", uv = { 0.2, 0.8 }, sink = 0.08, color = "dark", mirror = true })
-- mouth line and nostrils
table.insert(head, { "box", { 1.4, 0.08, 0.09 }, on = "skull", face = "right", uv = { 0.2, -0.45 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.14, 0.14, 0.1 }, on = "muzzle", face = "top", uv = { 0.5, 0.6 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- teeth hanging along both sides of the upper jaw (bottom face: third number hangs down, v = forward)
for _, v in { -0.5, 0.0, 0.5 } do
	table.insert(head, { "box", { 0.14, 0.14, 0.26 }, on = "muzzle", face = "bottom", uv = { 0.78, v }, sink = 0.05, color = "tooth", mat = "smooth", mirror = true })
end
table.insert(head, { "box", { 0.16, 0.16, 0.34 }, on = "muzzle", face = "bottom", uv = { 0.35, 0.8 }, sink = 0.05, color = "tooth", mat = "smooth", mirror = true })

-- tail: thinner tip steps (face "bottom" = far end)
table.insert(tail, { "box", { 0.62, 0.55, 1.6 }, on = "tail", face = "bottom", uv = { 0, 0.1 }, sink = 0.15, color = "base", name = "tip1" })
table.insert(tail, { "box", { 0.36, 0.32, 1.1 }, on = "tip1", face = "bottom", uv = { 0, 0.1 }, sink = 0.12, color = "base" })
for _, y in { -0.6, 0.4 } do
	table.insert(tail, { "box", { 0.98, 0.24, 0.98 }, { 0, y, 0 }, "dark", rel = "tail" })
end

for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.13, 0.12, 0.28 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Dimetrodon",
	scale = 0.9,
	palette = { base = "5C5038", dark = "352C1E", belly = "9A8A68", sail = "C4582A", rib = "3A2216", tooth = "F4EEDC", eye = "E0B040", claw = "E8DCC8", black = "120E0A", hoof = "463C2A" },
	body = { len = 4.4, w = 2.0, h = 1.4 },
	leg = { len = 0.7, thick = 0.72, depth = 0.78, hoofH = 0.3, out = 0.5, inset = 0.3 },
	neck = { len = 1.2, w = 1.5, d = 1.2, angle = 92, at = 0.05 },
	head = { w = 1.6, h = 1.3, len = 1.8, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 1.3, h = 0.8, len = 0.7, v = -0.2, sink = 0.2 } },
	tail = { len = 2.6, thick = 0.9, angle = 96, at = 0.05 },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
		LegF = claws,
		LegB = claws,
	},
}
