-- Tenrec (shaped, 2026-11-28 rollout): Animals/Tenrec.luau with the shaping pass. Quadruped template.
-- Lowland streaked tenrec. Joints and ends: short legs (front straight, hind slightly bent), dark feet; low round
-- body; short neck carrying a crest of long yellow spines; long pointed snout ending in a pink nose; small round
-- ears; no tail.
-- Reads as itself by: black with bright yellow stripes along the back and flanks, rows of short yellow spikes
-- standing on the stripes with black quills between, and the yellow spine crest on the neck (hedgehog: brown,
-- dense spines all over; echidna: cream spines, thin beak; porcupine: long quills).
local body, neck, head = {}, {}, {}

-- spike: tapered box rising from point P (host-local) along direction d; host = rel part
local function spike(list, host, P, d, s, h, col, mirror, mat)
	d = d.Unit
	local a = math.deg(math.atan2(d.Z, d.Y))
	local b = math.deg(math.asin(d.X))
	local c = P + d * (h / 2 - s * 0.45)
	table.insert(list, { "box", { s, h, s }, { c.X, c.Y, c.Z }, col, rel = host, rot = { a, 0, -b }, mirror = mirror or nil, mat = mat,
		taper = { 0.2, 0.2, axis = "y" } })
end

-- yellow stripes along the back and one along each flank (body top y = 0.65, half width 0.9, half length 1.4)
table.insert(body, { "box", { 0.22, 2.5, 0.12 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.06, color = "yellow" })
table.insert(body, { "box", { 0.22, 2.5, 0.12 }, on = "body", face = "top", uv = { 0.6, 0 }, sink = 0.06, color = "yellow", mirror = true })
table.insert(body, { "box", { 2.4, 0.22, 0.12 }, on = "body", face = "right", uv = { 0, 0.35 }, sink = 0.06, color = "yellow", mirror = true })
-- short yellow spikes standing on the stripes, leaning back
for i, z in { -1.05, -0.5, 0.05, 0.6, 1.1 } do
	for _, x in { 0, 0.54, -0.54 } do
		local zz = z + ((x == 0) and 0.25 or 0)
		if zz < 1.25 then
			spike(body, "body", Vector3.new(x, 0.65, zz), Vector3.new(x * 0.3, 1, 0.6), 0.2, 0.42, "yellow", nil, "smooth")
		end
	end
end
-- longer black quills between the stripes
for i, z in { -0.75, -0.15, 0.45, 1.0 } do
	local x = (i % 2 == 0) and 0.27 or -0.27
	spike(body, "body", Vector3.new(x, 0.65, z), Vector3.new(x * 0.5, 1, 0.5), 0.12, 0.6, "black", nil, "smooth")
	spike(body, "body", Vector3.new(-x, 0.65, z + 0.3), Vector3.new(-x * 0.5, 1, 0.5), 0.12, 0.55, "black", nil, "smooth")
end
-- small yellow spikes along the flank stripe, pointing out and back
for _, z in { -0.8, -0.2, 0.4, 1.0 } do
	spike(body, "body", Vector3.new(0.9, 0.23, z), Vector3.new(1, 0.4, 0.7), 0.18, 0.36, "yellow", true, "smooth")
end
table.insert(body, { "box", { 1.1, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.07, color = "dark" })

-- crest of long yellow spines on the neck (neck local +z faces up-back, -y runs back toward the body)
for i, y in { 0.2, -0.1, -0.4 } do
	for _, x in { -0.3, 0.3 } do
		spike(neck, "neck", Vector3.new(x + ((i == 2) and 0.0 or 0), y, 0.45), Vector3.new(x * 0.6, -0.55, 1), 0.16, 0.75, "yellow", nil, "smooth")
	end
end

-- face: yellow stripe down the snout, pink nose, eyes in yellow patches, small round ears
table.insert(head, { "box", { 0.14, 1.0, 0.12 }, on = "muzzle", face = "top", uv = { 0, 0.1 }, sink = 0.08, color = "yellow" })
table.insert(head, { "box", { 0.18, 0.6, 0.12 }, on = "skull", face = "top", uv = { 0, 0 }, sink = 0.06, color = "yellow" })
table.insert(head, { "box", { 0.22, 0.18, 0.14 }, on = "muzzle", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "pink", mat = "smooth" })
table.insert(head, { "box", { 0.34, 0.32, 0.12 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, sink = 0.06, color = "yellow", name = "patch", mirror = true })
table.insert(head, { "box", { 0.2, 0.2, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.3, 0.3, 0.14 }, on = "skull", face = "right", uv = { -0.2, 0.45 }, sink = 0.06, color = "dark", mirror = true, bevel = 0.05 })

return {
	archetype = "Quadruped",
	name = "Tenrec",
	scale = 0.6,
	bevel = 0.12,
	palette = { base = "1A1A1C", dark = "2C2A2A", yellow = "F2C21A", pink = "E58A9A", black = "0E0E0E", white = "FFFFFF", hoof = "3A2E28" },
	body = { len = 2.8, w = 1.8, h = 1.3, tuck = 0.88 },
	leg = { len = 0.5, thick = 0.42, depth = 0.48, hoofH = 0.16, knee = true, kneeAt = 0.5, out = 0.08, inset = 0.25,
		shape = { taper = 0.6, flare = 1.38, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 8 } },
	neck = { len = 0.85, w = 1.15, d = 0.95, angle = 70, at = 0.12, inset = 0.03, taper = 0.88 },
	head = { w = 1.05, h = 0.85, len = 0.85, pitch = 10, up = 0.2, fwd = 0.25,
		muzzle = { w = 0.5, h = 0.4, len = 1.15, v = -0.2, sink = 0.2, taper = { 0.4, { 1, 0.5 } } } },
	add = { Body = body, Neck = neck, Head = head },
}
