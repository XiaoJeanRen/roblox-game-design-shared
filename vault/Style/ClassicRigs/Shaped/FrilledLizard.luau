-- FrilledLizard (shaped, 2026-11-28 rollout): Animals/FrilledLizard.luau with the shaping pass. Quadruped
-- template, sprawling but long-legged. Reads as itself by: a huge round frill spread open around the neck (orange
-- with a red rim, built as crossed and diagonal plates); a gaping pink mouth with a dropped lower jaw; a slim brown
-- body on long thin legs held higher than the other lizards; a very long thin tail.
-- Joints and ends: long thigh out and down (less splay), elbow beside the body, long lower leg, narrow foot with
-- two long thin claws; head tilted up a little, snout tapering; tail in four pieces to a thin point.
-- Gait: sprawl walk (QuadrupedS).
local add = { Body = {}, Neck = {}, Head = {}, Tail = {}, ShinF = {}, ShinB = {} }

table.insert(add.Body, { "box", { 0.8, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" })
table.insert(add.Body, { "box", { 0.4, 1.8, 0.12 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.06, color = "dark" })
-- huge open frill: crossed and diagonal plates in front of a red rim (frill plates lie across the neck)
table.insert(add.Neck, { "box", { 3.0, 0.14, 2.0 }, { 0, 0.15, 0 }, "frill", rel = "neck" })
table.insert(add.Neck, { "box", { 2.1, 0.18, 2.8 }, { 0, 0.15, 0 }, "frill", rel = "neck" })
table.insert(add.Neck, { "box", { 2.3, 0.16, 2.3 }, { 0, 0.15, 0 }, "frill", rel = "neck", rot = { 0, 45, 0 } })
table.insert(add.Neck, { "box", { 3.3, 0.1, 2.3 }, { 0, 0.05, 0 }, "rim", rel = "neck" })
table.insert(add.Neck, { "box", { 2.4, 0.08, 3.1 }, { 0, 0.04, 0 }, "rim", rel = "neck" })
table.insert(add.Neck, { "box", { 2.6, 0.06, 2.6 }, { 0, 0.03, 0 }, "rim", rel = "neck", rot = { 0, 45, 0 } })

-- gaping mouth: pink inside on the muzzle front, a dropped lower jaw with a pink top
table.insert(add.Head, { "box", { 0.55, 0.28, 0.16 }, on = "muzzle", face = "front", uv = { 0, -0.2 }, sink = 0.08, color = "mouth", mat = "smooth" })
table.insert(add.Head, { "box", { 0.7, 0.62, 0.16 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.05, rot = { 30, 0, 0 }, color = "base", name = "jaw" })
table.insert(add.Head, { "box", { 0.5, 0.4, 0.1 }, on = "jaw", face = "top", uv = { 0, 0.1 }, sink = 0.04, color = "mouth", mat = "smooth" })
-- eyes on pale patches
table.insert(add.Head, { "box", { 0.32, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, sink = 0.06, color = "pale", name = "eyep", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.18, 0.1 }, on = "eyep", face = "right", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.3 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })

-- long thin tail: dark bands on the pieces (middles about 0.38 / 0.27 / 0.19 / 0.13)
for _, r in { { "tail", 0.38 }, { "tail2", 0.27 }, { "tail3", 0.19 } } do
	table.insert(add.Tail, { "box", { r[2] + 0.07, 0.22, r[2] + 0.07 }, { 0, -0.1, 0 }, "dark", rel = r[1] })
end

-- two long thin claws on every foot
for _, bone in { "ShinF", "ShinB" } do
	for _, u in { -0.5, 0.5 } do
		table.insert(add[bone], { "box", { 0.1, 0.11, 0.26 }, on = "hoof", face = "front", uv = { u, -0.25 }, sink = 0.07, color = "claw", mat = "smooth",
			taper = { 0.35, { 1, 0.35 }, axis = "-z" } })
	end
end

return {
	archetype = "Quadruped",
	name = "FrilledLizard",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "5E4430", dark = "3A2A1E", pale = "C8B08A", frill = "C86A1E", rim = "8A2418", mouth = "E89AA0", claw = "D8C8B0", black = "0C0A0A", white = "F6F0E4", hoof = "3A2A1E" },
	body = { len = 2.8, w = 1.2, h = 1.0 },
	leg = { len = 1.0, thick = 0.36, depth = 0.4, hoofH = 0.2, out = 0.2, inset = 0.25, knee = true, kneeAt = 0.62,
		shape = { taper = 0.75, flare = 1.2, shoulder = 0.45, splay = 28, shinTaper = 1.0, hoofSlope = 0.7 },
		hind = { thick = 1.15, depth = 1.2, lean = 0, hock = 0 } },
	neck = { len = 0.9, w = 0.8, d = 0.75, angle = 78, at = 0.05, taper = 0.9 },
	head = { w = 0.95, h = 0.75, len = 1.1, pitch = -10, up = 0.15, fwd = 0.25,
		muzzle = { w = 0.75, h = 0.5, len = 0.5, v = 0.0, sink = 0.2, taper = { 0.8, { 1, 0.8 } } } },
	tail = { len = 4.0, thick = 0.46, angle = 97, at = 0.05, segments = 4, curve = 2, taper = 0.25 },
	add = add,
}
