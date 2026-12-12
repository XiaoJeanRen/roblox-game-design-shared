-- Cheetah (v1, 2026-11-27, Opus batch): Quadruped template. Tall, thin and long-legged (legs with knees), deep
-- narrow chest, small round head with small ears, golden coat covered in small solid black dots (by loop, not
-- rosettes), pale belly, black tear lines from the eyes down to the mouth, long thin tail ringed black at the end.
local body, head, legs, tail = {}, {}, {}, {}

-- solid dots on the body sides (mirrored), staggered rows
local rows = { { v = 0.55, us = { -0.8, -0.45, -0.1, 0.25, 0.6 } }, { v = 0.05, us = { -0.65, -0.3, 0.05, 0.4, 0.78 } },
	{ v = -0.45, us = { -0.8, -0.45, -0.1, 0.25, 0.6 } } }
for _, r in rows do
	for _, u in r.us do
		table.insert(body, { "box", { 0.22, 0.22, 0.12 }, on = "body", face = "right", uv = { u, r.v }, sink = 0.06, color = "dark", mirror = true })
	end
end
for _, uv in { { -0.5, -0.7 }, { 0.5, -0.45 }, { -0.5, -0.15 }, { 0.5, 0.15 }, { -0.5, 0.45 }, { 0.5, 0.75 }, { 0, 0.0 } } do
	table.insert(body, { "box", { 0.22, 0.22, 0.12 }, on = "body", face = "top", uv = uv, sink = 0.06, color = "dark" })
end
-- pale belly and chest
table.insert(body, { "box", { 0.8, 3.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" })
table.insert(body, { "box", { 0.8, 0.7, 0.14 }, on = "chest", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "pale" })

-- dots on the legs
table.insert(legs, { "box", { 0.16, 0.16, 0.1 }, on = "leg", face = "front", uv = { -0.3, 0.4 }, sink = 0.04, color = "dark" })
table.insert(legs, { "box", { 0.16, 0.16, 0.1 }, on = "leg", face = "front", uv = { 0.3, -0.1 }, sink = 0.04, color = "dark" })
table.insert(legs, { "box", { 0.16, 0.16, 0.1 }, on = "leg", face = "right", uv = { 0, 0.15 }, sink = 0.04, color = "dark" })

-- tail: dots near the base, black rings toward the end, black tip (tail local y runs toward the body)
for _, uv in { { 0, 0.5 }, { 0, 0.1 } } do
	table.insert(tail, { "box", { 0.14, 0.14, 0.1 }, on = "tail", face = "right", uv = uv, sink = 0.04, color = "dark" })
end
for _, y in { -1.25, -0.85, -0.45 } do
	table.insert(tail, { "box", { 0.42, 0.18, 0.42 }, { 0, y, 0 }, "dark", rel = "tail" })
end
table.insert(tail, { "box", { 0.38, 0.36, 0.38 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.12, color = "dark" })

-- face
table.insert(head, { "box", { 0.34, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.36 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.12, 0.2, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true })
-- tear lines: down the skull front beside the muzzle, then down the muzzle front to the mouth
table.insert(head, { "box", { 0.09, 0.5, 0.1 }, on = "skull", face = "front", uv = { 0.66, -0.12 }, sink = 0.04, color = "dark", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.09, 0.36, 0.1 }, on = "muzzle", face = "front", uv = { 0.82, -0.2 }, sink = 0.04, color = "dark", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.3, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.55 }, sink = 0.05, color = "nose", mat = "smooth" })
table.insert(head, { "box", { 0.07, 0.22, 0.07 }, on = "muzzle", face = "front", uv = { 0, -0.4 }, sink = 0.02, color = "dark", mat = "smooth" })
-- dots on the forehead
for _, uv in { { -0.35, 0.15 }, { 0.35, 0.15 }, { 0, -0.3 } } do
	table.insert(head, { "box", { 0.14, 0.14, 0.1 }, on = "skull", face = "top", uv = uv, sink = 0.04, color = "dark" })
end
-- small round ears with dark backs
table.insert(head, { "box", { 0.34, 0.14, 0.3 }, on = "skull", face = "top", uv = { 0.62, -0.35 }, sink = 0.05, color = "base", name = "ear", mirror = true })
table.insert(head, { "box", { 0.24, 0.2, 0.08 }, on = "ear", face = "back", uv = { 0, 0 }, sink = 0.02, color = "dark", mirror = true })

return {
	archetype = "Quadruped",
	name = "Cheetah",
	scale = 0.85,
	palette = { base = "DDA448", pale = "F4E8CC", dark = "18110C", black = "100B08", white = "FFFFFF", eye = "C9A23A", nose = "2A1E18", hoof = "C9923C" },
	body = { len = 4.0, w = 1.3, h = 1.3, chest = true },
	leg = { len = 2.3, thick = 0.5, depth = 0.56, hoofH = 0.28, knee = true, kneeAt = 0.5, shin = 0.78, hind = { thick = 1.05, depth = 1.25, lean = 12 } },
	neck = { len = 1.6, w = 0.9, d = 0.95, angle = 45, at = 0.25 },
	head = { w = 1.2, h = 1.0, len = 1.0, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 0.7, h = 0.5, len = 0.42, v = -0.45, sink = 0.3, color = "pale" } },
	tail = { len = 3.0, thick = 0.32, angle = 55, at = 0.3 },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.6, 0.8, 0.14 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "pale" },
			{ "box", { 0.2, 0.2, 0.12 }, on = "neck", face = "right", uv = { 0.2, 0.3 }, sink = 0.05, color = "dark", mirror = true },
			{ "box", { 0.2, 0.2, 0.12 }, on = "neck", face = "right", uv = { -0.3, -0.2 }, sink = 0.05, color = "dark", mirror = true },
		},
		Head = head,
		LegF = legs,
		LegB = legs,
		Tail = tail,
	},
}
