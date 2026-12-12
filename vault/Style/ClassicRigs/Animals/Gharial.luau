-- Gharial (v1, 2026-11-27, Opus batch): Quadruped template. Slim low olive crocodilian with an extremely thin long
-- snout lined with small teeth and ending in a round brown knob, eyes raised on bumps on top of the head, a
-- pale belly, dark bands across the tail and a single scute ridge along the back and tail.
local body, tail, head, claws = {}, {}, {}, {}

-- back scutes: one centre row plus two low side rows (v positive = forward)
for i = 0, 6 do
	local v = 0.8 - i * 0.27
	table.insert(body, { "box", { 0.2, 0.3, 0.3 }, on = "body", face = "top", uv = { 0, v }, sink = 0.15, rot = { 45, 0, 0 }, color = "dark" })
end
for i = 0, 4 do
	local v = 0.65 - i * 0.32
	table.insert(body, { "box", { 0.3, 0.3, 0.12 }, on = "body", face = "top", uv = { 0.55, v }, sink = 0.06, color = "dark", mirror = true })
end
table.insert(body, { "box", { 1.0, 3.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })

-- tail: dark wrap bands, scute ridge on the back face (points up)
for _, y in { 1.0, 0.3, -0.4, -1.1 } do
	table.insert(tail, { "box", { 0.78, 0.26, 0.78 }, { 0, y, 0 }, "dark", rel = "tail" })
end
for i = 0, 6 do
	local v = 0.85 - i * 0.28
	table.insert(tail, { "box", { 0.18, 0.26, 0.26 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.13, rot = { 45, 0, 0 }, color = "dark" })
end

-- many small teeth along the thin snout (u = forward on side faces)
for i = 0, 8 do
	local u = -0.8 + i * 0.2
	table.insert(head, { "box", { 0.07, 0.16, 0.08 }, on = "muzzle", face = "right", uv = { u, -0.85 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
end
-- round knob on the snout tip with nostrils on top
table.insert(head, { "box", { 0.62, 0.46, 0.42 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.08, color = "knob", name = "knob" })
table.insert(head, { "box", { 0.44, 0.1, 0.3 }, on = "knob", face = "top", uv = { 0, 0 }, sink = 0.05, color = "knob" })
table.insert(head, { "box", { 0.1, 0.1, 0.08 }, on = "knob", face = "top", uv = { 0.4, 0.2 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
-- mouth line along the snout
table.insert(head, { "box", { 2.6, 0.06, 0.08 }, on = "muzzle", face = "right", uv = { -0.05, -0.3 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
-- raised eyes on the skull top
table.insert(head, { "box", { 0.42, 0.42, 0.45 }, on = "skull", face = "top", uv = { 0.45, -0.1 }, sink = 0.08, color = "base", name = "bump", mirror = true })
table.insert(head, { "box", { 0.32, 0.26, 0.1 }, on = "bump", face = "front", uv = { 0, 0.15 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.08, 0.22, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })

for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.12, 0.12, 0.16 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Gharial",
	scale = 0.82,
	palette = { base = "46421E", dark = "201E0E", belly = "CBC28C", knob = "5E4630", black = "121212", white = "FFFFFF", eye = "C9B23A", claw = "E8DFC4", hoof = "3E4420" },
	body = { len = 4.2, w = 1.6, h = 1.0 },
	leg = { len = 0.6, thick = 0.55, depth = 0.6, hoofH = 0.25, out = 0.25, inset = 0.3 },
	neck = { len = 0.9, w = 1.1, d = 0.8, angle = 90, at = 0 },
	head = { w = 1.25, h = 0.8, len = 1.0, pitch = 0, up = 0.05, fwd = 0.22, muzzle = { w = 0.42, h = 0.32, len = 3.0, v = -0.35, sink = 0.08 } },
	tail = { len = 3.6, thick = 0.7, angle = 95, at = 0.1 },
	add = { Body = body, Head = head, Tail = tail, LegF = claws, LegB = claws },
}
