-- Kakapo (shaped, 2026-11-28 rollout): Animals/Kakapo.luau with the shaping pass. Biped template.
-- Reads as itself by: a flat pale owl-like face disc on a big head, with whisker bristles fanning out beside a
-- short grey hooked parrot beak; a fat moss-green body finely barred in black on back, wings and crown; a pale
-- yellow-green belly; short thick legs on big grey parrot feet (two toes forward, two back).
-- Joints and ends: short stout leg (green feathered thigh, knee back; thick grey shank, fitted, thinning to the
-- ankle), zygodactyl feet with blunt claws; hooked beak tip hanging straight down from the upper bill's front;
-- almost no neck; short tail; wings narrowing to the tip.
local add = { Body = {}, Head = {}, Shin = {}, Arm = {}, Tail = {} }

local ARM_T, ARM_K = 0.32, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- flat pale face disc with eyes, the hooked beak on it and whisker bristles
table.insert(add.Head, { "box", { 1.9, 1.4, 0.16 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.06, color = "face", name = "disc" })
table.insert(add.Head, { "box", { 0.32, 0.32, 0.12 }, on = "disc", face = "front", uv = { 0.55, 0.35 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.48, 0.5, 0.45 }, on = "disc", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.6, { 0.85, 0.5 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.26, 0.22, 0.28 }, on = "beak", face = "bottom", uv = { 0, 0.55 }, sink = 0.05, color = "beak", mat = "smooth",
	taper = { 0.6, 0.45, axis = "-y" } })
for _, u in { 0.35, 0.55 } do
	table.insert(add.Head, { "box", { 0.08, 0.36, 0.12 }, on = "disc", face = "front", uv = { u, -0.45 }, sink = 0.04, rot = { 0, 0, u * 50 }, color = "whisk", mirror = true })
end

-- fine dark barring: thin staggered bars on the crown, the back and the wings
for i, v in { -0.6, -0.2, 0.2 } do
	table.insert(add.Head, { "box", { 1.2, 0.09, 0.12 }, on = "skull", face = "top", uv = { (i % 2 == 0) and 0.1 or -0.1, v - 0.2 }, sink = 0.06, color = "bar" })
end
for i, v in { -0.7, -0.4, -0.1, 0.2, 0.5, 0.8 } do
	table.insert(add.Body, { "box", { 1.3, 0.1, 0.12 }, on = "body", face = "back", uv = { (i % 2 == 0) and 0.12 or -0.12, v }, sink = 0.06 + 0.15 * 2.5 / 2 * (v + 1) / 2, color = "bar" })
end
for i, v in { -0.6, -0.25, 0.1, 0.45 } do
	table.insert(add.Arm, { "box", { 1.0, 0.1, 0.12 }, on = "arm", face = "right", uv = { (i % 2 == 0) and 0.1 or -0.1, v }, sink = armSink(v), color = "bar" })
end
table.insert(add.Tail, { "box", { 0.8, 0.1, 0.12 }, on = "tail", face = "back", uv = { 0, 0 }, sink = 0.06 + 0.3 * 0.15 / 2 * 0.5, color = "bar" })

-- pale yellow-green belly
table.insert(add.Body, { "box", { 1.9, 1.7, 0.14 }, on = "body", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "belly" })

-- parrot feet: two thick toes forward, two back, blunt dark claws
for _, u in { -0.45, 0.45 } do
	local nf, nb = "toeF" .. tostring(u), "toeB" .. tostring(u)
	table.insert(add.Shin, { "box", { 0.26, 0.22, 0.4 }, on = "foot", face = "front", uv = { u, 0 }, sink = 0.06, color = "grey", name = nf,
		taper = { 0.8, { 1, 0.7 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.18, 0.14, 0.16 }, on = nf, face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "claw", mat = "smooth",
		taper = { 0.5, { 1, 0.45 }, axis = "-z" } })
	table.insert(add.Shin, { "box", { 0.24, 0.2, 0.32 }, on = "foot", face = "back", uv = { u, 0 }, sink = 0.06, color = "grey", name = nb,
		taper = { 0.8, { 1, 0.7 }, axis = "z" } })
end

return {
	archetype = "Biped",
	name = "Kakapo",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "344C18", bar = "202C10", belly = "A6A848", face = "D6CC92", whisk = "A89C6A", beak = "5E5850",
		grey = "6A625A", claw = "3A3430", black = "0E0E0C", white = "FFFFFF" },
	body = { w = 2.7, h = 2.6, d = 2.5, lean = 35, hipAt = 0.15, taper = { 0.9, { 1, 0.85 } } },
	leg = { len = 1.5, thick = 0.62, depth = 0.66, x = 0.7, knee = true, kneeAt = 0.5, shin = 0.6, footLen = 1.0, footH = 0.28,
		color = "base", shinColor = "grey", foot = "grey",
		shape = { lean = 8, shinLean = 5, taper = 0.65, flare = 1.35, shinTaper = 0.8, shinFit = true, footTaper = { 0.9, { 1, 0.7 } } } },
	neck = { len = 0.6, w = 2.0, d = 1.9, angle = 15 },
	head = { w = 2.2, h = 1.8, len = 1.7, fwd = 0.15, up = 0.2 },
	arm = { len = 1.6, thick = ARM_T, depth = 1.3, at = 0.85, angle = -25, taper = ARM_K },
	tail = { len = 1.1, w = 1.2, t = 0.3, angle = 120, rise = 0.4, taper = 0.85 },
	add = add,
}
