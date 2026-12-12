-- Oviraptor (v1, 2026-11-27): Biped template. Feathered dinosaur: sandy level-backed body on long legs, a short tall
-- head with a tall rounded rust crest, a short toothless dark parrot beak (no studded muzzle), blue-grey feathered
-- arms held like small wings, a blue-grey feather cape on the back, and a tail ending in a spread feather fan.
local add = { Body = {}, Head = {}, Shin = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- blue-grey feather cape along the back
table.insert(add.Body, { "box", { 1.1, 2.2, 0.14 }, on = "body", face = "back", uv = { 0, 0.15 }, sink = 0.07, color = "feather" })

-- tall rounded crest: a tall plate, a lower front plate and a round-off cap
table.insert(add.Head, { "box", { 0.3, 0.9, 1.2 }, on = "skull", face = "top", uv = { 0, 0.15 }, sink = 0.1, color = "crest", name = "crest" })
table.insert(add.Head, { "box", { 0.3, 0.55, 0.55 }, on = "crest", face = "front", uv = { 0, 0.15 }, sink = 0.27, rot = { 45, 0, 0 }, color = "crest" })
table.insert(add.Head, { "box", { 0.3, 0.55, 0.55 }, on = "crest", face = "back", uv = { 0, 0.25 }, sink = 0.29, rot = { 45, 0, 0 }, color = "crest" })

-- short parrot beak: deep smooth base and a hooked tip
table.insert(add.Head, { "box", { 0.7, 0.6, 0.35 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.5, 0.35, 0.25 }, on = "beak", face = "front", uv = { 0, 0.15 }, sink = 0.05, color = "beak", mat = "smooth", name = "tip" })
table.insert(add.Head, { "box", { 0.34, 0.25, 0.25 }, on = "tip", face = "bottom", uv = { 0, 0.4 }, sink = 0.05, color = "beak", mat = "smooth" })

-- eyes: orange iris, black pupil
table.insert(add.Head, { "box", { 0.34, 0.34, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.2 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.2, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- dark feather ends on the arm-wings
table.insert(add.Arm, { "box", { 0.38, 0.5, 1.13 }, { 0, -0.6, 0 }, "dark", rel = "arm" })

-- feather fan at the tail tip: blades spread flat, each turned about the tail's up axis
for i, a in { -50, -25, 0, 25, 50 } do
	local r = math.rad(a)
	table.insert(add.Tail2, { "box", { i % 2 == 0 and 0.22 or 0.12, 1.6, 0.32 }, { 0, -0.95 - math.cos(r) * 0.75, math.sin(r) * 0.85 }, i % 2 == 0 and "dark" or "feather", rot = { a, 0, 0 }, rel = "tail2" })
end

-- toe claws
for _, u in { -0.45, 0, 0.45 } do
	table.insert(add.Shin, { "box", { 0.14, 0.14, 0.22 }, on = "foot", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Oviraptor",
	scale = 0.75,
	palette = { base = "C4965A", feather = "56606C", dark = "2C323C", crest = "B8602E", beak = "3A3632", eye = "F29A1E",
		black = "121214", claw = "2A2420" },
	body = { w = 1.5, h = 3.0, d = 1.5, lean = 75, hipAt = 0.25 },
	leg = { len = 2.8, thick = 0.6, depth = 0.75, out = 0.15, knee = true, kneeAt = 0.55, shin = 0.72, footLen = 1.2, footH = 0.3 },
	neck = { len = 1.8, w = 0.7, d = 0.75, angle = 22, rise = 0.3 },
	head = { w = 1.15, h = 1.25, len = 1.0, pitch = 0, up = 0.2, fwd = 0.25 },
	arm = { len = 1.9, thick = 0.3, depth = 1.05, at = 0.85, angle = -35, color = "feather" },
	tail = { len = 2.4, w = 0.9, t = 0.9, angle = 85, rise = 0.2, seg2 = { len = 1.6, w = 0.55, t = 0.55, angle = 90 } },
	add = add,
}
