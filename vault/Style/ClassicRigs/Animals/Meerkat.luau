-- Meerkat (v1, 2026-11-27): Biped template. Small sentry standing bolt upright: slim sandy body, pale belly, dark
-- eye patches, small dark ears, pointed snout, arms held up at the chest, thin tail with a dark tip propping it up.
local add = { Head = {}, Body = {}, Arm = {} }

-- face: dark eye patches with eyes, dark nose on the snout, small dark ears
table.insert(add.Head, { "box", { 0.36, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.48, 0.25 }, sink = 0.05, color = "dark", name = "patch", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.09 }, on = "patch", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.2, 0.1 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 0.3, 0.36, 0.14 }, on = "skull", face = "right", uv = { 0.15, 0.2 }, sink = 0.05, color = "dark", mirror = true })

-- pale belly and faint dark bands across the back
table.insert(add.Body, { "box", { 0.8, 1.8, 0.14 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "pale" })
for _, v in { -0.4, -0.1, 0.2 } do
	table.insert(add.Body, { "box", { 0.9, 0.16, 0.12 }, on = "body", face = "back", uv = { 0, v }, sink = 0.06, color = "band" })
end

return {
	archetype = "Biped",
	name = "Meerkat",
	scale = 0.8,
	palette = { base = "AA7E4A", pale = "CDB088", band = "6E4E2C", dark = "3A2A1C", black = "120E0A", white = "FFFFFF" },
	body = { w = 1.2, h = 2.4, d = 1.1, lean = 0, hipAt = 0.1 },
	leg = { len = 0.95, thick = 0.45, depth = 0.55, out = 0.1, footLen = 0.8, footH = 0.25, foot = "dark" },
	neck = { len = 0.75, w = 0.7, d = 0.82, angle = 0 },
	head = { w = 1.05, h = 0.95, len = 1.25, fwd = 0.2, up = 0.15,
		muzzle = { w = 0.6, h = 0.45, len = 0.6, v = -0.3 } },
	arm = { len = 0.85, thick = 0.3, depth = 0.32, at = 0.78, angle = 68, sink = 0.12, hand = { size = 0.36, color = "dark" } },
	tail = { len = 1.6, w = 0.28, t = 0.28, angle = 66, rise = 0.7, seg2 = { len = 0.8, w = 0.22, t = 0.22, angle = 84, color = "dark" } },
	add = add,
}
