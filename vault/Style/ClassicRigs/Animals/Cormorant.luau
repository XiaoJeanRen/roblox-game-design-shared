-- Cormorant (v1, 2026-11-27): Biped template. Great cormorant: upright slim dark glossy body, a long neck with a
-- bend, a small dark head with a green eye, a long thin grey beak with a hooked tip, a bare yellow throat patch,
-- a long stiff tail pointing down, short black legs with big webbed feet.
local add = { Head = {}, Body = {}, Leg = {}, Tail = {} }

-- folded wings: slightly browner glossy panels on the sides with a scaled edge
table.insert(add.Body, { "box", { 1.6, 2.2, 0.14 }, on = "body", face = "right", uv = { -0.1, 0.05 }, sink = 0.07, color = "wing", name = "wing", mirror = true })
for _, v in { -0.5, -0.1, 0.3 } do
	table.insert(add.Body, { "box", { 1.2, 0.1, 0.1 }, on = "wing", face = "right", uv = { 0, v }, sink = 0.04, color = "base", mirror = true })
end

-- head: green eye on a pale ring, white cheek, yellow throat, long hooked beak
table.insert(add.Head, { "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.25, 0.15 }, sink = 0.05, color = "eyering", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.18, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.04, color = "eye", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.4, 0.3, 0.14 }, on = "skull", face = "right", uv = { -0.3, -0.4 }, sink = 0.07, color = "cheek", mirror = true })
table.insert(add.Head, { "box", { 0.7, 0.7, 0.22 }, on = "skull", face = "bottom", uv = { 0, 0.2 }, sink = 0.06, color = "throat", mat = "smooth" })
table.insert(add.Head, { "box", { 0.22, 0.2, 1.3 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.2, 0.28, 0.16 }, { 0, -0.12, -0.62 }, "hook", rel = "beak", mat = "smooth" })

-- webbed feet: wide flat pale-black webs in front of each foot
table.insert(add.Leg, { "box", { 1.0, 0.12, 0.5 }, on = "foot", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "web", mat = "smooth" })

return {
	archetype = "Biped",
	name = "Cormorant",
	scale = 0.55,
	palette = { base = "1C2220", wing = "3A3428", eyering = "D8DCD0", eye = "2E9A5A", cheek = "E8E6DE", throat = "E8B82A",
		beak = "6A6660", hook = "2A2826", legs = "1A1A1A", web = "3A3A3C" },
	body = { w = 2.0, h = 3.4, d = 2.0, lean = 15, hipAt = 0.15 },
	leg = { len = 1.6, thick = 0.4, x = 0.5, footLen = 0.9, footH = 0.2, color = "legs", foot = "legs" },
	neck = { len = 2.3, w = 0.8, d = 0.8, angle = 25, rise = 0.2, color = "base" },
	head = { w = 1.0, h = 0.95, len = 1.1, fwd = 0.35, up = 0.3, color = "base" },
	tail = { len = 1.6, w = 0.9, t = 0.25, angle = 170, rise = 0.2, color = "base" },
	add = add,
}
