-- Leopard (shaped, 2026-11-28 rollout): Animals/Leopard.luau with the shaping pass. Quadruped template.
-- Species notes: low, sleek and long - short legs, front nearly straight with a slight brace, hind bent; neat round
-- paws; slim neck, small head carried over the chest with a narrow tapering muzzle; long body with a clear tuck;
-- very long tail held low and curling up at the tip (four-piece chain).
-- Reads as itself by: the longest, lowest body of the batch, many small rosettes (no centre dot), the very long
-- upturned tail, a small head (the jaguar's is huge).
local body, head, legs, tail = {}, {}, {}, {}

-- rosettes on the body sides (mirrored) and top; the lowest row stays forward of the rising rear belly
for _, uv in { { -0.7, 0.5 }, { -0.25, 0.55 }, { 0.2, 0.5 }, { 0.65, 0.55 }, { -0.5, 0.0 }, { -0.02, 0.05 }, { 0.45, 0.0 }, { 0.8, -0.05 },
	{ -0.25, -0.42 }, { 0.2, -0.48 }, { 0.65, -0.52 } } do
	table.insert(body, { "box", { 0.46, 0.42, 0.14 }, on = "body", face = "right", uv = uv, sink = 0.07, color = "dark", mirror = true })
	table.insert(body, { "box", { 0.2, 0.18, 0.24 }, on = "body", face = "right", uv = uv, sink = 0.09, color = "inner", mirror = true })
end
for _, uv in { { -0.5, -0.6 }, { 0.5, -0.25 }, { -0.5, 0.1 }, { 0.5, 0.45 }, { -0.45, 0.7 } } do
	table.insert(body, { "box", { 0.42, 0.46, 0.14 }, on = "body", face = "top", uv = uv, sink = 0.07, color = "dark" })
	table.insert(body, { "box", { 0.18, 0.2, 0.24 }, on = "body", face = "top", uv = uv, sink = 0.09, color = "inner" })
end
-- pale belly (front part of the underside) and chest
table.insert(body, { "box", { 1.0, 2.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "pale" })
table.insert(body, { "box", { 0.9, 0.7, 0.2 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.1, color = "pale" })

-- small solid spots on the head top and cheeks
for _, uv in { { -0.45, 0.1 }, { 0.45, 0.1 }, { 0, -0.35 } } do
	table.insert(head, { "box", { 0.18, 0.18, 0.12 }, on = "skull", face = "top", uv = uv, sink = 0.05, color = "dark" })
end
table.insert(head, { "box", { 0.18, 0.18, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, sink = 0.05, color = "dark", mirror = true })
for _, uv in { { -0.15, 0.82 }, { 0.15, 0.72 }, { 0, 0.62 } } do
	table.insert(head, { "box", { 0.12, 0.12, 0.1 }, on = "skull", face = "front", uv = uv, sink = 0.04, color = "dark" })
end
table.insert(head, { "box", { 0.32, 0.22, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.22 }, sink = 0.06, color = "nose", mat = "smooth" })
table.insert(head, { "box", { 0.08, 0.26, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.4 }, sink = 0.03, color = "dark", mat = "smooth" })
table.insert(head, { "box", { 0.36, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.1, 0.24, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true })
-- small round ears, dark backs
table.insert(head, { "box", { 0.4, 0.22, 0.34 }, on = "skull", face = "top", uv = { 0.6, -0.3 }, sink = 0.06, color = "base", name = "ear", mirror = true,
	taper = { 0.7, 0.75, axis = "y" } })
table.insert(head, { "box", { 0.26, 0.18, 0.08 }, on = "ear", face = "back", uv = { 0, -0.15 }, sink = 0.04, color = "dark", mirror = true })

-- spots on the thigh sides, neat paws with toes
table.insert(legs, { "box", { 0.18, 0.18, 0.12 }, on = "leg", face = "right", uv = { 0.1, 0.35 }, sink = 0.05, color = "dark" })
table.insert(legs, { "box", { 0.16, 0.16, 0.12 }, on = "leg", face = "left", uv = { -0.1, 0.1 }, sink = 0.05, color = "dark" })
local paws = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(paws, { "box", { 0.2, 0.17, 0.16 }, on = "hoof", face = "front", uv = { u, -0.25 }, sink = 0.07, color = "base" })
end

-- tail chain (4 pieces 1.15 long, ~0.35 / 0.33 / 0.31 thick at their bases): spots, rings, dark tip
table.insert(tail, { "box", { 0.08, 0.16, 0.16 }, { 0.17, 0.0, 0 }, "dark", rel = "tail" })
table.insert(tail, { "box", { 0.08, 0.16, 0.16 }, { -0.17, 0.25, 0 }, "dark", rel = "tail" })
table.insert(tail, { "box", { 0.42, 0.15, 0.42 }, { 0, -0.1, 0 }, "dark", rel = "tail2" })
table.insert(tail, { "box", { 0.39, 0.15, 0.39 }, { 0, 0.15, 0 }, "dark", rel = "tail3" })
table.insert(tail, { "box", { 0.37, 0.15, 0.37 }, { 0, 0.3, 0 }, "dark", rel = "tail4" })

return {
	archetype = "Quadruped",
	name = "Leopard",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "CC8428", pale = "F3E6C6", dark = "241810", inner = "8A5016", black = "120C08", white = "FFFFFF",
		eye = "B9C23A", nose = "B5685A", hoof = "C98C34" },
	body = { len = 4.6, w = 1.55, h = 1.4, tuck = 0.75 },
	leg = { len = 1.2, thick = 0.6, depth = 0.68, hoofH = 0.3, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.4,
		shape = { taper = 0.58, flare = 1.4, shoulder = 0.48, lean = -4, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.08, lean = 16, hock = 18 } },
	neck = { len = 1.0, w = 0.92, d = 0.95, angle = 30, at = 0.28, inset = 0.08, taper = 0.85 },
	head = { w = 1.45, h = 1.2, len = 1.25, pitch = 0, up = 0.25, fwd = 0.35,
		muzzle = { w = 0.85, h = 0.55, len = 0.5, v = -0.42, sink = 0.28, color = "pale", taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 3.8, thick = 0.38, angle = 28, at = 0.3, segments = 4, curve = -20, taper = 0.75, tuft = { thick = 0.34, len = 0.45, color = "dark" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.6, 0.7, 0.18 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.11, color = "pale" },
			{ "box", { 0.26, 0.26, 0.14 }, on = "neck", face = "right", uv = { 0, 0.0 }, sink = 0.09, color = "dark", mirror = true },
		},
		Head = head,
		LegF = legs,
		LegB = legs,
		ShinF = paws,
		ShinB = paws,
		Tail = tail,
	},
}
