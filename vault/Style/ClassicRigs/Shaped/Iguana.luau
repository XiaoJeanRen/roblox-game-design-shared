-- Iguana (shaped, 2026-11-28 rollout): Animals/Iguana.luau with the shaping pass. Quadruped template, sprawling.
-- Reads as itself by: a crest of tall thin pointed spines from the neck down the back onto the tail; a big round
-- pale cheek scale; a flat dewlap hanging under the jaw; a very long tail with dark bands, thinning to a whip.
-- Joints and ends: thigh out sideways to an elbow, lower leg down, flat foot with three long pale claws; snout
-- short and blunt, sloping down to the nose; head held a little up; tail in four pieces to a thin point.
-- Gait: sprawl walk (QuadrupedS).
local add = { Body = {}, Neck = {}, Head = {}, Tail = {}, ShinF = {}, ShinB = {} }

table.insert(add.Body, { "box", { 1.2, 3.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })
-- crest spines down the back: thin, tall, pointed, getting shorter toward the rear (v = forward on a top face)
local i = 0
for v = 0.85, -0.86, -0.28 do
	i += 1
	table.insert(add.Body, { "box", { 0.12, 0.24, 0.9 - i * 0.06 }, on = "body", face = "top", uv = { 0, v }, sink = 0.05, color = "crest", mat = "smooth",
		taper = { 0.5, 0.2, axis = "y" } })
end
-- pale side bands
for _, u in { -0.4, 0.15, 0.6 } do
	table.insert(add.Body, { "box", { 0.24, 0.8, 0.12 }, on = "body", face = "right", uv = { u, 0.2 }, sink = 0.06, color = "dark", mirror = true })
end
-- neck crest: the neck's "back" face points up
for _, v in { -0.4, 0.3 } do
	table.insert(add.Neck, { "box", { 0.12, 0.24, 0.95 }, on = "neck", face = "back", uv = { 0, v }, sink = 0.08, color = "crest", mat = "smooth", taper = { 0.5, 0.2, axis = "z" } })
end

-- eyes on the head sides, nostrils, mouth line
table.insert(add.Head, { "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "right", uv = { 0.25, 0.35 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.14, 0.22, 0.1 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.2 }, on = "muzzle", face = "top", uv = { 0.45, 0.5 }, sink = 0.16, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.9, 0.07, 0.09 }, on = "skull", face = "right", uv = { 0.4, -0.5 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
-- big round pale cheek scale low on the head side, small ring of scales round it
table.insert(add.Head, { "box", { 0.5, 0.5, 0.14 }, on = "skull", face = "right", uv = { -0.45, -0.35 }, sink = 0.05, color = "cheek", mat = "smooth", name = "cheek", mirror = true })
-- flat dewlap hanging under the jaw (bottom face: third number hangs down, v = forward), a pointed lower edge
table.insert(add.Head, { "box", { 0.14, 1.2, 0.9 }, on = "skull", face = "bottom", uv = { 0, 0.1 }, sink = 0.05, color = "dewlap",
	taper = { 1, 0.45, axis = "-y" } })

-- tail: dark band round every piece (middles about 0.64 / 0.43 / 0.29 / 0.19), crest spines on the first piece
for _, r in { { "tail", 0.64 }, { "tail2", 0.43 }, { "tail3", 0.29 }, { "tail4", 0.19 } } do
	table.insert(add.Tail, { "box", { r[2] + 0.07, 0.26, r[2] + 0.07 }, { 0, -0.15, 0 }, "dark", rel = r[1] })
end
for _, v in { 0.7, 0.2 } do
	table.insert(add.Tail, { "box", { 0.12, 0.22, 0.6 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.1, color = "crest", mat = "smooth", taper = { 0.5, 0.2, axis = "z" } })
end

for _, bone in { "ShinF", "ShinB" } do
	for _, c in { { -0.65, 0.26 }, { 0, 0.34 }, { 0.65, 0.26 } } do
		table.insert(add[bone], { "box", { 0.12, 0.13, c[2] }, on = "hoof", face = "front", uv = { c[1], -0.3 }, sink = 0.08, color = "claw", mat = "smooth",
			taper = { 0.35, { 1, 0.35 }, axis = "-z" } })
	end
end

return {
	archetype = "Quadruped",
	name = "Iguana",
	scale = 0.95,
	bevel = 0.12,
	palette = { base = "4A5A3C", dark = "262E1C", belly = "8E9A72", crest = "A8B07E", cheek = "D8DCC0", dewlap = "C2BE72", eye = "D88A2A", claw = "E8E0C8", black = "10120C", hoof = "3E5230" },
	body = { len = 3.6, w = 1.7, h = 1.3 },
	leg = { len = 0.8, thick = 0.55, depth = 0.6, hoofH = 0.26, out = 0.25, inset = 0.35, knee = true, kneeAt = 0.72,
		shape = { taper = 0.75, flare = 1.2, shoulder = 0.45, splay = 36, shinTaper = 1.05, hoofSlope = 0.6 },
		hind = { thick = 1.12, depth = 1.15, lean = 0, hock = 0 } },
	neck = { len = 1.1, w = 1.1, d = 1.0, angle = 80, at = 0.1, taper = 0.9 },
	head = { w = 1.3, h = 1.0, len = 1.4, pitch = 4, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.0, h = 0.62, len = 0.55, v = -0.2, sink = 0.2, taper = { 0.8, { 1, 0.65 } } } },
	tail = { len = 5.0, thick = 0.75, angle = 96, at = 0.1, segments = 4, curve = 3, taper = 0.2 },
	add = add,
}
