-- Lapwing (v1, 2026-11-27): Biped template. Plover-sized wader: dark green-black back and wings, white belly, black
-- chest band (the neck), white cheeks, short black beak, long pink legs and a long thin crest sweeping up from the
-- back of the head.
local add = { Head = {}, Neck = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- white belly panel on the underside of the leaning body
table.insert(add.Body, { "box", { 1.7, 2.5, 0.14 }, on = "body", face = "front", uv = { 0, 0 }, sink = 0.07, color = "white" })

-- white cheek patch, eye on it
table.insert(add.Head, { "box", { 0.7, 0.55, 0.14 }, on = "skull", face = "right", uv = { 0.2, -0.2 }, sink = 0.07, color = "white", name = "cheek", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.24, 0.12 }, on = "cheek", face = "right", uv = { 0.15, 0.35 }, sink = 0.05, color = "black", mat = "smooth", mirror = true })
-- beak
table.insert(add.Head, { "box", { 0.24, 0.2, 0.45 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "black", mat = "smooth" })
-- long thin crest: two segments rising from the back of the skull top and curving up / back
table.insert(add.Head, { "box", { 0.12, 0.12, 0.9 }, on = "skull", face = "top", uv = { 0, -0.6 }, sink = 0.05, color = "base", rot = { 35, 0, 0 }, name = "crest" })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.6 }, on = "crest", face = "top", uv = { 0, 0 }, sink = 0.05, color = "base", rot = { -40, 0, 0 } })

-- dark wing tips
table.insert(add.Arm, { "box", { 0.42, 0.5, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = 0.07, color = "black" })

-- toes
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Leg, { "box", { 0.14, 0.12, 0.24 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "legs", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Lapwing",
	scale = 0.6,
	palette = { base = "1C2A1E", black = "0C0C0E", white = "F2F2EC", legs = "B46A6A", wing = "203222", tail = "1A221A" },
	body = { w = 2.0, h = 2.8, d = 1.9, lean = 62, hipAt = 0.2 },
	leg = { len = 2.3, thick = 0.3, x = 0.5, footLen = 0.9, footH = 0.18, color = "legs", foot = "legs" },
	neck = { len = 1.0, w = 1.1, d = 1.1, angle = 10, rise = 0.15, color = "black" },
	head = { w = 1.2, h = 1.1, len = 1.2, fwd = 0.25, up = 0.2, color = "base" },
	arm = { len = 2.3, thick = 0.3, depth = 1.4, at = 0.72, angle = -64, color = "wing" },
	tail = { len = 1.2, w = 0.9, t = 0.26, angle = 100, rise = 0.4, color = "tail" },
	add = add,
}
