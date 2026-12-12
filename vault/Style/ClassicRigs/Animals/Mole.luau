-- Mole (v1, 2026-11-27, Opus batch): Quadruped template. Small velvet-black barrel body with almost no neck, no
-- visible eyes or ears, a long pink pointed snout, huge pale pink digging hands turned outward with long pale
-- claws, small pink hind feet and a tiny pink tail.
local head, hands = {}, {}

-- snout tip: a narrower pink box beyond the muzzle, then a darker pink nose pad
table.insert(head, { "box", { 0.32, 0.28, 0.5 }, on = "muzzle", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "pink", name = "tip" })
table.insert(head, { "box", { 0.26, 0.2, 0.1 }, on = "tip", face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "nose", mat = "smooth" })
-- a few whiskers on the snout base
table.insert(head, { "box", { 0.05, 0.05, 0.4 }, on = "muzzle", face = "right", uv = { -0.5, 0.2 }, sink = 0.05, color = "pale", mat = "smooth", mirror = true })

-- huge digging hand: a broad flat palm on the outer side of each front foot, long claws out of its front
table.insert(hands, { "box", { 1.25, 0.9, 0.24 }, on = "leg", face = "right", uv = { 0.6, 0.12 }, sink = 0.05, color = "pink", name = "palm" })
for _, v in { 0.55, 0.05, -0.45 } do
	table.insert(hands, { "box", { 0.1, 0.14, 0.42 }, on = "palm", face = "front", uv = { 0, v }, sink = 0.05, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Mole",
	scale = 0.75,
	palette = { base = "1C1A1E", pink = "E8A2A8", nose = "C06470", pale = "F2E2DC", claw = "F4EEE4", hoof = "E8A2A8" },
	body = { len = 2.9, w = 2.0, h = 1.6 },
	leg = { len = 0.35, thick = 0.5, depth = 0.55, hoofH = 0.3, out = 0.15, inset = 0.2 },
	neck = { len = 0.8, w = 1.4, d = 1.2, angle = 82, at = 0.0 },
	head = { w = 1.3, h = 1.05, len = 0.8, pitch = 8, up = 0.2, fwd = 0.35,
		muzzle = { w = 0.5, h = 0.42, len = 1.1, v = -0.3, sink = 0.15, color = "pink" } },
	tail = { len = 0.6, thick = 0.22, angle = 120, at = 0.3, color = "pink" },
	add = {
		Head = head,
		LegF = hands,
	},
}
