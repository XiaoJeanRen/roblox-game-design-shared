-- Spinosaurus (shaped, 2026-11-28 rollout): Animals/Spinosaurus.luau with the shaping pass. Quadruped template,
-- walking on all fours (as the library one).
-- Reads as itself by: a tall orange-red sail along the back, broad and flat-topped with a dip in the middle (two
-- humps), dark spine ribs poking above its edge; a long narrow crocodile snout with a wider rosette tip, rows of
-- pointed teeth and nostrils set far back; a long tail with a tall paddle fin on top; heavy hind legs.
-- Joints and ends: front legs shorter-looking and thin with big hooked claws, hind legs thick with a bent Z; small
-- crest on the head; tail in four pieces thinning to a point.
local body, head, tail, clawsF, clawsB = {}, {}, {}, {}, {}

table.insert(body, { "box", { 1.3, 3.8, 0.16 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.08, color = "belly" })
-- sail: vertical slices (v = forward on a top face), flat-topped with a shallow dip in the middle; dark ribs on every
-- other slice, tapered to a point above the sail edge
local H, step = 3.0, 0.14
local k = 0
for v = -0.84, 0.845, step do
	k += 1
	local env = math.max(0, 1 - (math.abs(v) / 0.97) ^ 3) ^ 0.5
	local h = math.max(0.45, H * env * (1 - 0.12 * math.exp(-(v / 0.18) ^ 2)))
	table.insert(body, { "box", { 0.16, 0.33, h }, on = "body", face = "top", uv = { 0, v }, sink = 0.05, color = "sail" })
	if k % 2 == 1 then
		table.insert(body, { "box", { 0.22, 0.12, h + 0.3 }, on = "body", face = "top", uv = { 0, v }, sink = 0.08, color = "rib",
			taper = { 0.5, 0.6, axis = "y" } })
	end
end
-- dark stripes down the flanks, clear of the belly
for _, u in { -0.55, -0.15, 0.25, 0.65 } do
	table.insert(body, { "box", { 0.26, 0.75, 0.14 }, on = "body", face = "right", uv = { u, 0.38 }, sink = 0.07, color = "dark", mirror = true })
end

-- crocodile snout: wider rosette tip, nostrils far back near the eyes, mouth line, pointed teeth hanging from the jaw
table.insert(head, { "box", { 0.78, 0.48, 0.42 }, on = "muzzle", face = "front", uv = { 0, -0.1 }, sink = 0.08, color = "base", name = "tip", bevel = 0.08 })
table.insert(head, { "box", { 0.13, 0.13, 0.1 }, on = "muzzle", face = "top", uv = { 0.35, -0.55 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 1.2, 0.07, 0.09 }, on = "muzzle", face = "right", uv = { -0.45, -0.35 }, sink = 0.06, color = "black", mat = "smooth", mirror = true })
for _, v in { -0.55, -0.15, 0.25, 0.6 } do
	table.insert(head, { "box", { 0.11, 0.11, 0.24 }, on = "muzzle", face = "bottom", uv = { 0.62, v }, sink = 0.05, color = "tooth", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "-y" } })
end
table.insert(head, { "box", { 0.14, 0.14, 0.3 }, on = "tip", face = "bottom", uv = { 0.6, 0.2 }, sink = 0.05, color = "tooth", mat = "smooth", mirror = true,
	taper = { 0.3, 0.3, axis = "-y" } })
-- eyes high on the head sides with a brow ridge; small crest on the head top
table.insert(head, { "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.1, 0.35 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.14, 0.24, 0.1 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.5, 0.14, 0.18 }, on = "skull", face = "right", uv = { 0.1, 0.8 }, sink = 0.08, color = "dark", mirror = true })
table.insert(head, { "box", { 0.18, 0.9, 0.42 }, on = "skull", face = "top", uv = { 0, 0.0 }, sink = 0.06, color = "sail", taper = { 1, 0.4, axis = "y" } })

-- tail: tall paddle fin on top of every piece (rel: local +y = base end, z = up), dark bands
-- piece mid thickness (thick 1.0, taper 0.3, 4 pieces): 0.87, 0.64, 0.47, 0.35
for _, f in { { "tail", 0.87, 0.6 }, { "tail2", 0.64, 1.0 }, { "tail3", 0.47, 1.05 }, { "tail4", 0.35, 0.7 } } do
	table.insert(tail, { "box", { 0.14, 1.45, f[3] }, { 0, 0, f[2] / 2 + f[3] / 2 - 0.08 }, "sail", rel = f[1] })
end
for _, r in { { "tail2", 0.64 }, { "tail3", 0.47 } } do
	table.insert(tail, { "box", { r[2] + 0.06, 0.24, r[2] + 0.06 }, { 0, -0.35, 0 }, "dark", rel = r[1] })
end

-- claws: big hooked claws on the front feet, smaller ones behind
for _, c in { { -0.55, 0.3 }, { 0, 0.4 }, { 0.55, 0.3 } } do
	table.insert(clawsF, { "box", { 0.13, 0.16, c[2] }, on = "hoof", face = "front", uv = { c[1], 0.0 }, sink = 0.1, color = "claw", mat = "smooth",
		taper = { 0.35, { 1, 0.3 }, axis = "-z" } })
	table.insert(clawsB, { "box", { 0.15, 0.15, c[2] * 0.8 }, on = "hoof", face = "front", uv = { c[1], 0.0 }, sink = 0.1, color = "claw", mat = "smooth",
		taper = { 0.35, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Spinosaurus",
	scale = 0.78,
	bevel = 0.14,
	palette = { base = "46505E", dark = "263040", belly = "A4ACB4", sail = "D8482A", rib = "5A1C10", tooth = "F4EEDC", eye = "E8C040", claw = "E8DCC8", black = "0E0E12", hoof = "343F52" },
	body = { len = 5.4, w = 2.0, h = 1.7, tuck = 0.85 },
	leg = { len = 1.4, thick = 0.7, depth = 0.8, hoofH = 0.32, out = 0.25, inset = 0.35, knee = true, kneeAt = 0.5,
		shape = { taper = 0.75, flare = 1.3, shoulder = 0.45, lean = -4, shinLean = 4, shinTaper = 0.85, hoofSlope = 0.65 },
		hind = { thick = 1.45, depth = 1.4, lean = 14, hock = 10 } },
	neck = { len = 1.6, w = 1.25, d = 1.15, angle = 66, at = 0.15, inset = 0.0, taper = 0.82 },
	head = { w = 1.15, h = 0.95, len = 1.3, pitch = 4, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.68, h = 0.52, len = 2.3, v = -0.25, sink = 0.15, taper = { 0.78, { 1, 0.75 } } } },
	tail = { len = 5.6, thick = 1.0, angle = 95, at = 0.05, segments = 4, curve = 3, taper = 0.3 },
	add = { Body = body, Head = head, Tail = tail, ShinF = clawsF, ShinB = clawsB },
}
