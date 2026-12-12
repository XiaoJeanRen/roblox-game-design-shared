-- Platypus (shaped, 2026-11-28 rollout): reads as itself by: a wide flat smooth dark duck bill that slopes down to a
-- broad rounded tip, with a soft shield flap where it meets the small head; a low flat brown body with a pale
-- belly; webbed feet that fan out wide in front of each foot (yellow-tan), a pale spur on each hind ankle; and a
-- broad flat beaver-like tail held level.
-- Joints and ends: short legs set out to the sides (semi-sprawl), elbow / knee beside the body, webbed feet with
-- small claws; no visible neck; tiny eyes high on the head; tail wide and flat, narrowing a little to a blunt end.
-- Gait: sprawl walk (QuadrupedS).
local body, head, front, hind = {}, {}, {}, {}

table.insert(body, { "box", { 1.1, 2.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })

-- duck bill on the skull front: wide, flat, top sloping down toward a broad rounded tip
table.insert(head, { "box", { 1.4, 0.3, 1.15 }, on = "skull", face = "front", uv = { 0, -0.4 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.85, { 1, 0.55 }, axis = "-z" } })
-- soft shield flap where the bill meets the head, slightly wider than the bill
table.insert(head, { "box", { 1.5, 0.42, 0.14 }, on = "skull", face = "front", uv = { 0, -0.35 }, sink = 0.04, color = "bill", mat = "smooth" })
-- nostrils on the bill top, near the tip
table.insert(head, { "box", { 0.08, 0.08, 0.12 }, on = "bill", face = "top", uv = { 0.15, 0.45 }, sink = 0.08, color = "black", mat = "smooth", mirror = true })
-- tiny eyes on a pale patch, high on the head front corners
table.insert(head, { "box", { 0.26, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, sink = 0.04, color = "belly", name = "patch", mirror = true })
table.insert(head, { "box", { 0.15, 0.15, 0.1 }, on = "patch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })

-- webbed feet: a flat web fanning out wider toward the toes, with small dark claws on its front edge
local function web(list, w, l)
	table.insert(list, { "box", { w, 0.12, l }, on = "hoof", face = "front", uv = { 0, -0.55 }, sink = 0.1, color = "foot", name = "web",
		taper = { 1.35, 1, axis = "-z" } })
	for _, u in { -0.75, -0.25, 0.25, 0.75 } do
		table.insert(list, { "box", { 0.08, 0.08, 0.14 }, on = "web", face = "front", uv = { u, 0 }, sink = 0.04, color = "claw", mat = "smooth",
			taper = { 0.4, 0.4, axis = "-z" } })
	end
end
web(front, 0.55, 0.5)
web(hind, 0.5, 0.42)
-- spur on the inner side of each hind ankle (face "left" = inner on the right leg; the left leg is its mirror)
table.insert(hind, { "box", { 0.1, 0.1, 0.22 }, on = "shin", face = "left", uv = { -0.3, -0.5 }, sink = 0.05, color = "spur", mat = "smooth",
	taper = { 0.3, 0.3, axis = "-x" } })

-- broad flat beaver-like tail: a wide plate over the tail stub, narrowing a little to its blunt end
local tail = {
	{ "box", { 1.55, 1.6, 0.34 }, { 0, -0.15, 0 }, "base", rel = "tail", name = "paddle", taper = { 0.75, 0.7, axis = "-y" } },
}

return {
	archetype = "Quadruped",
	name = "Platypus",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "4E2E18", belly = "B48A5E", bill = "2A2628", black = "100C0C", foot = "D6AE5E", hoof = "D6AE5E", claw = "3A2A1E", spur = "E8DCC0" },
	body = { len = 3.4, w = 1.9, h = 1.0, tuck = 0.88 },
	leg = { len = 0.42, thick = 0.42, depth = 0.46, hoofH = 0.18, out = 0.25, inset = 0.4, knee = true, kneeAt = 0.7,
		shape = { taper = 0.8, flare = 1.2, shoulder = 0.45, splay = 30, shinTaper = 1.05, hoofSlope = 0.7 },
		hind = { thick = 1.05, depth = 1.1, lean = 0, hock = 0 } },
	neck = { len = 0.6, w = 1.25, d = 0.75, angle = 95, at = 0.05, taper = 0.92 },
	head = { w = 1.2, h = 0.82, len = 0.85, pitch = 0, up = 0.12, fwd = 0.3 },
	tail = { len = 1.6, thick = 0.3, angle = 95, at = 0.15 },
	add = { Body = body, Head = head, Tail = tail, ShinF = front, ShinB = hind },
}
