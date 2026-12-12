-- Bustard (v1, 2026-11-27): Biped template. Big heavy ground bird: barrel body leaning forward, thick grey neck,
-- brown barred back, white belly, long white whisker plumes beside the beak, strong pale legs, short barred tail.
local add = { Head = {}, Body = {}, Leg = {}, Tail = {}, Arm = {} }

-- beak, eyes (smooth, no muzzle)
table.insert(add.Head, { "box", { 0.4, 0.3, 0.55 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.34, 0.34, 0.08 }, on = "skull", face = "right", uv = { 0.2, 0.25 }, color = "cream", mat = "smooth", name = "eyepatch", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.09 }, on = "eyepatch", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", name = "eye", mirror = true })
-- long white whisker plumes hanging back from the beak base
table.insert(add.Head, { "box", { 1.5, 0.18, 0.2 }, on = "skull", face = "right", uv = { -0.15, -0.35 }, sink = 0.04, color = "white", mat = "smooth", rot = { 0, 0, -20 }, mirror = true })
table.insert(add.Head, { "box", { 1.2, 0.16, 0.26 }, on = "skull", face = "right", uv = { -0.2, -0.15 }, sink = 0.03, color = "white", mat = "smooth", rot = { 0, 0, -35 }, mirror = true })

-- white belly
table.insert(add.Body, { "box", { 2.2, 2.0, 0.16 }, on = "body", face = "front", uv = { 0, -0.15 }, sink = 0.06, color = "white" })
-- dark bars across the back
for i, v in { -0.5, 0, 0.5 } do
	table.insert(add.Body, { "box", { 2.7, 0.22, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.05 + i * 0.01, color = "bar" })
end

-- wing bars
table.insert(add.Arm, { "box", { 1.4, 0.25, 0.14 }, on = "arm", face = "right", uv = { 0, -0.2 }, sink = 0.07, color = "bar" })
table.insert(add.Arm, { "box", { 1.4, 0.25, 0.14 }, on = "arm", face = "right", uv = { 0, 0.3 }, sink = 0.06, color = "bar" })
table.insert(add.Arm, { "box", { 0.8, 0.5, 0.14 }, on = "arm", face = "right", uv = { 0, -0.75 }, sink = 0.05, color = "white" })

-- toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.18, 0.16, 0.24 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "toe", mat = "smooth" })
end

-- tail band
for _, f in { "front", "back" } do
	table.insert(add.Tail, { "box", { 1.9, 0.3, 0.14 }, on = "tail", face = f, uv = { 0, 0.1 }, sink = 0.07, color = "bar" })
end

return {
	archetype = "Biped",
	name = "Bustard",
	scale = 0.8,
	palette = { base = "6E4A2A", bar = "2A1C12", white = "F2F0EA", cream = "E8DDC4", black = "141210", neck = "8A8478",
		beak = "8C7A5E", feet = "B8A684", toe = "5E5242", wing = "5A3C22" },
	body = { w = 3.0, h = 2.8, d = 3.4, lean = 15, hipAt = 0.3 },
	leg = { len = 2.9, thick = 0.6, x = 0.8, footLen = 1.1, footH = 0.24, color = "feet" },
	neck = { len = 2.3, w = 1.1, d = 1.15, angle = 10, rise = 0.3, color = "neck" },
	head = { w = 1.0, h = 0.95, len = 1.2, up = 0.2, fwd = 0.2, color = "neck" },
	arm = { len = 2.5, thick = 0.35, depth = 2.4, at = 0.6, angle = -30, color = "wing" },
	tail = { len = 1.4, w = 2.0, t = 0.3, angle = 150, rise = 0.6, color = "base" },
	add = add,
}
