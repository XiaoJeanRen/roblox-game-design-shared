-- Hedgehog (shaped, 2026-11-28 rollout): Animals/Hedgehog.luau with the shaping pass. Quadruped template.
-- Joints and ends: tiny legs mostly hidden under the body (front straight, hind barely bent), dark feet; tall
-- round body with a domed back; short pale neck; small pale head; narrow pointed snout with a black nose; tiny
-- round ears; no visible tail.
-- Reads as itself by: a dense coat of SHORT spines lying back over the top, sides and rump, in two mottled tones,
-- a spiny cap reaching onto the forehead, and the pale face / chest / belly (echidna: thick cream spines standing
-- up, long thin beak; porcupine: long quills raised at the rear; tenrec: black with yellow stripes).
local body, head = {}, {}

-- spike: tapered box rising from point P (host-local) along direction d; host = rel part
local n = 0
local function spike(list, host, P, d, s, h, col, mirror)
	d = d.Unit
	local a = math.deg(math.atan2(d.Z, d.Y))
	local b = math.deg(math.asin(d.X))
	local c = P + d * (h / 2 - s * 0.45)
	n += 1
	table.insert(list, { "box", { s, h, s }, { c.X, c.Y, c.Z }, col, rel = host, rot = { a, 0, -b }, mirror = mirror or nil,
		taper = { 0.2, 0.2, axis = "y" } })
end
local function tone(i) return (i % 3 == 0) and "tip" or "spike" end

-- dome top is at y = 1.08 (body local, body top 0.85), spans z -0.77..0.87
-- dense staggered rows (dome spans x -0.8..0.8), leaning back more toward the rear
local rows = {
	{ -1.0, 0.85, { -0.76, -0.38, 0, 0.38, 0.76 }, 42 }, -- front edge on the body top, ahead of the dome
	{ -0.62, 1.06, { -0.57, -0.19, 0.19, 0.57 }, 52 },
	{ -0.3, 1.06, { -0.76, -0.38, 0, 0.38, 0.76 }, 56 },
	{ 0.02, 1.06, { -0.57, -0.19, 0.19, 0.57 }, 60 },
	{ 0.34, 1.06, { -0.76, -0.38, 0, 0.38, 0.76 }, 63 },
	{ 0.66, 1.06, { -0.57, -0.19, 0.19, 0.57 }, 66 },
	{ 1.05, 0.85, { -0.76, -0.38, 0, 0.38, 0.76 }, 72 }, -- rear edge on the body top
}
local k = 0
for _, r in rows do
	for _, x in r[3] do
		k += 1
		local a = math.rad(r[4])
		local d = Vector3.new(x * 0.4, math.cos(a), math.sin(a))
		spike(body, "body", Vector3.new(x, r[2], r[1]), d, 0.27, 0.55, tone(k))
	end
end
-- rump: spines on the back face pointing back
for _, p in { { -0.6, 0.5 }, { -0.2, 0.55 }, { 0.2, 0.55 }, { 0.6, 0.5 }, { -0.4, 0.15 }, { 0, 0.18 }, { 0.4, 0.15 } } do
	k += 1
	spike(body, "body", Vector3.new(p[1], p[2], 1.2), Vector3.new(p[1] * 0.4, 0.35, 1), 0.27, 0.5, tone(k))
end
-- flanks: three staggered rows pointing out and back (mirrored)
for r, y in { 0.55, 0.2, -0.15 } do
	for _, z in (r % 2 == 1) and { -0.9, -0.45, 0, 0.45, 0.9 } or { -0.68, -0.22, 0.22, 0.68 } do
		k += 1
		spike(body, "body", Vector3.new(1.0, y, z), Vector3.new(1, 0.3, 0.8), 0.27, 0.5, tone(k), true)
	end
end
-- dome itself (brown skin under the spines) and the pale belly / chest
table.insert(body, { "box", { 1.9, 0.3, 2.2 }, { 0, 0.93, 0.05 }, "base", rel = "body", bevel = 0.12, taper = { 0.85, 0.75, axis = "y" } })
table.insert(body, { "box", { 1.3, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.07, color = "pale" })
table.insert(body, { "box", { 1.22, 0.84, 0.2 }, on = "body", face = "front", uv = { 0, -0.4 }, sink = 0.1, color = "pale" })

-- spiny cap over the back of the head (skull top at y = 0.5)
table.insert(head, { "box", { 1.0, 0.18, 0.55 }, { 0, 0.52, 0.15 }, "base", rel = "skull", bevel = 0.06 })
for i, x in { -0.3, 0.3, 0 } do
	spike(head, "skull", Vector3.new(x, 0.58, (i == 3) and 0.3 or 0.1), Vector3.new(x * 0.5, 0.75, 0.65), 0.26, 0.46, tone(i))
end
-- face: black nose on the pointed snout, bead eyes, tiny round ears
table.insert(head, { "box", { 0.26, 0.22, 0.16 }, on = "muzzle", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "black", mat = "smooth" })
table.insert(head, { "box", { 0.22, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.08, 0.08 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.28, 0.2, 0.26 }, on = "skull", face = "top", uv = { 0.8, -0.1 }, sink = 0.08, color = "pale", name = "ear", mirror = true, bevel = 0.05 })
table.insert(head, { "box", { 0.16, 0.12, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.04, color = "pink", mirror = true })

local claws = {}
for _, u in { -0.5, 0, 0.5 } do
	table.insert(claws, { "box", { 0.1, 0.08, 0.14 }, on = "hoof", face = "front", uv = { u, 0.2 }, sink = 0.05, color = "pale", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Hedgehog",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "452A16", spike = "8A5E36", tip = "E3CFA6", pale = "EAD3AC", leg = "6B4A30", black = "121212", white = "FFFFFF", hoof = "3A2414", pink = "E89A9A" },
	body = { len = 2.5, w = 2.1, h = 1.7, tuck = 0.85 },
	leg = { len = 0.45, thick = 0.5, depth = 0.55, hoofH = 0.2, knee = true, kneeAt = 0.5, out = 0.05, inset = 0.25, color = "leg",
		shape = { taper = 0.6, flare = 1.38, shoulder = 0.4, lean = -3, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.0, depth = 1.05, lean = 8, hock = 6 } },
	neck = { len = 0.7, w = 0.95, d = 0.95, angle = 70, at = 0.0, inset = 0.03, taper = 0.9 },
	head = { w = 1.2, h = 1.0, len = 0.9, pitch = 0, up = 0.2, fwd = 0.3, color = "pale",
		muzzle = { w = 0.55, h = 0.42, len = 0.85, v = -0.35, sink = 0.2, taper = { 0.5, { 1, 0.6 } } } },
	add = { Body = body, Head = head, ShinF = claws, ShinB = claws,
		Neck = { { "box", { 0.75, 0.6, 0.14 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.07, color = "pale" } } },
}
