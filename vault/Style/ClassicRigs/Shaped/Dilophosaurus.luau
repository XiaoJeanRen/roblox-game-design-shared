-- Dilophosaurus (shaped, 2026-11-28 rollout): Animals/Dilophosaurus.luau with the shaping pass. Biped template.
-- Joints and ends: slim leaning body narrower at the shoulders; tapered thigh plate with the knee back, fitted shin
-- angled forward to a wedge foot with three pointed claws; long S-neck; long head with a snout narrowing to the nose,
-- a notch (dark kink) where snout meets skull, a jaw bone with teeth; arms bent at the elbow with two hooked claws;
-- long tail thinning to a point.
-- Reads as itself: the two thin tall red crests along the head top (trapezoids, wider at the base, dark band), the
-- yellow bars and spots on dark green, the snout notch.
local add = { Body = {}, Neck = {}, Head = {}, Jaw = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- yellow belly, yellow bars across the back, yellow spots on the sides; back and sides slope in toward the chest
table.insert(add.Body, { "box", { 0.8, 2.8, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "yellow" })
for _, v in { -0.45, -0.05, 0.35, 0.7 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 0.85 - 0.15 * k, 0.24, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07 + 0.225 * k, color = "yellow" })
end
for _, p in { { -0.45, 0.4 }, { 0.15, 0.1 }, { -0.1, -0.35 }, { 0.4, -0.5 } } do
	local k = (p[2] + 1) / 2
	table.insert(add.Body, { "box", { 0.3, 0.3, 0.14 }, on = "body", face = "right", uv = { p[1], p[2] }, sink = 0.07 + 0.14 * k, color = "yellow", mirror = true })
end
for _, v in { -0.5, 0.0, 0.5 } do
	table.insert(add.Tail, { "box", { 0.62, 0.24, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07 + 0.126 * (1 - v) / 2, color = "yellow" })
end
for _, v in { -0.2, 0.45 } do
	table.insert(add.Tail2, { "box", { 0.38, 0.22, 0.14 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.07 + 0.22 * (1 - v) / 2, color = "yellow" })
end
table.insert(add.Neck, { "box", { 0.5, 0.24, 0.14 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.09, color = "yellow" })

-- two thin tall crests along the skull top: trapezoids (top shorter than the base), dark band across each
for _, u in { -0.62, 0.62 } do
	table.insert(add.Head, { "box", { 0.1, 1.5, 0.95 }, on = "skull", face = "top", uv = { u, 0.1 }, sink = 0.05, color = "crest", name = u < 0 and "crestL" or "crestR",
		taper = { 1, 0.4, axis = "y" } })
end
table.insert(add.Head, { "box", { 0.85, 0.14, 0.06 }, on = "crestR", face = "right", uv = { 0, 0.15 }, sink = 0.03, color = "dark", mat = "smooth" })
table.insert(add.Head, { "box", { 0.85, 0.14, 0.06 }, on = "crestL", face = "left", uv = { 0, 0.15 }, sink = 0.03, color = "dark", mat = "smooth" })

-- eyes, nostrils, the notch at the back of the snout, pointed teeth
table.insert(add.Head, { "box", { 0.34, 0.32, 0.08 }, on = "skull", face = "right", uv = { 0.2, 0.25 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.24, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.08 }, on = "muzzle", face = "front", uv = { 0.45, 0.25 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.26, 0.08 }, on = "muzzle", face = "right", uv = { -0.65, -0.5 }, sink = 0.06, color = "black", mat = "smooth", mirror = true })
for _, v in { 0.75, 0.15, -0.35 } do
	table.insert(add.Head, { "box", { 0.11, 0.13, 0.22 }, on = "muzzle", face = "bottom", uv = { 0.65, v }, sink = 0.06, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "-y" } })
end
for _, v in { 0.55, 0.05, -0.4 } do
	table.insert(add.Jaw, { "box", { 0.1, 0.12, 0.16 }, on = "jaw", face = "top", uv = { 0.58, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "y" } })
end

-- two hooked claws per hand
for _, u in { -0.5, 0.5 } do
	table.insert(add.Arm, { "box", { 0.09, 0.11, 0.32 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.04, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-y" } })
end
-- three pointed claws on every foot
for _, c in { { -0.55, 0.3 }, { 0, 0.38 }, { 0.55, 0.3 } } do
	table.insert(add.Shin, { "box", { 0.16, 0.16, c[2] }, on = "foot", face = "front", uv = { c[1], -0.25 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.35, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Dilophosaurus",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "264216", dark = "16260E", yellow = "E2BC34", crest = "C24A26", eye = "F2D040", black = "14161C", white = "FBFBF4", claw = "1E1C18" },
	body = { w = 1.3, h = 3.4, d = 1.5, lean = 74, hipAt = 0.32, taper = { 0.78, { 1, 0.7 } } },
	leg = { len = 3.0, thick = 0.62, depth = 0.82, out = 0.15, knee = true, kneeAt = 0.5, shin = 0.7, footLen = 1.3, footH = 0.4,
		shape = { lean = 17, shinLean = 13, taper = 0.5, flare = 1.65, shinTaper = 0.66, shinFit = true, footTaper = { 0.75, { 1, 0.45 } } } },
	neck = { len = 2.0, w = 0.75, d = 0.85, angle = 32, rise = 0.25, taper = 0.8, angles = { 45, 15 } },
	head = { w = 0.86, h = 0.8, len = 1.6, pitch = 6, up = 0.2, fwd = 0.35,
		muzzle = { w = 0.66, h = 0.5, len = 1.4, v = 0.2, sink = 0.3, taper = { 0.72, { 1, 0.7 } } },
		jaw = { w = 0.56, h = 0.3, len = 2.5, fwd = 0.4 } },
	arm = { len = 0.95, thick = 0.32, at = 0.86, angle = 35, taper = 0.85, elbow = { len = 0.85, angle = 78, thick = 0.9, taper = 0.8 },
		hand = { size = 0.36, color = "dark" } },
	tail = { len = 3.0, w = 0.9, t = 0.9, angle = 84, rise = 0.2, taper = 0.72, seg2 = { len = 3.4, w = 0.62, t = 0.62, angle = 90, taper = 0.3 } },
	add = add,
}
