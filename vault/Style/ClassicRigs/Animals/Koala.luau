-- Koala (v1, 2026-11-27): Biped template. Round grey koala sitting up: big head with huge fluffy ears and white
-- tufts, big black smooth nose, small eyes, white chest, short thick limbs with dark claws, no tail.
local add = { Head = {}, Body = {}, Leg = {}, Arm = {} }

-- face: small eyes, big smooth black nose, mouth
table.insert(add.Head, { "box", { 0.28, 0.3, 0.09 }, on = "skull", face = "front", uv = { 0.45, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.75, 0.95, 0.38 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "black", mat = "smooth", name = "nose" })
table.insert(add.Head, { "box", { 0.5, 0.08, 0.12 }, on = "skull", face = "front", uv = { 0, -0.86 }, sink = 0.04, color = "dark", mat = "smooth" })
-- big fluffy ears with white tufts
table.insert(add.Head, { "box", { 1.5, 1.5, 0.55 }, on = "skull", face = "right", uv = { 0.0, 0.55 }, sink = 0.1, color = "base", name = "ear", mirror = true })
table.insert(add.Head, { "box", { 1.15, 1.1, 0.14 }, on = "ear", face = "front", uv = { 0.15, 0 }, sink = 0.05, color = "white", mirror = true })
table.insert(add.Head, { "box", { 0.95, 0.95, 0.14 }, on = "ear", face = "right", uv = { 0.2, 0 }, sink = 0.05, color = "white", mirror = true })

-- white chest
table.insert(add.Body, { "box", { 1.6, 1.5, 0.14 }, on = "body", face = "front", uv = { 0, 0.3 }, sink = 0.07, color = "white" })

-- dark claws
for _, u in { -0.45, 0.45 } do
	table.insert(add.Leg, { "box", { 0.18, 0.14, 0.16 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "dark", mat = "smooth" })
	table.insert(add.Arm, { "box", { 0.14, 0.14, 0.22 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.04, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Koala",
	scale = 0.85,
	palette = { base = "5A514B", white = "E6E3DA", dark = "2E2A28", black = "141210" },
	body = { w = 2.4, h = 2.4, d = 2.0, lean = 8, hipAt = 0.12 },
	leg = { len = 1.0, thick = 0.85, depth = 1.0, out = 0.1, footLen = 1.15, footH = 0.3 },
	neck = { len = 0.6, w = 1.3, d = 1.3, angle = 0 },
	head = { w = 2.6, h = 2.1, len = 1.8, fwd = 0.2, up = 0.2 },
	arm = { len = 1.5, thick = 0.7, depth = 0.75, at = 0.82, angle = 18, hand = { size = 0.78 } },
	add = add,
}
