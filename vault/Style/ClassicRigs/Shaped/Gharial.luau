-- Gharial (shaped, 2026-11-28 rollout): Animals/Gharial.luau with the shaping pass. Quadruped template, sprawling.
-- Reads as itself by: an extremely thin, very long snout lined with many small pointed teeth and ending in a round
-- brown knob; a slim olive body on thin sprawled legs; eyes raised on bumps; dark bands down a long thin tail.
-- Joints and ends: thigh out sideways to an elbow, short lower leg, flat foot with three small pale claws; snout
-- ends in the knob with nostrils on top; tail thins in four pieces to a point, one ridge row on top.
-- Gait: sprawl walk (QuadrupedS).
local add = { Body = {}, Head = {}, Tail = {}, ShinF = {}, ShinB = {} }

-- back: one centre ridge of 45-degree scutes plus two low side rows (v positive = forward)
for i = 0, 6 do
	table.insert(add.Body, { "box", { 0.2, 0.3, 0.3 }, on = "body", face = "top", uv = { 0, 0.8 - i * 0.27 }, sink = 0.15, rot = { 45, 0, 0 }, color = "dark" })
end
for i = 0, 4 do
	table.insert(add.Body, { "box", { 0.3, 0.3, 0.12 }, on = "body", face = "top", uv = { 0.55, 0.65 - i * 0.32 }, sink = 0.06, color = "dark", mirror = true })
end
table.insert(add.Body, { "box", { 3.9, 0.24, 0.14 }, on = "body", face = "right", uv = { 0, -0.8 }, sink = 0.07, color = "belly", mirror = true })

-- many small pointed teeth along the thin snout (u = forward on side faces)
for i = 0, 8 do
	table.insert(add.Head, { "box", { 0.07, (i % 2 == 0) and 0.18 or 0.13, 0.08 }, on = "muzzle", face = "right", uv = { -0.8 + i * 0.2, -0.85 }, sink = 0.06, color = "white", mat = "smooth",
		taper = { 0.3, 0.4, axis = "-y" }, mirror = true })
end
-- round knob on the snout tip with nostrils on top
table.insert(add.Head, { "box", { 0.62, 0.46, 0.42 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.08, color = "knob", name = "knob" })
table.insert(add.Head, { "box", { 0.44, 0.3, 0.1 }, on = "knob", face = "top", uv = { 0, 0 }, sink = 0.05, color = "knob" })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.14 }, on = "knob", face = "top", uv = { 0.4, 0.2 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
-- mouth line along the snout
table.insert(add.Head, { "box", { 2.6, 0.06, 0.1 }, on = "muzzle", face = "right", uv = { -0.05, -0.3 }, sink = 0.06, color = "black", mat = "smooth", mirror = true })
-- raised eyes on the skull top
table.insert(add.Head, { "box", { 0.42, 0.42, 0.45 }, on = "skull", face = "top", uv = { 0.45, -0.1 }, sink = 0.08, color = "base", name = "bump", mirror = true })
table.insert(add.Head, { "box", { 0.32, 0.26, 0.1 }, on = "bump", face = "front", uv = { 0, 0.15 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.22, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })

-- tail: a dark band around every piece and one row of pointed ridges on top (sizes follow the template taper:
-- 0.7 -> 0.25 over 4 pieces, piece middles about 0.60 / 0.42 / 0.30 / 0.21)
for i, r in { { "tail", 0.6 }, { "tail2", 0.42 }, { "tail3", 0.3 }, { "tail4", 0.21 } } do
	table.insert(add.Tail, { "box", { r[2] + 0.07, 0.22, r[2] + 0.07 }, { 0, -0.1, 0 }, "dark", rel = r[1] })
	if i <= 3 then
		local s = 0.26 - i * 0.04
		for _, v in { 0.5, -0.4 } do
			table.insert(add.Tail, { "box", { s * 0.7, s * 1.2, s * 1.2 }, on = r[1], face = "back", uv = { 0, v }, sink = 0.08, color = "dark", taper = { 0.3, 0.25, axis = "z" } })
		end
	end
end

for _, bone in { "ShinF", "ShinB" } do
	for _, u in { -0.6, 0, 0.6 } do
		table.insert(add[bone], { "box", { 0.12, 0.13, 0.26 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.08, color = "claw", mat = "smooth",
			taper = { 0.3, { 1, 0.3 }, axis = "-z" } })
	end
end

return {
	archetype = "Quadruped",
	name = "Gharial",
	scale = 0.82,
	bevel = 0.12,
	palette = { base = "46421E", dark = "201E0E", belly = "CBC28C", knob = "5E4630", black = "121212", white = "FFFFFF", eye = "C9B23A", claw = "E8DFC4", hoof = "3E4420" },
	body = { len = 4.2, w = 1.6, h = 1.0 },
	leg = { len = 0.6, thick = 0.55, depth = 0.6, hoofH = 0.25, out = 0.2, inset = 0.4, knee = true, kneeAt = 0.74,
		shape = { taper = 0.75, flare = 1.2, shoulder = 0.45, splay = 40, shinTaper = 1.1, hoofSlope = 0.6 },
		hind = { thick = 1.12, depth = 1.15, lean = 0, hock = 0 } },
	neck = { len = 0.9, w = 1.1, d = 0.8, angle = 88, at = 0, taper = 0.92 },
	head = { w = 1.25, h = 0.8, len = 1.0, pitch = 0, up = 0.05, fwd = 0.3,
		muzzle = { w = 0.44, h = 0.34, len = 3.0, v = -0.35, sink = 0.08, taper = { 0.8, { 1, 0.85 } } } },
	tail = { len = 3.9, thick = 0.7, angle = 95, at = 0.05, segments = 4, curve = 3, taper = 0.25 },
	add = add,
}
