-- Lyrebird (shaped, 2026-11-28 rollout): Animals/Lyrebird.luau with the shaping pass. Biped template.
-- Reads as itself by: a very large upright lyre-shaped tail, two dark outer feathers that bow outward, rise and
-- curl out at the tips (rufous bars and tips), with a fan of thin pale filament feathers between; a plain brown
-- ground-bird body with a small head and pale eye ring; long strong grey legs.
-- Joints and ends: knee back, fitted shank angled forward and thinning, wedge feet with three toes; small bill
-- narrowing to the tip; wings narrowing to darker ends; filaments thinning to their tips.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {}, Tail = {} }

local ARM_T, ARM_K = 0.28, 0.75
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- bill narrowing to the tip, eye ring and eye
table.insert(add.Head, { "box", { 0.32, 0.26, 0.65 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "beak", mat = "smooth",
	taper = { 0.5, { 1, 0.5 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.44, 0.44, 0.1 }, on = "skull", face = "right", uv = { 0.3, 0.2 }, sink = 0.05, color = "pale", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.26, 0.26, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- paler grey-brown throat and belly; darker wing ends
table.insert(add.Body, { "box", { 1.3, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "belly" })
table.insert(add.Arm, { "box", { 1.1, 0.6, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "dark" })

-- toes
for _, c in { { -0.55, 0.32 }, { 0, 0.4 }, { 0.55, 0.32 } } do
	table.insert(add.Shin, { "box", { 0.13, 0.12, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "black", mat = "smooth",
		taper = { 0.5, { 1, 0.5 }, axis = "-z" } })
end

-- tail: the template box is the central filament; thin pale filaments fan out beside it (tail local -y = tip, up)
for i, x in { -0.75, -0.5, -0.25, 0.25, 0.5, 0.75 } do
	table.insert(add.Tail, { "box", { 0.13, 3.6, 0.1 }, { x, -0.1, (i % 2 == 0) and 0.12 or -0.12 }, "pale", rel = "tail", rot = { 0, 0, x * 12 },
		taper = { 0.5, 1, axis = "-y" } })
end
-- outer lyre feathers: base bowing out, middle upright leaning in, tip curling out, rufous bars and tip
for _, s in { 1, -1 } do
	table.insert(add.Tail, { "box", { 0.34, 1.8, 0.3 }, { 0.6 * s, 0.85, 0 }, "dark", rel = "tail", rot = { 0, 0, 32 * s }, taper = { 1.1, 1, axis = "-y" } })
	table.insert(add.Tail, { "box", { 0.38, 1.9, 0.28 }, { 1.12 * s, -0.75, 0 }, "dark", rel = "tail", rot = { 0, 0, -6 * s } })
	table.insert(add.Tail, { "box", { 0.36, 1.1, 0.26 }, { 1.3 * s, -1.95, 0 }, "dark", rel = "tail", rot = { 0, 0, 50 * s }, taper = { 0.8, 0.9, axis = "-y" } })
	table.insert(add.Tail, { "box", { 0.4, 0.42, 0.32 }, { 1.68 * s, -2.25, 0 }, "rufous", rel = "tail", rot = { 0, 0, 60 * s } })
	for _, y in { -0.3, -1.1 } do
		table.insert(add.Tail, { "box", { 0.46, 0.16, 0.36 }, { 1.1 * s, y, 0 }, "rufous", rel = "tail", rot = { 0, 0, -6 * s } })
	end
end

return {
	archetype = "Biped",
	name = "Lyrebird",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "6A4A2E", dark = "3E2A1A", belly = "8C7258", pale = "E6DCC6", rufous = "B0582A", beak = "2A2420",
		black = "0C0C0E", white = "FFFFFF", legs = "5A5550" },
	body = { w = 1.9, h = 2.6, d = 1.9, lean = 45, hipAt = 0.2, taper = { 0.85, { 1, 0.85 } } },
	leg = { len = 2.1, thick = 0.38, depth = 0.4, x = 0.5, knee = true, kneeAt = 0.5, shin = 0.8, footLen = 0.95, footH = 0.22, color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 10, shinLean = 8, taper = 0.7, flare = 1.4, shinTaper = 0.8, shinFit = true, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 1.3, w = 0.88, d = 0.9, angle = 15, taper = 0.85 },
	head = { w = 1.15, h = 1.05, len = 1.2, up = 0.2, fwd = 0.15 },
	arm = { len = 2.0, thick = ARM_T, depth = 1.4, at = 0.85, angle = -40, taper = ARM_K },
	tail = { len = 4.0, w = 0.3, t = 0.12, angle = 165, rise = 0.4, color = "pale" },
	add = add,
}
