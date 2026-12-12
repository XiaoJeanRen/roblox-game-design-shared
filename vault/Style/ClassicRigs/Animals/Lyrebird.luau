-- Lyrebird (v1, 2026-11-27): Biped template. Superb lyrebird male: plain brown ground bird with a small head, long
-- strong grey legs, and a very large upright lyre-shaped tail: two tall dark-brown outer feathers that bow outward
-- and curl out at the tips (three tilted boxes each, rufous bars), with a fan of thin pale filament feathers between.
local add = { Head = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- beak and eyes
table.insert(add.Head, { "box", { 0.32, 0.26, 0.6 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "beak", mat = "smooth" })
table.insert(add.Head, { "box", { 0.44, 0.44, 0.1 }, on = "skull", face = "right", uv = { 0.3, 0.2 }, sink = 0.05, color = "pale", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- paler grey-brown throat and belly
table.insert(add.Body, { "box", { 1.3, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "belly" })
-- darker wing ends
table.insert(add.Arm, { "box", { 1.1, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = 0.07, color = "dark" })

-- toes
for _, u in { -0.5, 0.5 } do
	table.insert(add.Leg, { "box", { 0.14, 0.12, 0.22 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

-- tail: the template box is the central filament; more thin pale filaments fan out beside it (local -Y = tip)
for i, x in { -0.75, -0.5, -0.25, 0.25, 0.5, 0.75 } do
	table.insert(add.Tail, { "box", { 0.12, 3.6, 0.1 }, { x, -0.1, (i % 2 == 0) and 0.12 or -0.12 }, "pale", rel = "tail", rot = { 0, 0, x * 12 } })
end
-- outer lyre feathers: base bowing out, middle upright leaning in, tip curling out
for _, s in { 1, -1 } do
	table.insert(add.Tail, { "box", { 0.36, 1.8, 0.3 }, { 0.6 * s, 0.85, 0 }, "dark", rel = "tail", rot = { 0, 0, 32 * s } })
	table.insert(add.Tail, { "box", { 0.34, 1.9, 0.28 }, { 1.12 * s, -0.75, 0 }, "dark", rel = "tail", rot = { 0, 0, -6 * s } })
	table.insert(add.Tail, { "box", { 0.32, 1.1, 0.26 }, { 1.3 * s, -1.95, 0 }, "dark", rel = "tail", rot = { 0, 0, 50 * s } })
	table.insert(add.Tail, { "box", { 0.42, 0.42, 0.34 }, { 1.68 * s, -2.25, 0 }, "rufous", rel = "tail", rot = { 0, 0, 60 * s } })
	for _, y in { -0.3, -1.1 } do
		table.insert(add.Tail, { "box", { 0.42, 0.16, 0.36 }, { 1.1 * s + 0.0, y, 0 }, "rufous", rel = "tail", rot = { 0, 0, -6 * s } })
	end
end

return {
	archetype = "Biped",
	name = "Lyrebird",
	scale = 0.7,
	palette = { base = "6A4A2E", dark = "3E2A1A", belly = "8C7258", pale = "E6DCC6", rufous = "B0582A", beak = "2A2420",
		black = "0C0C0E", white = "FFFFFF", legs = "5A5550" },
	body = { w = 1.9, h = 2.6, d = 1.9, lean = 45, hipAt = 0.2 },
	leg = { len = 2.0, thick = 0.34, x = 0.5, footLen = 0.95, footH = 0.2, color = "legs" },
	neck = { len = 1.3, w = 0.9, d = 0.9, angle = 15 },
	head = { w = 1.15, h = 1.05, len = 1.2, up = 0.2, fwd = 0.15 },
	arm = { len = 2.0, thick = 0.28, depth = 1.4, at = 0.85, angle = -40 },
	tail = { len = 4.0, w = 0.3, t = 0.12, angle = 165, rise = 0.4, color = "pale" },
	add = add,
}
