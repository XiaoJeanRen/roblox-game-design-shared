-- Echidna (shaped, 2026-11-28 rollout): Animals/Echidna.luau with the shaping pass. Quadruped template.
-- Joints and ends: short strong legs set wide (front braced, hind barely bent), dark feet with big pale claws;
-- wide round domed body; almost no neck; small head with tiny eyes and no visible ears; a long thin smooth tube
-- beak tapering to a small nose; no visible tail.
-- Reads as itself by: THICK cream spines with dark tips standing nearly upright all over the dome, the long thin
-- dark beak, the wide low dome and the big claws (hedgehog: short brown spines lying back, pointed snout, ears;
-- porcupine: long thin quills raised at the rear, blunt face).
local body, head = {}, {}

-- spine: a thick cream shaft rising from P (host-local) along d, with a dark point continuing it
local n = 0
local function spine(list, host, P, d, s, h, mirror)
	d = d.Unit
	local a = math.deg(math.atan2(d.Z, d.Y))
	local b = math.deg(math.asin(d.X))
	local c = P + d * (h / 2 - s * 0.45)
	n += 1
	local nm = "sp" .. n
	table.insert(list, { "box", { s, h, s }, { c.X, c.Y, c.Z }, "spine", rel = host, rot = { a, 0, -b }, name = nm, mirror = mirror or nil,
		mat = "smooth", taper = { 0.6, 0.6, axis = "y" } })
	table.insert(list, { "box", { s * 0.6, 0.3, s * 0.6 }, { 0, h / 2 + 0.11, 0 }, "tip", rel = nm, mirror = mirror or nil,
		mat = "smooth", taper = { 0.15, 0.15, axis = "y" } })
end

-- dome (top at y = 1.22, spans x +-0.92, z -0.92..1.02)
table.insert(body, { "box", { 2.3, 0.4, 2.6 }, { 0, 1.02, 0.05 }, "base", rel = "body", bevel = 0.14, taper = { 0.8, 0.75, axis = "y" } })
local rows = {
	{ -0.75, { -0.6, 0, 0.6 } }, { -0.25, { -0.8, -0.3, 0.3, 0.8 } }, { 0.25, { -0.6, 0, 0.6 } }, { 0.75, { -0.8, -0.3, 0.3, 0.8 } },
}
for _, r in rows do
	for _, x in r[2] do
		spine(body, "body", Vector3.new(x, 1.2, r[1]), Vector3.new(x * 0.25, 1, 0.35), 0.24, 0.62)
	end
end
-- rim of the body top around the dome, leaning out
for _, z in { -1.0, -0.35, 0.3, 0.95 } do
	spine(body, "body", Vector3.new(1.15, 0.88, z), Vector3.new(0.6, 1, 0.35), 0.24, 0.58, true)
end
-- front and rear edges
for _, x in { -0.45, 0.45 } do
	spine(body, "body", Vector3.new(x, 0.88, -1.3), Vector3.new(x * 0.4, 1, -0.1), 0.24, 0.55)
	spine(body, "body", Vector3.new(x, 0.88, 1.3), Vector3.new(x * 0.4, 1, 0.6), 0.24, 0.58)
end
-- upper flanks pointing out
for _, z in { -0.6, 0.1, 0.8 } do
	spine(body, "body", Vector3.new(1.3, 0.35, z), Vector3.new(1, 0.5, 0.3), 0.22, 0.5, true)
end
-- rump
for _, x in { -0.6, 0, 0.6 } do
	spine(body, "body", Vector3.new(x, 0.35, 1.5), Vector3.new(x * 0.4, 0.5, 1), 0.22, 0.5)
end
-- a few short spines on the back of the head (skull top y = 0.425)
for _, x in { -0.3, 0.3 } do
	spine(head, "skull", Vector3.new(x, 0.42, 0.2), Vector3.new(x * 0.5, 1, 0.5), 0.2, 0.36)
end

-- long thin smooth tube beak with a small dark nose end; tiny eyes
table.insert(head, { "box", { 0.3, 0.28, 1.7 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.1, color = "beak", mat = "smooth", name = "beak",
	taper = { 0.6, 0.6, axis = "-z" } })
table.insert(head, { "box", { 0.18, 0.16, 0.08 }, on = "beak", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth" })
table.insert(head, { "box", { 0.16, 0.16, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.06, 0.06, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })

-- big pale claws, high on the foot front; front claws longer (digging)
local clawsF, clawsB = {}, {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(clawsF, { "box", { 0.15, 0.13, 0.34 }, on = "hoof", face = "front", uv = { u, 0.65 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
	table.insert(clawsB, { "box", { 0.13, 0.11, 0.24 }, on = "hoof", face = "front", uv = { u, 0.65 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Echidna",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "5C3F26", spine = "EBDDB6", tip = "2A1C12", beak = "3A2C24", black = "0E0A08", white = "FFFFFF", claw = "EFE6D2", hoof = "2E2018" },
	body = { len = 3.0, w = 2.6, h = 1.8, tuck = 0.9 },
	leg = { len = 0.5, thick = 0.62, depth = 0.66, hoofH = 0.25, knee = true, kneeAt = 0.5, out = 0.18, inset = 0.3,
		shape = { taper = 0.65, flare = 1.38, shoulder = 0.4, lean = -4, shinLean = 3, shinTaper = 0.8, hoofSlope = 0.85 },
		hind = { thick = 1.0, depth = 1.05, lean = 8, hock = 6 } },
	neck = { len = 0.7, w = 0.95, d = 0.9, angle = 75, at = 0.0, inset = 0.03, taper = 0.9 },
	head = { w = 1.0, h = 0.85, len = 0.75, pitch = 12, up = 0.15, fwd = 0.3 },
	add = { Body = body, Head = head, ShinF = clawsF, ShinB = clawsB },
}
