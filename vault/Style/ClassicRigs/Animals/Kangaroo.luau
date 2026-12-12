-- Kangaroo (v1, 2026-11-27): Biped template. Leaning tan body, huge hind legs with long feet, small arms, long thick
-- tail resting back on the ground, long upright ears, pale belly with a pouch and a tiny joey head peeking out.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {} }

-- face: eyes, dark nose, mouth line
table.insert(add.Head, { "box", { 0.3, 0.34, 0.09 }, on = "skull", face = "front", uv = { 0.5, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.3, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, color = "dark", mat = "smooth" })
-- long ears with pale insides
table.insert(add.Head, { "box", { 0.42, 0.3, 1.2 }, on = "skull", face = "top", uv = { 0.55, -0.4 }, sink = 0.05, rot = { 0, 0, -10 }, color = "base", name = "ear", mirror = true })
table.insert(add.Head, { "box", { 0.24, 0.7, 0.08 }, on = "ear", face = "front", uv = { 0, 0.05 }, sink = 0.03, color = "pale", mirror = true })

-- pale belly, pouch, joey
table.insert(add.Body, { "box", { 1.3, 2.3, 0.14 }, on = "body", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "pale", name = "belly" })
table.insert(add.Body, { "box", { 1.15, 0.9, 0.34 }, on = "belly", face = "front", uv = { 0, -0.45 }, sink = 0.05, color = "pouch", name = "pouch" })
table.insert(add.Body, { "box", { 0.72, 0.55, 0.62 }, on = "pouch", face = "top", uv = { 0, 0.2 }, sink = 0.14, color = "base", name = "joey" })
table.insert(add.Body, { "box", { 0.12, 0.12, 0.08 }, on = "joey", face = "front", uv = { 0.45, 0.3 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Body, { "box", { 0.16, 0.14, 0.09 }, on = "joey", face = "front", uv = { 0, -0.35 }, color = "dark", mat = "smooth" })
table.insert(add.Body, { "box", { 0.16, 0.14, 0.4 }, on = "joey", face = "top", uv = { 0.65, 0 }, sink = 0.04, color = "base", mirror = true })

-- dark toe tips on the long feet, dark paws
table.insert(add.Shin, { "box", { 0.5, 0.22, 0.2 }, on = "foot", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "dark", mat = "smooth" })

return {
	archetype = "Biped",
	name = "Kangaroo",
	scale = 0.95,
	palette = { base = "A8703E", pale = "C9A374", pouch = "B08656", dark = "3A2A20", black = "14100C", white = "FFFFFF" },
	body = { w = 2.0, h = 3.0, d = 2.0, lean = 40, hipAt = 0.2 },
	leg = { len = 2.4, thick = 1.15, depth = 1.6, out = 0.25, knee = true, kneeAt = 0.45, shin = 0.6, footLen = 2.6, footH = 0.35 },
	neck = { len = 1.1, w = 0.95, d = 1.0, angle = 18, rise = 0.3 },
	head = { w = 1.3, h = 1.25, len = 1.6, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.0, h = 0.8, len = 0.8, v = -0.2 } },
	arm = { len = 1.3, thick = 0.4, depth = 0.45, at = 0.8, angle = 30, hand = { size = 0.52, color = "dark" } },
	tail = { len = 3.0, w = 0.95, t = 0.95, angle = 62, rise = 0.2, seg2 = { len = 2.2, w = 0.6, t = 0.6, angle = 84 } },
	add = add,
}
