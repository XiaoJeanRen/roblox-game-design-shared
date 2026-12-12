-- Swan (v1, 2026-11-27): Biped template. Mute swan: long leaning white body, long neck bent into an S by stepped
-- boxes (forward bulge low, backward bulge high, head pointing forward), smooth orange bill with a black knob and
-- black lores, black eyes, wings raised as arched plates over the back, short pointed tail, dark legs and feet.
local add = { Head = {}, Neck = {}, Leg = {}, Arm = {} }

-- S curve: low forward bulge, high backward bulge
table.insert(add.Neck, { "box", { 0.66, 1.1, 0.55 }, on = "neck", face = "front", uv = { 0, -0.5 }, sink = 0.08, color = "base" })
table.insert(add.Neck, { "box", { 0.62, 1.0, 0.45 }, on = "neck", face = "back", uv = { 0, 0.3 }, sink = 0.06, color = "base" })

-- bill, black knob at its base, black lores, eyes
table.insert(add.Head, { "box", { 0.55, 0.45, 1.0 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "orange", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.4, 0.32, 0.42 }, on = "bill", face = "top", uv = { 0, -0.45 }, sink = 0.05, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 0.4, 0.3, 0.1 }, on = "bill", face = "bottom", uv = { 0, -0.5 }, sink = 0.06, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 0.7, 0.4, 0.14 }, on = "skull", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- raised wings: arched plates standing up off the folded wing
table.insert(add.Arm, { "box", { 0.3, 1.3, 1.0 }, { -0.04, -1.75, -0.35 }, "base", rel = "arm", rot = { -35, 0, 0 }, name = "plate1" })
table.insert(add.Arm, { "box", { 0.26, 0.9, 0.7 }, { -0.06, -2.5, -0.85 }, "base", rel = "arm", rot = { -65, 0, 0 } })

-- toes / web
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.16, 0.12, 0.24 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Swan",
	scale = 0.75,
	palette = { base = "F4F4F0", orange = "E8701A", black = "141416", legs = "3A3632" },
	body = { w = 2.5, h = 4.0, d = 2.2, lean = 78, hipAt = 0.25 },
	leg = { len = 2.1, thick = 0.5, x = 0.6, footLen = 1.2, footH = 0.22, color = "legs", foot = "legs" },
	neck = { len = 3.8, w = 0.75, d = 0.8, angle = -6, rise = 0.5 },
	head = { w = 0.9, h = 0.85, len = 1.3, fwd = 0.25, up = 0.0 },
	arm = { len = 2.6, thick = 0.35, depth = 1.3, at = 0.55, angle = -128, sink = 0.25 },
	tail = { len = 1.2, w = 1.2, t = 0.35, angle = 115, rise = 0.5 },
	add = add,
}
