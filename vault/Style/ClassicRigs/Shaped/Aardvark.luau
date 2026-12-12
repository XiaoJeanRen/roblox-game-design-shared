-- Aardvark (shaped, 2026-11-28 rollout): Animals/Aardvark.luau with the shaping pass. Quadruped template.
-- Species notes: heavy pink-tan body whose back arches up to a peak over the hips (stacked tapered humps), belly
-- rising to the rear; short strong legs, front braced, hind bent, darker, with big pale digging claws (front
-- longest); short thick neck, head low; a long straight tube snout ending in a flat pink pig disc with nostrils;
-- huge upright rabbit ears, narrowing to the tip, pink inside; thick tail tapering to a point, held low.
-- Reads as itself by: the arched back, the rabbit ears, the long pig-disc snout and the thick tapering tail
-- (anteater: tiny ears and a flag tail; pangolin / armadillo: armour).
local body, head, clawsF, clawsB = {}, {}, {}, {}

-- arched back: two stacked tapered humps over the hind half (top face: v = forward, so negative = rear)
table.insert(body, { "box", { 1.75, 2.3, 0.5 }, on = "body", face = "top", uv = { 0, -0.22 }, sink = 0.06, color = "base", name = "arch",
	bevel = 0.1, taper = { 0.85, 0.55, axis = "y" } })
table.insert(body, { "box", { 1.35, 1.1, 0.34 }, on = "arch", face = "top", uv = { 0, -0.12 }, sink = 0.05, color = "base",
	bevel = 0.08, taper = { 0.8, 0.5, axis = "y" } })
-- paler belly panel (shorter than the gap between the legs)
table.insert(body, { "box", { 1.2, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.15 }, sink = 0.07, color = "pale" })

-- flat pig disc on the tube snout, nostrils
table.insert(head, { "box", { 0.58, 0.52, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.05, color = "pink", mat = "smooth", name = "disc", bevel = 0.06 })
table.insert(head, { "box", { 0.13, 0.17, 0.08 }, on = "disc", face = "front", uv = { 0.45, 0 }, sink = 0.03, color = "nostril", mat = "smooth", mirror = true })
-- small eyes high on the face, beside the snout root
table.insert(head, { "box", { 0.2, 0.2, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- huge upright rabbit ears narrowing to the tip (front face kept flat for the pink inside)
table.insert(head, { "box", { 0.48, 0.22, 1.55 }, on = "skull", face = "top", uv = { 0.5, -0.45 }, sink = 0.06, rot = { 0, 0, 10 }, color = "base",
	name = "ear", mirror = true, taper = { 0.55, 1, axis = "y" } })
table.insert(head, { "box", { 0.24, 1.0, 0.08 }, on = "ear", face = "front", uv = { 0, -0.05 }, sink = 0.03, color = "pink", mirror = true })

-- big pale digging claws high on the paw front, front longer
for _, u in { -0.5, 0, 0.5 } do
	table.insert(clawsF, { "box", { 0.13, 0.11, 0.34 }, on = "hoof", face = "front", uv = { u, 0.4 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
	table.insert(clawsB, { "box", { 0.12, 0.1, 0.24 }, on = "hoof", face = "front", uv = { u, 0.4 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Aardvark",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "B4866A", pale = "DDBBA6", leg = "7E5A4A", pink = "E7A4A0", nostril = "5A3430", black = "121010",
		white = "FFFFFF", claw = "EFE6D8", hoof = "6E4C3E" },
	body = { len = 3.8, w = 1.9, h = 1.8, tuck = 0.85 },
	leg = { len = 0.95, thick = 0.72, depth = 0.8, hoofH = 0.3, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.25, color = "leg",
		shape = { taper = 0.65, flare = 1.4, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 1.1, depth = 1.1, lean = 12, hock = 8 } },
	neck = { len = 0.95, w = 1.05, d = 1.1, angle = 65, at = 0.2, inset = 0.04, taper = 0.85 },
	head = { w = 1.15, h = 1.0, len = 1.0, pitch = 16, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.56, h = 0.5, len = 2.0, v = -0.3, sink = 0.1, taper = { 0.82, { 1, 0.85 } } } },
	tail = { len = 2.0, thick = 0.72, angle = 75, at = 0.3, segments = 3, curve = 8, taper = 0.35 },
	add = { Body = body, Head = head, ShinF = clawsF, ShinB = clawsB },
}
