-- Dimetrodon (shaped, 2026-11-28 rollout): Permian synapsid. Reads as itself by: a huge tall rounded rust sail on
-- the back (thin slices stepped to a dome) with dark spine ribs poking above its edge, a big deep head with a
-- tapering snout and rows of white teeth (two big canine fangs), and a long tail thinning in three dark-banded
-- pieces; low grey-brown body on sprawled legs.
-- Joints and ends: sprawled legs, elbow / knee out beside the body, lower leg down to a broad foot with three pale
-- pointed claws; short thick neck; snout tapers and slopes down to the nose; tail ends in a point.
-- Gait: sprawl walk (QuadrupedS).
local body, head, tail, claws = {}, {}, {}, {}

table.insert(body, { "box", { 1.4, 3.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })
-- sail: vertical slices stepped to a dome (v = forward on a top face), dark spine ribs on every other slice,
-- each rib tapered to a point above the sail edge
local H, step = 3.3, 0.14
local k = 0
for v = -0.84, 0.845, step do
	k += 1
	local h = math.max(0.4, H * math.max(0, 1 - (v / 0.97) ^ 2) ^ 0.35)
	table.insert(body, { "box", { 0.16, 0.33, h }, on = "body", face = "top", uv = { 0, v }, sink = 0.05, color = "sail" })
	if k % 2 == 1 then
		table.insert(body, { "box", { 0.22, 0.12, h + 0.32 }, on = "body", face = "top", uv = { 0, v }, sink = 0.08, color = "rib",
			taper = { 0.5, 0.6, axis = "y" } })
	end
end
-- dark bands across the back below the sail
for _, u in { -0.6, 0.6 } do
	table.insert(body, { "box", { 0.4, 0.7, 0.14 }, on = "body", face = "right", uv = { u, 0.45 }, sink = 0.07, color = "dark", mirror = true })
end

-- eyes high on the head sides with a brow ridge
table.insert(head, { "box", { 0.36, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.2, 0.4 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.14, 0.24, 0.1 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.55, 0.14, 0.18 }, on = "skull", face = "right", uv = { 0.2, 0.8 }, sink = 0.08, color = "dark", mirror = true })
-- mouth line and nostrils
table.insert(head, { "box", { 1.4, 0.08, 0.09 }, on = "skull", face = "right", uv = { 0.2, -0.45 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.12, 0.12, 0.14 }, on = "muzzle", face = "front", uv = { 0.4, 0.4 }, sink = 0.08, color = "black", mat = "smooth", mirror = true })
-- teeth hanging along the upper jaw, pointed (bottom face: v = forward); the big canine fangs near the front
for _, v in { -0.6, -0.15 } do
	table.insert(head, { "box", { 0.12, 0.12, 0.22 }, on = "skull", face = "bottom", uv = { 0.8, v }, sink = 0.04, color = "tooth", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "-y" } })
end
table.insert(head, { "box", { 0.16, 0.16, 0.38 }, on = "muzzle", face = "bottom", uv = { 0.55, 0.2 }, sink = 0.04, color = "tooth", mat = "smooth", mirror = true,
	taper = { 0.3, 0.3, axis = "-y" } })
table.insert(head, { "box", { 0.11, 0.11, 0.2 }, on = "muzzle", face = "bottom", uv = { 0.45, 0.75 }, sink = 0.04, color = "tooth", mat = "smooth", mirror = true,
	taper = { 0.3, 0.3, axis = "-y" } })

-- tail: a dark ring around the middle of every piece (taper 0.3 over 3 pieces: mid thickness 0.75, 0.5, 0.34)
for _, r in { { "tail", 0.81 }, { "tail2", 0.56 }, { "tail3", 0.4 } } do
	table.insert(tail, { "box", { r[2], 0.26, r[2] }, { 0, 0, 0 }, "dark", rel = r[1] })
end

for _, c in { { -0.6, 0.3 }, { 0, 0.36 }, { 0.6, 0.3 } } do
	table.insert(claws, { "box", { 0.14, 0.14, c[2] }, on = "hoof", face = "front", uv = { c[1], -0.35 }, sink = 0.1, color = "claw", mat = "smooth",
		taper = { 0.35, { 1, 0.35 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Dimetrodon",
	scale = 0.9,
	bevel = 0.14,
	palette = { base = "5C5038", dark = "352C1E", belly = "9A8A68", sail = "C4582A", rib = "3A2216", tooth = "F4EEDC", eye = "E0B040", claw = "E8DCC8", black = "120E0A", hoof = "463C2A" },
	body = { len = 4.4, w = 2.0, h = 1.3, tuck = 0.85 },
	leg = { len = 0.75, thick = 0.66, depth = 0.72, hoofH = 0.28, out = 0.3, inset = 0.4, knee = true, kneeAt = 0.72,
		shape = { taper = 0.78, flare = 1.25, shoulder = 0.45, splay = 36, shinTaper = 1.05, hoofSlope = 0.6 },
		hind = { thick = 1.12, depth = 1.15, lean = 0, hock = 0 } },
	neck = { len = 1.1, w = 1.3, d = 1.1, angle = 88, at = 0.1, taper = 0.88 },
	head = { w = 1.5, h = 1.3, len = 1.7, pitch = 4, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.25, h = 0.85, len = 0.75, v = -0.2, sink = 0.2, taper = { 0.8, { 1, 0.7 } } } },
	tail = { len = 4.0, thick = 0.9, angle = 97, at = 0.1, segments = 3, curve = 3, taper = 0.3 },
	add = { Body = body, Head = head, Tail = tail, ShinF = claws, ShinB = claws },
}
