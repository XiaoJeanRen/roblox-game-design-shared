-- AyeAye (v1, 2026-11-27): Biped template. Aye-aye sitting up: scruffy near-black body with grizzled grey tufts,
-- huge bare round ears (dark plates with a pink inner panel and a diamond cap that rounds the top), big orange-yellow
-- eyes, a short grey-brown muzzle with a pink nose and two white incisors, long thin grey fingers with one
-- extra-long middle finger on each hand, and a big bushy two-segment tail curving up behind.
local add = { Head = {}, Body = {}, Leg = {}, Arm = {}, Tail = {}, Tail2 = {} }

-- huge round ears, tilted outward (written per side: rel parts and mirror do not mix)
for _, s in { 1, -1 } do
	local nm = s > 0 and "earR" or "earL"
	table.insert(add.Head, { "box", { 1.4, 0.16, 1.15 }, on = "skull", face = "top", uv = { s * 0.7, -0.1 }, sink = 0.15, rot = { 0, 0, -s * 38 }, color = "ear", name = nm })
	table.insert(add.Head, { "box", { 0.95, 1.55, 0.1 }, { 0, 0, 0 }, "ear", rel = nm })
	table.insert(add.Head, { "box", { 0.72, 0.85, 0.08 }, on = nm, face = "front", uv = { 0, 0.05 }, sink = 0.03, color = "pink" })
end

-- big orange-yellow eyes with black pupils and a glint
table.insert(add.Head, { "box", { 0.52, 0.52, 0.12 }, on = "skull", face = "front", uv = { 0.5, 0.25 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.22, 0.28, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "pupil", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "pupil", face = "front", uv = { 0.4, 0.5 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
-- pink nose and white incisors
table.insert(add.Head, { "box", { 0.3, 0.18, 0.09 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, sink = 0.04, color = "pink", mat = "smooth" })
for _, u in { -0.25, 0.25 } do
	table.insert(add.Head, { "box", { 0.12, 0.14, 0.24 }, on = "muzzle", face = "bottom", uv = { u, 0.6 }, sink = 0.05, color = "white", mat = "smooth" })
end

-- scruffy grizzled tufts on the back and the tail (staggered triangles with gaps)
for i, v in { -0.6, -0.15, 0.3, 0.7 } do
	table.insert(add.Body, { "box", { 0.18, 0.4, 0.4 }, on = "body", face = "back", uv = { (i % 2 == 0) and 0.4 or -0.4, v }, sink = 0.2, rot = { 45, 0, 0 }, color = "grizzle" })
end
for i, v in { -0.6, 0, 0.6 } do
	table.insert(add.Tail, { "box", { 0.18, 0.42, 0.42 }, on = "tail", face = "back", uv = { (i % 2 == 0) and 0.45 or -0.45, v }, sink = 0.21, rot = { 45, 0, 0 }, color = "grizzle" })
	table.insert(add.Tail, { "box", { 0.42, 0.42, 0.18 }, on = "tail", face = "right", uv = { 0, v + 0.2 }, sink = 0.21, rot = { 0, 0, 45 }, color = "base", mirror = true })
end
for i, v in { -0.4, 0.3 } do
	table.insert(add.Tail2, { "box", { 0.4, 0.4, 0.18 }, on = "tail2", face = "right", uv = { 0, v }, sink = 0.2, rot = { 0, 0, 45 }, color = "grizzle", mirror = true })
end

-- long thin fingers hanging from each hand, the middle one extra long
table.insert(add.Arm, { "box", { 0.09, 0.09, 0.45 }, on = "hand", face = "bottom", uv = { -0.72, 0.3 }, sink = 0.04, color = "finger", mat = "smooth" })
table.insert(add.Arm, { "box", { 0.09, 0.09, 0.45 }, on = "hand", face = "bottom", uv = { 0.72, 0.3 }, sink = 0.04, color = "finger", mat = "smooth" })
table.insert(add.Arm, { "box", { 0.08, 0.08, 1.0 }, on = "hand", face = "bottom", uv = { 0, 0.3 }, sink = 0.06, color = "finger", mat = "smooth" })

-- thin toes
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Leg, { "box", { 0.12, 0.12, 0.35 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "finger", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "AyeAye",
	scale = 0.75,
	palette = { base = "24201C", grizzle = "6A625A", face = "6E6258", ear = "3E3430", pink = "C98A86", eye = "F2A81E",
		black = "0A0A0A", white = "F6F4EE", finger = "5C5048" },
	body = { w = 1.5, h = 1.9, d = 1.3, lean = 18, hipAt = 0.12 },
	leg = { len = 1.4, thick = 0.55, depth = 0.62, footLen = 1.1, footH = 0.28 },
	neck = { len = 0.55, w = 0.85, d = 0.85, angle = 8 },
	head = { w = 1.6, h = 1.35, len = 1.3, fwd = 0.25, up = 0.2,
		muzzle = { w = 0.7, h = 0.55, len = 0.55, v = -0.45, sink = 0.3, color = "face" } },
	arm = { len = 1.6, thick = 0.36, depth = 0.4, at = 0.85, angle = 15, hand = { size = 0.5 } },
	tail = { len = 2.6, w = 0.9, t = 0.9, angle = 140, rise = 0.5,
		seg2 = { len = 2.0, w = 0.8, t = 0.8, angle = 195 } },
	add = add,
}
