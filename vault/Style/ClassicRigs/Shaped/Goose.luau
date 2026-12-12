-- Goose (shaped, 2026-11-28 rollout): Animals/Goose.luau with the shaping pass. Biped template.
-- Reads as itself by: a long neck held nearly straight up (a gentle three-piece arch, not the swan's S); a stout
-- orange bill, flat underneath and sloping to the tip, with a knob at its base; a heavy leaning white body with a
-- low hanging belly and grey-brown folded wings; tall orange legs standing well above the ground on webbed feet.
-- Joints and ends: white feathered thigh, orange shank angled forward, webs widening toward three pointed toes;
-- wings narrowing to darker tips; short raised tail narrowing to the tip.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {}, Tail = {} }

local ARM_T, ARM_K = 0.3, 0.7
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- bill: flat underside, top sloping down to a narrower tip; dark nail at the tip; knob at the base
local BL, BH = 1.05, 0.5
table.insert(add.Head, { "box", { 0.62, BH, BL }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.08, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.65, { 1, 0.5 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.3, 0.16, 0.16 }, { 0, -BH / 2 + 0.12, -BL / 2 + 0.05 }, "dark", rel = "bill", mat = "smooth" })
table.insert(add.Head, { "box", { 0.44, 0.38, 0.38 }, on = "skull", face = "top", uv = { 0, 0.62 }, sink = 0.12, color = "bill", mat = "smooth" })
-- eyes
table.insert(add.Head, { "box", { 0.28, 0.28, 0.08 }, on = "skull", face = "right", uv = { 0.3, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })

-- low hanging belly lobe between the legs (domestic goose)
table.insert(add.Body, { "box", { 1.5, 1.0, 0.36 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.12, color = "base", name = "lobe",
	taper = { 0.8, { 1, 0.7 }, axis = "-z" } })

-- darker wing tips and scaled feather rows
table.insert(add.Arm, { "box", { 1.0, 0.8, 0.14 }, on = "arm", face = "right", uv = { 0, -0.6 }, sink = armSink(-0.6), color = "wing2" })
for _, v in { 0.45, 0.05 } do
	table.insert(add.Arm, { "box", { 1.3, 0.1, 0.14 }, on = "arm", face = "right", uv = { 0, v }, sink = armSink(v), color = "wing2" })
end

-- webbed toes
for _, u in { -0.62, 0, 0.62 } do
	table.insert(add.Shin, { "box", { 0.18, 0.1, 0.3 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.08, color = "dark", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end

-- grey tail tip
table.insert(add.Tail, { "box", { 0.9, 0.5, 0.14 }, on = "tail", face = "back", uv = { 0, -0.55 }, sink = 0.07 + 0.4 * 0.3 / 2 * 0.775, color = "wing" })

return {
	archetype = "Biped",
	name = "Goose",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "F8F6F0", wing = "BCB4A6", wing2 = "8A8274", bill = "F28A1E", dark = "C25F10", black = "14161C", white = "FFFFFF" },
	body = { w = 2.4, h = 3.4, d = 2.3, lean = 62, hipAt = 0.42, taper = { 0.86, { 1, 0.8 } } },
	leg = { len = 2.3, thick = 0.46, depth = 0.5, x = 0.62, knee = true, kneeAt = 0.55, shin = 0.75, footLen = 1.35, footH = 0.24,
		color = "base", shinColor = "bill", foot = "bill",
		shape = { lean = 10, shinLean = 6, taper = 0.6, flare = 1.6, shinTaper = 0.85, footTaper = { 1.35, { 1, 0.4 } } } },
	-- long neck held nearly upright, a gentle forward arch at the top
	neck = { len = 3.0, w = 0.95, d = 1.0, angle = 8, rise = 0.25, taper = 0.8, angles = { 14, 0, 12 } },
	head = { w = 1.2, h = 1.15, len = 1.45, fwd = 0.25, up = 0.05 },
	arm = { len = 2.4, thick = ARM_T, depth = 1.6, at = 0.6, angle = -70, color = "wing", taper = ARM_K },
	tail = { len = 1.5, w = 1.3, t = 0.4, angle = 122, rise = 0.6, taper = 0.7 },
	add = add,
}
