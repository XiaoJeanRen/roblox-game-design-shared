-- Porcupine (shaped, 2026-11-28 rollout): Animals/Porcupine.luau with the shaping pass. Quadruped template.
-- Joints and ends: short thick legs (front braced, hind barely bent), dark feet with small claws; big round dark
-- body; short neck; blunt round brown face with a large black nose, small eyes and tiny ears; short thick tail
-- with quills.
-- Reads as itself by: LONG thin quills (brown shaft, cream tip) lying flat at the front and RAISED steeply at the
-- rear in a fan, the biggest animal of the batch, the blunt brown face (echidna: thick upright cream spines and a
-- thin beak; hedgehog: short dense spines, pointed snout).
local body, head, tail = {}, {}, {}

-- quill: a thin brown shaft rising from P (host-local) along d, with a cream tip continuing it
local n = 0
local function quill(list, host, P, d, s, h, mirror)
	d = d.Unit
	local a = math.deg(math.atan2(d.Z, d.Y))
	local b = math.deg(math.asin(d.X))
	local c = P + d * (h / 2 - 0.08)
	n += 1
	local nm = "q" .. n
	table.insert(list, { "box", { s, h, s }, { c.X, c.Y, c.Z }, "quill", rel = host, rot = { a, 0, -b }, name = nm, mirror = mirror or nil,
		taper = { 0.65, 0.65, axis = "y" } })
	table.insert(list, { "box", { s * 0.65, 0.5, s * 0.65 }, { 0, h / 2 + 0.2, 0 }, "tip", rel = nm, mirror = mirror or nil,
		mat = "smooth", taper = { 0.2, 0.2, axis = "y" } })
end

-- back (top y = 1.1, half width 1.35, half length 1.8): front rows short and flat, rear rows long and raised
local rows = {
	{ -1.45, { -0.9, -0.3, 0.3, 0.9 }, 66, 1.0 },
	{ -0.85, { -1.1, -0.55, 0, 0.55, 1.1 }, 60, 1.25 },
	{ -0.25, { -0.85, -0.3, 0.3, 0.85 }, 52, 1.5 },
	{ 0.35, { -1.1, -0.55, 0, 0.55, 1.1 }, 44, 1.8 },
	{ 0.95, { -0.85, -0.3, 0.3, 0.85 }, 36, 2.0 },
	{ 1.5, { -0.9, -0.3, 0.3, 0.9 }, 32, 1.9 },
}
for _, r in rows do
	local a = math.rad(r[3])
	for _, x in r[2] do
		quill(body, "body", Vector3.new(x, 1.08, r[1]), Vector3.new(x * 0.3, math.cos(a), math.sin(a)), 0.16, r[4])
	end
end
-- upper flanks: quills lying back and out (mirrored)
for _, p in { { -1.0, 0.65, 1.1 }, { -0.3, 0.6, 1.3 }, { 0.4, 0.65, 1.5 }, { 1.1, 0.6, 1.6 }, { -0.6, 0.1, 1.0 }, { 0.3, 0.1, 1.2 } } do
	quill(body, "body", Vector3.new(1.33, p[2], p[1]), Vector3.new(1, 0.6, 1.1), 0.15, p[3], true)
end
-- rump: quills fanning back and up
for _, x in { -0.7, 0, 0.7 } do
	quill(body, "body", Vector3.new(x, 0.55, 1.78), Vector3.new(x * 0.35, 0.8, 1), 0.15, 1.6)
end
table.insert(body, { "box", { 1.7, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "face" })

-- short crest on the back of the head (skull top y = 0.575)
for _, x in { -0.35, 0, 0.35 } do
	quill(head, "skull", Vector3.new(x, 0.55, 0.25), Vector3.new(x * 0.4, 0.6, 1), 0.13, 0.8)
end
-- blunt face: big black nose, small eyes, tiny ears
table.insert(head, { "box", { 0.42, 0.3, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.05, color = "black", mat = "smooth" })
table.insert(head, { "box", { 0.24, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.28, 0.22, 0.2 }, on = "skull", face = "top", uv = { 0.78, 0.1 }, sink = 0.08, color = "base", mirror = true, bevel = 0.05 })

-- quills on the short thick tail (tail local +z faces up, -y runs toward the tip)
for _, x in { -0.2, 0.2 } do
	quill(tail, "tail", Vector3.new(x, 0.1, 0.3), Vector3.new(x, -0.5, 1), 0.14, 0.8)
end

local claws = {}
for _, u in { -0.5, 0, 0.5 } do
	table.insert(claws, { "box", { 0.12, 0.1, 0.22 }, on = "hoof", face = "front", uv = { u, 0.2 }, sink = 0.05, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Porcupine",
	scale = 0.85,
	bevel = 0.14,
	palette = { base = "241C18", face = "6A4E3A", quill = "5E4A3A", tip = "F2EADA", black = "0E0A08", white = "FFFFFF", claw = "8A7A6A", hoof = "0E0A08" },
	body = { len = 3.6, w = 2.7, h = 2.2, tuck = 0.88 },
	leg = { len = 0.6, thick = 0.65, depth = 0.7, hoofH = 0.24, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.35,
		shape = { taper = 0.65, flare = 1.38, shoulder = 0.4, lean = -4, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.9 },
		hind = { thick = 1.0, depth = 1.05, lean = 8, hock = 6 } },
	neck = { len = 0.8, w = 1.2, d = 1.1, angle = 70, at = -0.05, inset = 0.03, taper = 0.9 },
	head = { w = 1.35, h = 1.15, len = 1.05, pitch = 5, up = 0.2, fwd = 0.3, color = "face",
		muzzle = { w = 0.85, h = 0.65, len = 0.5, v = -0.3, sink = 0.2, taper = { 0.8, { 1, 0.8 } } } },
	tail = { len = 1.0, thick = 0.7, angle = 115, at = 0.25, segments = 2, curve = 0, taper = 0.7 },
	add = { Body = body, Head = head, Tail = tail, ShinF = claws, ShinB = claws },
}
