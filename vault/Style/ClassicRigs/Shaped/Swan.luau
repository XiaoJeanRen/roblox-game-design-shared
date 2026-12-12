-- Swan (shaped, 2026-11-28 rollout): Animals/Swan.luau with the shaping pass. Biped template.
-- Reads as itself by: a very long thin neck bent into a deep S (five-piece chain: forward, back, forward) with the
-- head tipped down; an orange bill with a big black knob at its base and black lores; wings raised over the back as
-- arched plates (the mute swan's "busking"); a long low boat-shaped white body on short dark legs with wide webs.
-- Joints and ends: white thigh mostly inside the body, short dark shank, webs widening toward three pointed toes;
-- short pointed tail turned up.
local add = { Head = {}, Arm = {}, Shin = {}, Tail = {} }

-- bill: flat underside sloping to a narrower tip, black nail; black knob at the base, black lores, eyes
local BL, BH = 1.05, 0.46
table.insert(add.Head, { "box", { 0.55, BH, BL }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.08, color = "orange", mat = "smooth", name = "bill",
	taper = { 0.75, { 1, 0.55 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.3, 0.16, 0.16 }, { 0, -BH / 2 + 0.12, -BL / 2 + 0.05 }, "black", rel = "bill", mat = "smooth" })
table.insert(add.Head, { "box", { 0.38, 0.34, 0.42 }, on = "bill", face = "top", uv = { 0, -0.6 }, sink = 0.1, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 0.7, 0.42, 0.14 }, on = "skull", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })

-- raised wings: arched plates standing up off the folded wing (positions from the library model)
table.insert(add.Arm, { "box", { 0.3, 1.3, 1.0 }, { -0.04, -1.75, -0.35 }, "base", rel = "arm", rot = { -35, 0, 0 }, name = "plate1" })
table.insert(add.Arm, { "box", { 0.26, 0.9, 0.7 }, { -0.06, -2.5, -0.85 }, "base", rel = "arm", rot = { -65, 0, 0 } })

-- webbed toes
for _, u in { -0.62, 0, 0.62 } do
	table.insert(add.Shin, { "box", { 0.18, 0.1, 0.3 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.08, color = "black", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Swan",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "F4F4F0", orange = "E8701A", black = "141416", legs = "3A3632" },
	-- long low boat body: level, chest end narrower, back sloping in toward the chest
	body = { w = 2.5, h = 4.0, d = 2.2, lean = 80, hipAt = 0.32, taper = { 0.84, { 1, 0.8 } } },
	leg = { len = 1.8, thick = 0.5, depth = 0.52, x = 0.62, knee = true, kneeAt = 0.62, shin = 0.75, footLen = 1.4, footH = 0.24,
		color = "base", shinColor = "legs", foot = "legs",
		shape = { lean = 10, shinLean = 6, taper = 0.6, flare = 1.6, shinTaper = 0.85, footTaper = { 1.4, { 1, 0.4 } } } },
	-- deep S: forward off the chest, back, then forward again under the head
	neck = { len = 4.2, w = 0.75, d = 0.8, angle = 30, rise = 0.5, taper = 0.78, angles = { 42, 8, -24, -6, 34 } },
	head = { w = 0.9, h = 0.85, len = 1.3, fwd = 0.25, up = 0.0, pitch = 18 },
	arm = { len = 2.6, thick = 0.35, depth = 1.3, at = 0.55, angle = -128, sink = 0.25 },
	tail = { len = 1.2, w = 1.2, t = 0.35, angle = 115, rise = 0.5, taper = 0.45 },
	add = add,
}
