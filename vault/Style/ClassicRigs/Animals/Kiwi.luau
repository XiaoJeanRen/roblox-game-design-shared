-- Kiwi (v1, 2026-11-27): Biped template. Brown kiwi: a round, level ball of a body with no wings and no tail, tiny
-- head on a stub neck pitched down, a very long thin pale smooth bill, small black eyes, short stout pale legs with
-- big toes, shaggy hair-like feather strips in two browns over the back and sides and a ragged fringe at the rear.
local add = { Head = {}, Body = {}, Leg = {} }

-- very long thin bill (head is pitched down), nostril tip
table.insert(add.Head, { "box", { 0.24, 0.22, 2.8 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.18, 0.16, 0.3 }, on = "bill", face = "front", uv = { 0, 0 }, sink = 0.05, color = "billtip", mat = "smooth" })
-- small black eyes
table.insert(add.Head, { "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- whisker-like bristles at the bill base
table.insert(add.Head, { "box", { 0.5, 0.08, 0.12 }, on = "skull", face = "right", uv = { 0.85, -0.45 }, sink = 0.04, color = "dark", mat = "smooth", mirror = true })

-- shaggy strips on the back (staggered, two tones)
for i, v in { -0.7, -0.3, 0.1, 0.5 } do
	local u = (i % 2 == 0) and 0.12 or -0.12
	table.insert(add.Body, { "box", { 1.9, 0.24, 0.14 }, on = "body", face = "back", uv = { u, v }, sink = 0.07, color = (i % 2 == 0) and "shag2" or "shag" })
end
-- shaggy strips on the sides (vertical hair lines)
for i, u in { -0.65, -0.25, 0.15, 0.55 } do
	table.insert(add.Body, { "box", { 0.22, 1.5, 0.14 }, on = "body", face = "right", uv = { u, (i % 2 == 0) and 0.15 or -0.05 }, sink = 0.07, color = (i % 2 == 0) and "shag2" or "shag", mirror = true })
end
-- ragged fringe at the rear end (spaced triangles)
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Body, { "box", { 0.5, 0.5, 0.5 }, on = "body", face = "bottom", uv = { u, 0.3 }, sink = 0.25, rot = { 0, 0, 45 }, color = "shag" })
end

-- big toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Leg, { "box", { 0.18, 0.16, 0.3 }, on = "foot", face = "front", uv = { u, -0.15 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Kiwi",
	scale = 0.65,
	palette = { base = "5C4026", shag = "3A2814", shag2 = "8E683E", bill = "E6D6A8", billtip = "C8B47E", black = "101012",
		dark = "3A2A1A", legs = "B4A48A", claw = "6A5A44" },
	body = { w = 2.8, h = 3.0, d = 2.4, lean = 82, hipAt = 0.45 },
	leg = { len = 2.0, thick = 0.6, x = 0.7, footLen = 1.0, footH = 0.25, color = "legs" },
	neck = { len = 1.3, w = 1.1, d = 1.1, angle = 60, rise = 0.5 },
	head = { w = 1.2, h = 1.05, len = 1.15, pitch = 15, fwd = 0.3, up = 0.15 },
	add = add,
}
