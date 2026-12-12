-- Chimpanzee (v1, 2026-11-27): Biped template. Slim upright ape: black hair, bare tan face with big ears sticking
-- out sideways, wide pale muzzle, long arms with pale hands, no tail. Slimmer and lighter-faced than the Gorilla.
local add = { Head = {}, Body = {}, Leg = {} }

-- face: tan skin panel, brow ridge, eyes, wide pale muzzle with nostrils and mouth line
table.insert(add.Head, { "box", { 1.5, 1.4, 0.14 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "face", name = "face" })
table.insert(add.Head, { "box", { 1.6, 0.3, 0.3 }, on = "face", face = "front", uv = { 0, 0.62 }, sink = 0.05, color = "face", name = "brow" })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.09 }, on = "face", face = "front", uv = { 0.4, 0.22 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.4, 0.75, 0.55 }, on = "face", face = "front", uv = { 0, -0.5 }, sink = 0.05, color = "muzzle", mat = "smooth", name = "snout" })
table.insert(add.Head, { "box", { 0.18, 0.14, 0.09 }, on = "snout", face = "front", uv = { 0.2, 0.5 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.0, 0.09, 0.09 }, on = "snout", face = "front", uv = { 0, -0.35 }, color = "dark", mat = "smooth" })
-- big round ears sticking out sideways, with a darker inner panel
table.insert(add.Head, { "box", { 0.3, 0.85, 0.7 }, on = "skull", face = "right", uv = { 0, 0.05 }, sink = 0.1, color = "face", name = "ear", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.5, 0.4 }, on = "ear", face = "front", uv = { 0, 0 }, color = "dark", mat = "smooth", mirror = true })

-- pale chest skin is hairy on chimps: keep body black; pale feet soles
for _, u in { -0.5, 0.05, 0.55 } do
	table.insert(add.Leg, { "box", { 0.2, 0.14, 0.16 }, on = "foot", face = "front", uv = { u, -0.25 }, sink = 0.04, color = "hand", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Chimpanzee",
	scale = 0.9,
	palette = { base = "1E1A18", face = "C8986C", muzzle = "DCBC94", hand = "D2AC84", dark = "5A3E2C", black = "100E0E", white = "FFFFFF" },
	body = { w = 2.3, h = 2.8, d = 1.8, lean = 18, hipAt = 0.1 },
	leg = { len = 1.6, thick = 0.8, depth = 0.9, footLen = 1.3, footH = 0.3, foot = "hand" },
	neck = { len = 0.5, w = 1.1, d = 1.1, angle = 12 },
	head = { w = 1.9, h = 1.8, len = 1.7, fwd = 0.25, up = 0.05 },
	arm = { len = 3.1, thick = 0.72, depth = 0.8, at = 0.86, angle = 10, hand = { size = 0.88, color = "hand" } },
	add = add,
}
