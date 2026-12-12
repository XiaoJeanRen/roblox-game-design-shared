-- Raptor (shaped pilot, 2026-11-27): Animals/Raptor.luau with the shaping pass. Biped template.
-- Species notes (velociraptor): lean body held level, narrower at the chest; S-necked; long narrow head with a
-- snout narrowing to the nose and a jaw bone with teeth; bird-like legs (thigh plate with the knee back, fitted
-- shank angled forward, wedge foot) with the big raised sickle claw on each foot and small toe claws; long arms bent
-- at the elbow ending in three claws; long stiff tail held LEVEL behind, thinning to a point; dark back stripes,
-- small feather crest.
local add = { Body = {}, Neck = {}, Head = {}, Jaw = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- pale belly panel (the belly side stays flat)
table.insert(add.Body, { "box", { 0.9, 2.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
-- dark stripes across the back and down the sides; back and sides slope in toward the chest: sink follows
for _, v in { -0.4, -0.02, 0.32, 0.64 } do
	local k = (v + 1) / 2
	table.insert(add.Body, { "box", { 1.0, 0.28, 0.14 }, on = "body", face = "back", uv = { 0, v }, sink = 0.07 + 0.24 * k, color = "dark" })
	table.insert(add.Body, { "box", { 0.9, 0.28, 0.14 }, on = "body", face = "right", uv = { -0.35, v }, sink = 0.06 + 0.1 * k, color = "dark", mirror = true })
end
-- tail stripes: the tail pieces thin toward the tip (v = -1)
for _, v in { -0.5, 0.0, 0.5 } do
	table.insert(add.Tail, { "box", { 0.75, 0.28, 0.14 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.07 + 0.125 * (1 - v) / 2, color = "dark" })
end
for _, v in { -0.2, 0.45 } do
	table.insert(add.Tail2, { "box", { 0.45, 0.26, 0.14 }, on = "tail2", face = "back", uv = { 0, v }, sink = 0.07 + 0.2 * (1 - v) / 2, color = "dark" })
end
-- feather crest along the neck back
for _, v in { -0.3, 0.35 } do
	table.insert(add.Neck, { "box", { 0.22, 0.5, 0.5 }, on = "neck", face = "back", uv = { 0, v }, sink = 0.27, rot = { 45, 0, 0 }, color = "crest" })
end

-- head: eyes, brow, nostrils, pointed upper teeth
table.insert(add.Head, { "box", { 0.36, 0.34, 0.08 }, on = "skull", face = "right", uv = { 0.15, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.26, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.7, 0.18 }, on = "skull", face = "top", uv = { 0.55, 0.2 }, sink = 0.06, color = "dark", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.08 }, on = "muzzle", face = "front", uv = { 0.45, 0.4 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
for _, v in { 0.7, 0.2, -0.3 } do
	table.insert(add.Head, { "box", { 0.12, 0.14, 0.24 }, on = "muzzle", face = "bottom", uv = { 0.7, v }, sink = 0.06, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "-y" } })
end
for _, v in { 0.6, 0.1 } do
	table.insert(add.Jaw, { "box", { 0.1, 0.12, 0.18 }, on = "jaw", face = "top", uv = { 0.7, v }, sink = 0.04, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "y" } })
end

-- big sickle claw raised on each foot, tilted forward like a hook; two small toe claws held high on the toe end
table.insert(add.Shin, { "box", { 0.16, 0.42, 0.62 }, on = "foot", face = "top", uv = { -0.2, -0.1 }, sink = 0.12, rot = { -30, 0, 0 }, color = "claw", mat = "smooth",
	taper = { 0.6, 0.2, axis = "y" } })
for _, u in { -0.45, 0.45 } do
	table.insert(add.Shin, { "box", { 0.13, 0.14, 0.28 }, on = "foot", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

-- three claws on each hand (the Biped hand has no claw option: tapered boxes on the hand's underside)
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Arm, { "box", { 0.08, 0.1, 0.34 }, on = "hand", face = "bottom", uv = { u, 0.3 }, sink = 0.04, color = "claw", mat = "smooth",
		taper = { 0.4, 0.4, axis = "-y" } })
end

return {
	archetype = "Biped",
	name = "Raptor",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "5C5230", dark = "2A2416", belly = "D6CC9C", crest = "8C3A22", eye = "F2C230", black = "14161C", white = "FBFBF4", claw = "1E1C18" },
	body = { w = 1.4, h = 3.2, d = 1.6, lean = 80, hipAt = 0.3, taper = { 0.75, { 1, 0.7 } } },
	leg = { len = 2.9, thick = 0.62, depth = 0.8, out = 0.15, knee = true, kneeAt = 0.55, shin = 0.7, footLen = 1.3, footH = 0.42,
		shape = { lean = 18, shinLean = 14, taper = 0.5, flare = 1.7, shinTaper = 0.65, shinFit = true, footTaper = { 0.75, { 1, 0.45 } } } },
	neck = { len = 1.9, w = 0.75, d = 0.85, angle = 40, rise = 0.3, taper = 0.8, angles = { 48, 15 } },
	head = { w = 0.9, h = 0.8, len = 2.2, pitch = 6, up = 0.2, fwd = 0.35,
		muzzle = { w = 0.7, h = 0.5, len = 1.3, v = 0.25, sink = 0.3, taper = { 0.75, { 1, 0.7 } } },
		jaw = { w = 0.6, h = 0.3, len = 2.6, fwd = 0.35 } },
	arm = { len = 1.1, thick = 0.34, at = 0.85, angle = 40, taper = 0.85, elbow = { len = 1.0, angle = 85, thick = 0.9, taper = 0.8 },
		hand = { size = 0.32, color = "dark" } },
	tail = { len = 3.0, w = 1.0, t = 1.0, angle = 88, rise = 0.2, taper = 0.75, seg2 = { len = 3.4, w = 0.7, t = 0.7, angle = 91, taper = 0.3 } },
	add = add,
}
