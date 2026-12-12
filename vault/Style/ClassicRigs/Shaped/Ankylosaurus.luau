-- Ankylosaurus (shaped, 2026-11-28 rollout): Animals/Ankylosaurus.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a wide flat dark armour shell overhanging a low tan body, stepped to a low dome studded with
-- pale pointed bumps; a row of flat pale spikes along each shell edge; a long stiff tail ending in a big two-lobed
-- bony club; a wide flat head with pyramid horns at the back corners and a dark beak.
-- Joints and ends: short column legs under the shell, front nearly straight, hind with a slight bend, blunt feet
-- with three pale nails; tail in three stiff pieces held level, club at the tip; no visible neck.
local body, tail, head, nails = {}, {}, {}, {}

-- armour: flat overhanging shell slab, then two tapered dome steps
table.insert(body, { "box", { 4.1, 5.3, 0.5 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.12, color = "shell", name = "shell", bevel = 0.12 })
table.insert(body, { "box", { 3.5, 4.7, 0.5 }, on = "shell", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "dome1", bevel = 0.12,
	taper = { 0.85, 0.88, axis = "y" } })
table.insert(body, { "box", { 2.5, 3.7, 0.38 }, on = "dome1", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "dome2", bevel = 0.1,
	taper = { 0.75, 0.82, axis = "y" } })
-- pointed bony bumps on the dome top (staggered rows)
for row, v in { -0.62, -0.2, 0.22, 0.62 } do
	local us = (row % 2 == 1) and { -0.5, 0, 0.5 } or { -0.27, 0.27 }
	for _, u in us do
		table.insert(body, { "box", { 0.42, 0.42, 0.32 }, on = "dome2", face = "top", uv = { u, v }, sink = 0.05, color = "bump", mat = "smooth",
			taper = { 0.4, 0.4, axis = "y" } })
	end
end
-- a row of small bumps on the shell rim, just outside the first dome step
for _, v in { -0.7, -0.25, 0.2, 0.65 } do
	table.insert(body, { "box", { 0.28, 0.32, 0.24 }, on = "shell", face = "top", uv = { 0.9, v }, sink = 0.05, color = "bump", mat = "smooth", mirror = true,
		taper = { 0.45, 0.45, axis = "y" } })
end
-- flat triangular spikes along the shell edge, pointing out (left and right written separately: x tapers do not mirror)
for _, s in { { 0.72, 0.6 }, { 0.3, 0.75 }, { -0.12, 0.75 }, { -0.52, 0.7 }, { -0.85, 0.5 } } do
	table.insert(body, { "box", { 0.62, 0.36, s[2] }, on = "shell", face = "right", uv = { s[1], 0 }, sink = 0.08, color = "bump", mat = "smooth",
		taper = { 0.45, 0.15, axis = "x" } })
	table.insert(body, { "box", { 0.62, 0.36, s[2] }, on = "shell", face = "left", uv = { s[1], 0 }, sink = 0.08, color = "bump", mat = "smooth",
		taper = { 0.45, 0.15, axis = "-x" } })
end
table.insert(body, { "box", { 2.4, 4.0, 0.16 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.08, color = "belly" })

-- tail club: rel to the last tail piece (local +y = base end, z = up, x = sideways); piece 3 is 1.6 long
table.insert(tail, { "box", { 0.95, 1.05, 0.72 }, { 0, -0.72, 0 }, "bump", rel = "tail3", mat = "smooth", bevel = 0.1, name = "club" })
table.insert(tail, { "box", { 0.7, 0.95, 0.82 }, { 0.5, -0.76, 0 }, "bump", rel = "tail3", mat = "smooth", bevel = 0.12, mirror = true })
-- small side spikes on the first two tail pieces
for _, p in { { "tail", 0.2, 0.6 }, { "tail2", 0.15, 0.48 } } do
	table.insert(tail, { "box", { 0.4, 0.4, 0.22 }, { p[3] / 2 + 0.12, p[2], 0 }, "bump", rel = p[1], mat = "smooth", mirror = true })
end

-- head: pyramid horns at the back corners (out and back), armour cap, eyes on the sides
for _, h in { { -0.7, 0.35, 0.55 }, { -0.55, -0.45, 0.42 } } do
	table.insert(head, { "box", { 0.42, 0.4, h[3] }, on = "skull", face = "right", uv = { h[1], h[2] }, sink = 0.08, color = "bump", mat = "smooth",
		taper = { 0.25, 0.25, axis = "x" } })
	table.insert(head, { "box", { 0.42, 0.4, h[3] }, on = "skull", face = "left", uv = { h[1], h[2] }, sink = 0.08, color = "bump", mat = "smooth",
		taper = { 0.25, 0.25, axis = "-x" } })
end
table.insert(head, { "box", { 1.9, 1.1, 0.16 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.06, color = "shell" })
for _, u in { -0.4, 0.4 } do
	table.insert(head, { "box", { 0.3, 0.3, 0.2 }, on = "skull", face = "top", uv = { u, -0.15 }, sink = 0.04, color = "bump", mat = "smooth", taper = { 0.5, 0.5, axis = "y" } })
end
table.insert(head, { "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "right", uv = { 0.45, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.12, 0.12, 0.08 }, on = "muzzle", face = "front", uv = { 0.45, 0.45 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })

for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.24, 0.2, 0.16 }, on = "hoof", face = "front", uv = { u, 0.1 }, sink = 0.09, color = "bump", mat = "smooth",
		taper = { 0.7, { 1, 0.5 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Ankylosaurus",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "9A8058", shell = "4E3A26", bump = "D8C9A0", belly = "C9B48A", beak = "2A2018", black = "120F0D", white = "FFFFFF", hoof = "6E5A3C" },
	body = { len = 5.0, w = 3.3, h = 1.3, tuck = 0.9 },
	-- graviportal pillar legs (owner 2026-11-28)
	-- short legs + wide feet sit near the walk limit: knee kept low on the leg (kneeAt 0.75), hind same size as front
	leg = { len = 1.15, thick = 1.45, depth = 1.4, hoofH = 0.38, out = 0.12, inset = 0.45, knee = true, kneeAt = 0.75,
		shape = { taper = 0.9, flare = 1.1, shoulder = 0.35, lean = 0, shinLean = 0, shinTaper = 0.95, hoofSlope = 0.65 },
		hind = { thick = 1.0, depth = 1.0, lean = 2, hock = 1 } },
	neck = { len = 0.8, w = 1.7, d = 1.0, angle = 88, at = -0.05, inset = 0.02, taper = 0.92 },
	head = { w = 2.1, h = 1.0, len = 1.5, pitch = 4, up = 0.05, fwd = 0.32,
		muzzle = { w = 1.45, h = 0.58, len = 0.5, v = -0.2, sink = 0.2, color = "beak", taper = { 0.85, { 1, 0.75 } } } },
	tail = { len = 4.2, thick = 0.85, angle = 93, at = 0.2, segments = 3, curve = -1, taper = 0.45 },
	add = { Body = body, Head = head, Tail = tail, ShinF = nails, ShinB = nails },
}
