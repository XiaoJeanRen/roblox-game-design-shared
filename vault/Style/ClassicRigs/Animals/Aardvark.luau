-- Aardvark (v1, 2026-11-27, Opus batch): Quadruped template. Arched pink-tan body (back rising to a peak over the
-- hips), a very long tube snout ending in a flat pig-like disc, huge upright rabbit-like ears with pink insides,
-- a thick tail tapering in steps, and strong short darker legs with pale digging claws.
local body, head, tail, claws = {}, {}, {}, {}

-- arched back: two stacked boxes over the hind half (about 1 stud of rise to read from the side)
table.insert(body, { "box", { 1.7, 2.2, 0.55 }, on = "body", face = "top", uv = { 0, -0.2 }, sink = 0.05, color = "base", name = "arch" })
table.insert(body, { "box", { 1.4, 1.2, 0.45 }, on = "arch", face = "top", uv = { 0, -0.1 }, sink = 0.05, color = "base" })
-- paler belly panel (shorter than the gap between the legs)
table.insert(body, { "box", { 1.2, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "pale" })

-- flat pig-like snout end with nostrils, small eyes, huge upright ears with pink insides
table.insert(head, { "box", { 0.7, 0.62, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.05, color = "pink", name = "disc" })
table.insert(head, { "box", { 0.14, 0.18, 0.1 }, on = "disc", face = "front", uv = { 0.45, 0 }, sink = 0.04, color = "nostril", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.46, 0.22, 1.6 }, on = "skull", face = "top", uv = { 0.5, -0.45 }, sink = 0.06, rot = { 0, 0, 10 }, color = "base", name = "ear", mirror = true })
table.insert(head, { "box", { 0.28, 1.2, 0.08 }, on = "ear", face = "front", uv = { 0, 0.05 }, sink = 0.03, color = "pink" })

-- thick tail tapering in steps (face "bottom" = far end)
table.insert(tail, { "box", { 0.5, 0.5, 0.9 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.12, color = "base", name = "tip1" })
table.insert(tail, { "box", { 0.3, 0.3, 0.6 }, on = "tip1", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "base" })

for _, u in { -0.5, 0, 0.5 } do
	table.insert(claws, { "box", { 0.14, 0.14, 0.3 }, on = "hoof", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Aardvark",
	scale = 0.85,
	palette = { base = "B4866A", pale = "DDBBA6", leg = "7E5A4A", pink = "E7A4A0", nostril = "5A3430", black = "121010",
		white = "FFFFFF", claw = "EFE6D8", hoof = "7E5A4A" },
	body = { len = 3.8, w = 1.9, h = 1.8 },
	leg = { len = 0.9, thick = 0.72, depth = 0.8, hoofH = 0.3, out = 0.1, inset = 0.25, color = "leg",
		hind = { thick = 1.1, depth = 1.2, lean = 0 } },
	neck = { len = 1.0, w = 1.25, d = 1.2, angle = 70, at = 0.15 },
	head = { w = 1.1, h = 1.0, len = 1.0, pitch = 18, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.56, h = 0.5, len = 2.1, v = -0.3, sink = 0.1 } },
	tail = { len = 1.5, thick = 0.72, angle = 60, at = 0.3 },
	add = { Body = body, Head = head, Tail = tail, LegF = claws },
}
