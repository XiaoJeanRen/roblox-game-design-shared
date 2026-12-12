-- Pelican (v1, 2026-11-27): Biped template. White pelican: heavy leaning body, short orange legs with webbed feet,
-- medium neck, small head with a pale yellow crest, a very long smooth flat bill (head pitched down) with a big
-- orange throat pouch hanging under it and a hooked tip, grey wings with black flight-feather tips.
local add = { Head = {}, Leg = {}, Tail = {}, Arm = {} }

-- bill: long flat upper bill, hooked tip, big orange pouch under it
table.insert(add.Head, { "box", { 0.72, 0.32, 3.4 }, on = "skull", face = "front", uv = { 0, 0.05 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.4, 0.3, 0.3 }, on = "bill", face = "bottom", uv = { 0, 0.88 }, sink = 0.05, color = "pouch", mat = "smooth" })
table.insert(add.Head, { "box", { 0.62, 2.4, 0.95 }, on = "bill", face = "bottom", uv = { 0, -0.18 }, sink = 0.06, color = "pouch", mat = "smooth", name = "pouch" })
table.insert(add.Head, { "box", { 0.5, 0.9, 0.4 }, on = "pouch", face = "bottom", uv = { 0, -0.45 }, sink = 0.05, color = "pouch", mat = "smooth" })
table.insert(add.Head, { "box", { 0.22, 2.8, 0.08 }, on = "bill", face = "top", uv = { 0, 0 }, sink = 0.03, color = "ridge", mat = "smooth" })
-- eye with a pale ring, crest
table.insert(add.Head, { "box", { 0.34, 0.34, 0.08 }, on = "skull", face = "right", uv = { 0.35, 0.2 }, sink = 0.03, color = "ring", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.18, 0.08 }, on = "ring", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.7, 0.5, 0.35 }, on = "skull", face = "top", uv = { 0, -0.6 }, sink = 0.08, color = "crest" })

-- black flight-feather tips
table.insert(add.Arm, { "box", { 1.4, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.7 }, sink = 0.07, color = "black" })

-- webbed toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Leg, { "box", { 0.18, 0.12, 0.2 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Pelican",
	scale = 0.7,
	palette = { base = "F6F4EE", wing = "B8AE9E", black = "1A1A1E", bill = "F2D27A", ridge = "E89A5A", pouch = "F28C28",
		crest = "F2E2A0", ring = "F5E27A", feet = "F09A3A", dark = "B8641A" },
	body = { w = 2.5, h = 3.4, d = 2.2, lean = 66, hipAt = 0.45 },
	leg = { len = 2.1, thick = 0.48, x = 0.7, footLen = 1.4, footH = 0.22, color = "feet" },
	neck = { len = 2.7, w = 0.95, d = 1.0, angle = 2, rise = 0.45 },
	head = { w = 1.15, h = 1.1, len = 1.4, pitch = 24, fwd = 0.2, up = 0.05 },
	arm = { len = 2.8, thick = 0.32, depth = 1.7, at = 0.62, angle = -74, color = "wing" },
	tail = { len = 1.2, w = 1.3, t = 0.35, angle = 115, rise = 0.5 },
	add = add,
}
