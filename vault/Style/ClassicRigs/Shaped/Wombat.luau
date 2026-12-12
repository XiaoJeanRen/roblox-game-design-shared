-- Wombat (shaped, 2026-11-28 rollout): Animals/Wombat.luau with the shaping pass. Quadruped template.
-- Joints and ends: very short thick legs, front straight and a little bowed, hind barely bent; broad digging paws
-- with pale claws; almost no neck, the wide head sitting low on the front of the body; no visible tail.
-- Reads as itself by: a stocky low loaf body (back rounded over by stacked tapered blocks, blunt flat rump), the
-- wide square head with a broad flat dark nose pad across the muzzle, small pointed-round ears, pale digging claws
-- (capybara: taller barrel, long deep head; nutria/beaver: tails and orange teeth).
local body, head, claws = {}, {}, {}

-- rounded back: two stacked tapered blocks along most of the length
table.insert(body, { "box", { 2.2, 0.4, 2.8 }, { 0, 1.12, 0.1 }, "base", rel = "body", bevel = 0.12, taper = { 0.8, 0.82, axis = "y" } })
table.insert(body, { "box", { 1.5, 0.24, 1.9 }, { 0, 1.42, 0.12 }, "base", rel = "body", bevel = 0.08, taper = { 0.75, 0.75, axis = "y" } })
table.insert(body, { "box", { 1.6, 2.0, 0.24 }, on = "body", face = "bottom", uv = { 0, 0.2 }, sink = 0.17, color = "light" })

-- broad flat nose pad across most of the muzzle front, with nostrils
table.insert(head, { "box", { 1.3, 0.5, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.06, color = "nose", mat = "smooth", name = "nose" })
table.insert(head, { "box", { 0.22, 0.14, 0.08 }, on = "nose", face = "front", uv = { 0.45, -0.1 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.7, 0.07, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.6 }, sink = 0.03, color = "black", mat = "smooth" })
-- small eyes in a paler patch
table.insert(head, { "box", { 0.32, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, sink = 0.04, color = "light", name = "patch", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.08 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true })
-- small ears narrowing to a blunt point, paler inside
table.insert(head, { "box", { 0.46, 0.42, 0.3 }, on = "skull", face = "top", uv = { 0.72, -0.4 }, sink = 0.08, color = "base", name = "ear", mirror = true,
	taper = { 0.45, 0.8, axis = "y" } })
table.insert(head, { "box", { 0.22, 0.18, 0.1 }, on = "ear", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "light", mirror = true })

-- pale digging claws, high on the paw front
for i, u in { -0.6, -0.2, 0.2, 0.6 } do
	local l = (i == 1 or i == 4) and 0.16 or 0.2
	table.insert(claws, { "box", { 0.14, 0.14, l }, on = "hoof", face = "front", uv = { u, 0.3 }, sink = 0.08, color = "claw", mat = "smooth",
		taper = { 0.45, { 1, 0.35 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Wombat",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "564232", light = "9A8470", nose = "1E1816", black = "120E0C", white = "FFFFFF", claw = "E8DCC8", hoof = "4A3C30" },
	body = { len = 3.2, w = 2.5, h = 2.0, tuck = 0.9 },
	leg = { len = 0.55, thick = 0.85, depth = 0.9, hoofH = 0.3, out = 0.12, inset = 0.25, knee = true, kneeAt = 0.5,
		shape = { taper = 0.8, flare = 1.25, shoulder = 0.4, lean = 0, shinLean = 1, shinTaper = 0.84, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.1, lean = 6, hock = 4 } },
	neck = { len = 0.7, w = 1.6, d = 1.3, angle = 75, at = 0.05, inset = 0.03, taper = 0.95 },
	head = { w = 2.3, h = 1.6, len = 1.3, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.6, h = 0.9, len = 0.45, v = -0.35, sink = 0.25, taper = { 0.95, { 1, 0.85 } } } },
	add = { Body = body, Head = head, ShinF = claws, ShinB = claws },
}
