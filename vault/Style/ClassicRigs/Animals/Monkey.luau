-- Monkey (v1, 2026-11-27): Biped template. Upright brown monkey: big head with a pale face and muzzle, big round
-- ears on the head sides, long arms with pale hands, pale belly, very long tail curling up in two segments.
local add = { Head = {}, Body = {}, Leg = {}, Tail2 = {} }

-- face: pale face panel, dark brow, eyes, pale muzzle with nostrils and mouth
table.insert(add.Head, { "box", { 1.7, 1.5, 0.14 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "pale", name = "face" })
table.insert(add.Head, { "box", { 1.8, 0.28, 0.3 }, on = "face", face = "front", uv = { 0, 0.62 }, sink = 0.05, color = "base", name = "brow" })
table.insert(add.Head, { "box", { 0.34, 0.36, 0.09 }, on = "face", face = "front", uv = { 0.38, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.2, 0.72, 0.5 }, on = "face", face = "front", uv = { 0, -0.55 }, sink = 0.05, color = "pale", name = "snout" })
table.insert(add.Head, { "box", { 0.16, 0.12, 0.09 }, on = "snout", face = "front", uv = { 0.25, 0.4 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.7, 0.09, 0.09 }, on = "snout", face = "front", uv = { 0, -0.35 }, color = "mouth", mat = "smooth" })
-- big round ears with pale insides
table.insert(add.Head, { "box", { 1.15, 1.15, 0.4 }, on = "skull", face = "right", uv = { 0.05, 0.1 }, sink = 0.05, color = "base", name = "ear", mirror = true })
table.insert(add.Head, { "box", { 0.65, 0.65, 0.1 }, on = "ear", face = "right", uv = { 0, 0 }, sink = 0.04, color = "pale", mirror = true })
-- hair tuft
table.insert(add.Head, { "box", { 0.5, 0.5, 0.5 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.25, rot = { 0, 0, 45 }, color = "base" })

-- pale belly
table.insert(add.Body, { "box", { 1.3, 1.6, 0.14 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "pale" })

-- toes
for _, u in { -0.5, 0.5 } do
	table.insert(add.Leg, { "box", { 0.22, 0.14, 0.16 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "pale" })
end

-- curled tail tip
table.insert(add.Tail2, { "box", { 0.3, 0.34, 0.7 }, on = "tail2", face = "back", uv = { 0, -0.82 }, sink = 0.1, color = "base", name = "curl" })
table.insert(add.Tail2, { "box", { 0.26, 0.5, 0.3 }, on = "curl", face = "bottom", uv = { 0, -0.6 }, sink = 0.08, color = "base" })

return {
	archetype = "Biped",
	name = "Monkey",
	scale = 0.85,
	palette = { base = "6B4226", pale = "D4AA7C", black = "14100C", white = "FFFFFF", mouth = "5A2E22" },
	body = { w = 2.0, h = 2.2, d = 1.6, lean = 8, hipAt = 0.12 },
	leg = { len = 1.6, thick = 0.7, depth = 0.8, footLen = 1.2, footH = 0.3, foot = "pale" },
	neck = { len = 0.6, w = 1.0, d = 1.0, angle = 5 },
	head = { w = 2.2, h = 2.0, len = 1.8, fwd = 0.2, up = 0.2 },
	arm = { len = 2.7, thick = 0.6, depth = 0.65, at = 0.85, angle = 6, hand = { size = 0.7, color = "pale" } },
	tail = { len = 2.6, w = 0.42, t = 0.42, angle = 115, rise = 0.6, seg2 = { len = 2.0, w = 0.36, t = 0.36, angle = 185 } },
	add = add,
}
