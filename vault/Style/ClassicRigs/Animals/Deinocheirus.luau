-- Deinocheirus (v1, 2026-11-27): Biped template. Huge, near-level dinosaur: grey-brown body with a tall reddish hump
-- sail rising from the back, long neck carrying a small head with a long flat smooth duck snout, very long arms
-- hanging forward with three big blunt pale claws, thick legs, a long tail ending in a small vertical fan of feathers.
local add = { Body = {}, Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {} }

-- the hump sail: a tall reddish plate along the back with a lower step in front and behind
table.insert(add.Body, { "box", { 0.5, 2.2, 2.5 }, on = "body", face = "back", uv = { 0, -0.05 }, sink = 0.1, color = "hump", name = "sail" })
table.insert(add.Body, { "box", { 0.45, 1.1, 1.0 }, on = "body", face = "back", uv = { 0, 0.55 }, sink = 0.15, color = "hump" })
table.insert(add.Body, { "box", { 0.45, 0.9, 0.8 }, on = "body", face = "back", uv = { 0, -0.6 }, sink = 0.15, color = "hump" })
-- pale belly
table.insert(add.Body, { "box", { 1.8, 2.8, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
table.insert(add.Neck, { "box", { 0.55, 1.8, 0.14 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" })

-- long flat duck snout (smooth), eyes high on the skull
table.insert(add.Head, { "box", { 0.85, 0.38, 1.5 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.08, color = "bill", mat = "smooth", name = "snout" })
table.insert(add.Head, { "box", { 1.1, 0.3, 0.5 }, on = "snout", face = "front", uv = { 0, 0 }, sink = 0.1, color = "bill", mat = "smooth" })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.15, 0.4 }, sink = 0.04, color = "pale", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.16, 0.09 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- three big blunt claws under each hand
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Arm, { "box", { 0.2, 0.24, 0.75 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.1, color = "claw", mat = "smooth" })
end

-- toe claws
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Shin, { "box", { 0.2, 0.18, 0.22 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

-- small vertical fan of feathers at the tail tip (alternate thickness so they do not merge)
table.insert(add.Tail, { "box", { 0.22, 0.9, 1.6 }, { 0, -1.85, 0 }, "hump", rel = "tail" })
table.insert(add.Tail, { "box", { 0.12, 0.8, 1.3 }, { 0, -1.9, 0.35 }, "fan", rel = "tail", rot = { 30, 0, 0 } })
table.insert(add.Tail, { "box", { 0.12, 0.8, 1.3 }, { 0, -1.9, -0.35 }, "fan", rel = "tail", rot = { -30, 0, 0 } })

return {
	archetype = "Biped",
	name = "Deinocheirus",
	scale = 0.95,
	palette = { base = "6A5A48", hump = "8E3424", hump2 = "6E2418", belly = "B4A486", bill = "C4B48C", pale = "E8DFC8",
		black = "0E0E10", claw = "E6DCC4", fan = "B85A30" },
	body = { w = 2.4, h = 4.0, d = 2.3, lean = 72, hipAt = 0.3 },
	leg = { len = 3.0, thick = 0.95, depth = 1.05, out = 0.15, knee = true, kneeAt = 0.5, shin = 0.75, footLen = 1.4, footH = 0.35 },
	neck = { len = 2.6, w = 0.85, d = 0.9, angle = 30, rise = 0.15 },
	head = { w = 0.95, h = 0.8, len = 1.0, fwd = 0.25, up = 0.15, pitch = 35 },
	arm = { len = 2.9, thick = 0.45, depth = 0.5, at = 0.85, angle = 60, hand = { size = 0.6 } },
	tail = { len = 3.2, w = 0.9, t = 0.9, angle = 80, rise = 0.1 },
	add = add,
}
