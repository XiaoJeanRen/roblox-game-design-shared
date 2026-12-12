-- Goose (v1, 2026-11-27): Biped template. White domestic goose: leaning body, long upright neck, small head,
-- long smooth orange bill with a knob at its base, orange legs and webbed feet, grey-white folded wings, raised tail.
local add = { Head = {}, Body = {}, Leg = {}, Tail = {} }

-- bill + knob (smooth, no muzzle so no studs)
table.insert(add.Head, { "box", { 0.62, 0.5, 1.0 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill" })
table.insert(add.Head, { "box", { 0.44, 0.4, 0.38 }, on = "skull", face = "top", uv = { 0, 0.6 }, sink = 0.12, color = "bill", mat = "smooth" })
table.insert(add.Head, { "box", { 0.5, 0.8, 0.09 }, on = "bill", face = "bottom", uv = { 0, 0.05 }, sink = 0.04, color = "dark", mat = "smooth" })
-- eyes
table.insert(add.Head, { "box", { 0.3, 0.3, 0.08 }, on = "skull", face = "right", uv = { 0.3, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })

-- webbed toes (front edge of the foot)
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Leg, { "box", { 0.18, 0.12, 0.2 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "dark", mat = "smooth" })
end

-- tail feathers grey tip
table.insert(add.Tail, { "box", { 1.0, 0.5, 0.14 }, on = "tail", face = "back", uv = { 0, 0.6 }, sink = 0.07, color = "wing" })

return {
	archetype = "Biped",
	name = "Goose",
	scale = 0.75,
	palette = { base = "F8F6F0", wing = "968C7C", bill = "F28A1E", dark = "C25F10", black = "14161C", white = "FFFFFF" },
	body = { w = 2.4, h = 3.4, d = 2.3, lean = 62, hipAt = 0.42 },
	leg = { len = 2.4, thick = 0.42, x = 0.65, footLen = 1.3, footH = 0.22, color = "bill" },
	neck = { len = 3.0, w = 0.95, d = 1.0, angle = 4, rise = 0.25 },
	head = { w = 1.25, h = 1.2, len = 1.5, fwd = 0.25, up = 0.05 },
	arm = { len = 2.4, thick = 0.3, depth = 1.6, at = 0.6, angle = -70, color = "wing" },
	tail = { len = 1.6, w = 1.4, t = 0.4, angle = 120, rise = 0.6 },
	add = add,
}
