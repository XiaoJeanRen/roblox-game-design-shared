-- Sifaka (v1, 2026-11-27): Biped template. Upright white fluffy lemur on very long strong legs: bare black face with
-- orange eyes, dark brown cap, golden patches on the upper arms and thighs, black hands and feet, long white tail
-- hanging down behind with a curl at the end.
local add = { Head = {}, Body = {}, Leg = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- dark brown cap and small hidden ears
table.insert(add.Head, { "box", { 1.36, 1.0, 0.24 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.1, color = "cap", name = "cap" })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.2 }, on = "skull", face = "right", uv = { -0.3, 0.45 }, sink = 0.06, color = "white", mirror = true })
-- bare black face with orange eyes
table.insert(add.Head, { "box", { 1.1, 0.95, 0.12 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.05, color = "black", name = "face" })
table.insert(add.Head, { "box", { 0.3, 0.28, 0.09 }, on = "face", face = "front", uv = { 0.5, 0.35 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.12, 0.06 }, on = "eye", face = "front", uv = { 0, 0 }, color = "pupil", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.18, 0.09 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, color = "pupil", mat = "smooth" })

-- creamy chest
table.insert(add.Body, { "box", { 1.1, 1.5, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "cream" })

-- golden thigh and upper-arm patches (wrap boxes 0.08 bigger than the limb)
table.insert(add.Leg, { "box", { 0.68, 0.7, 0.78 }, { 0, 0.05, 0 }, "gold", rel = "leg" })
table.insert(add.Arm, { "box", { 0.5, 0.8, 0.55 }, { 0, 0.4, 0 }, "gold", rel = "arm" })

-- black toes
for _, u in { -0.45, 0.45 } do
	table.insert(add.Shin, { "box", { 0.2, 0.14, 0.18 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

-- a pale tip ring on the tail curl
table.insert(add.Tail2, { "box", { 0.5, 0.4, 0.5 }, on = "tail2", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "cream" })

return {
	archetype = "Biped",
	name = "Sifaka",
	scale = 0.8,
	palette = { base = "F2F0EA", white = "F2F0EA", cream = "E2D6B8", cap = "5A3A22", black = "141210", eye = "F2901E", pupil = "0A0A0A",
		gold = "D8A23A" },
	body = { w = 1.6, h = 2.2, d = 1.35, lean = 8, hipAt = 0.12 },
	leg = { len = 2.6, thick = 0.6, depth = 0.7, knee = true, kneeAt = 0.5, shin = 0.8, footLen = 1.2, footH = 0.3, foot = "black" },
	neck = { len = 0.6, w = 0.9, d = 0.9, angle = 5 },
	head = { w = 1.5, h = 1.3, len = 1.3, fwd = 0.25, up = 0.2,
		muzzle = { w = 0.7, h = 0.55, len = 0.7, v = -0.3, sink = 0.3, color = "black" } },
	arm = { len = 2.0, thick = 0.42, depth = 0.47, at = 0.85, angle = 35, hand = { size = 0.55, color = "black" } },
	tail = { len = 2.4, w = 0.5, t = 0.5, angle = 45, rise = 0.5, seg2 = { len = 1.6, w = 0.44, t = 0.44, angle = 110 } },
	add = add,
}
