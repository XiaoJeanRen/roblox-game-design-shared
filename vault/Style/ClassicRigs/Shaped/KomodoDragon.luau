-- KomodoDragon (shaped, 2026-11-28 rollout): Animals/KomodoDragon.luau with the shaping pass. Quadruped template,
-- sprawling but standing higher than the crocodilians. Reads as itself by: a long thick neck carrying a long flat
-- head a little raised; a long forked yellow tongue; loose dark folds round the neck; heavy grey-brown body with
-- pale spots, standing clear of the ground on thick legs with long pale curved claws; a tail as long as the body.
-- Joints and ends: thigh out and down (less splay than a crocodile), elbow beside the body, thick lower leg, wide
-- foot with three long claws; snout tapers to a blunt end; tail thins in four pieces to a point.
-- Gait: sprawl walk (QuadrupedS).
local add = { Body = {}, Neck = {}, Head = {}, Tail = {}, ShinF = {}, ShinB = {} }

-- pale skin spots on the back, staggered rows (v = forward on a top face)
local row = 0
for v = -0.8, 0.81, 0.4 do
	row += 1
	for _, u in ((row % 2 == 1) and { -0.55, 0, 0.55 } or { -0.28, 0.28 }) do
		table.insert(add.Body, { "box", { 0.3, 0.3, 0.12 }, on = "body", face = "top", uv = { u, v }, sink = 0.06, color = "spot" })
	end
end
-- darker band low along each flank, paler belly edge under it
table.insert(add.Body, { "box", { 4.4, 0.24, 0.12 }, on = "body", face = "right", uv = { 0, -0.3 }, sink = 0.06, color = "dark", mirror = true })
table.insert(add.Body, { "box", { 4.6, 0.26, 0.14 }, on = "body", face = "right", uv = { 0, -0.76 }, sink = 0.07, color = "belly", mirror = true })

-- loose neck folds: wrap-around rings a little bigger than the (tapered) neck, pale throat
table.insert(add.Neck, { "box", { 1.66, 0.22, 1.24 }, { 0, -0.3, 0 }, "dark", rel = "neck" })
table.insert(add.Neck, { "box", { 1.56, 0.22, 1.16 }, { 0, 0.15, 0 }, "dark", rel = "neck" })
table.insert(add.Neck, { "box", { 1.1, 0.5, 0.2 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.1, color = "belly" })

-- long forked yellow tongue out of the muzzle front
table.insert(add.Head, { "box", { 0.16, 0.07, 0.75 }, on = "muzzle", face = "front", uv = { 0, -0.55 }, sink = 0.05, color = "tongue", mat = "smooth", name = "tongue" })
table.insert(add.Head, { "box", { 0.07, 0.07, 0.42 }, { 0.11, 0, -0.5 }, "tongue", rel = "tongue", rot = { 0, -28, 0 }, mat = "smooth" })
table.insert(add.Head, { "box", { 0.07, 0.07, 0.42 }, { -0.11, 0, -0.5 }, "tongue", rel = "tongue", rot = { 0, 28, 0 }, mat = "smooth" })
-- mouth line along the skull side, nostrils, eyes with brow ridges (kept on the untapered skull)
table.insert(add.Head, { "box", { 1.2, 0.07, 0.09 }, on = "skull", face = "right", uv = { 0.15, -0.55 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.2 }, on = "muzzle", face = "top", uv = { 0.45, 0.7 }, sink = 0.17, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.36, 0.3, 0.1 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.14, 0.22, 0.1 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.55, 0.12, 0.18 }, on = "skull", face = "right", uv = { 0.2, 0.75 }, sink = 0.08, color = "dark", mirror = true })

-- tail: faint dark bands on the first three pieces (middles about 0.86 / 0.61 / 0.43)
for _, r in { { "tail", 0.86 }, { "tail2", 0.61 }, { "tail3", 0.43 } } do
	table.insert(add.Tail, { "box", { r[2] + 0.08, 0.24, r[2] + 0.08 }, { 0, -0.1, 0 }, "dark", rel = r[1] })
end

-- three long pale curved claws on every foot, set a little high on the toe face
for _, bone in { "ShinF", "ShinB" } do
	for _, u in { -0.65, 0, 0.65 } do
		table.insert(add[bone], { "box", { 0.16, 0.17, 0.42 }, on = "hoof", face = "front", uv = { u, -0.15 }, sink = 0.12, color = "claw", mat = "smooth",
			taper = { 0.3, { 1, 0.25 }, axis = "-z" } })
	end
end

return {
	archetype = "Quadruped",
	name = "KomodoDragon",
	scale = 0.88,
	bevel = 0.14,
	palette = { base = "584836", dark = "362B20", belly = "8A7A62", spot = "7A6A54", tongue = "F2C21A", eye = "C8A040", claw = "E8DCC8", black = "120E0C", hoof = "4A3C2C" },
	body = { len = 5.0, w = 2.4, h = 1.5 },
	leg = { len = 0.85, thick = 0.8, depth = 0.85, hoofH = 0.3, out = 0.3, inset = 0.45, knee = true, kneeAt = 0.7,
		shape = { taper = 0.75, flare = 1.25, shoulder = 0.5, splay = 30, shinTaper = 1.05, hoofSlope = 0.6 },
		hind = { thick = 1.15, depth = 1.2, lean = 0, hock = 0 } },
	neck = { len = 1.6, w = 1.55, d = 1.15, angle = 76, at = 0.0, taper = 0.88 },
	head = { w = 1.65, h = 0.9, len = 1.7, pitch = 6, up = 0.1, fwd = 0.35,
		muzzle = { w = 1.25, h = 0.62, len = 0.85, v = -0.2, sink = 0.2, taper = { 0.8, { 1, 0.7 } } } },
	tail = { len = 5.0, thick = 1.0, angle = 97, at = 0.0, segments = 4, curve = 3, taper = 0.25 },
	add = add,
}
