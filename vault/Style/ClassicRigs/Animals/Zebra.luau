-- Zebra (v1, 2026-11-26): Quadruped template. The horse's numbers with a shorter neck, an upright mane and stripes.
local add = { Body = {}, Neck = {}, Head = {}, LegF = {}, LegB = {}, ShinF = {}, ShinB = {} }
-- body stripes: side pairs + a top band each
for i, u in { -0.72, -0.36, 0, 0.36, 0.72 } do
	table.insert(add.Body, { "box", { 0.34, 2.0, 0.14 }, on = "body", face = "right", uv = { u, 0.1 }, sink = 0.07, color = "black", mirror = true })
	table.insert(add.Body, { "box", { 2.0, 0.34, 0.14 }, on = "body", face = "top", uv = { 0, u }, sink = 0.07, color = "black" })
end
-- neck stripes + upright mane blocks
for i, v in { -0.5, 0, 0.5 } do
	table.insert(add.Neck, { "box", { 1.4, 0.3, 0.14 }, on = "neck", face = "right", uv = { 0, v }, sink = 0.07, color = "black", mirror = true })
	table.insert(add.Neck, { "box", { i % 2 == 1 and 0.4 or 0.32, 0.8, i % 2 == 1 and 0.5 or 0.42 }, on = "neck", face = "back", uv = { 0, v + 0.2 }, sink = 0.1, color = i % 2 == 1 and "black" or "base" })
end
-- leg bands
for _, bone in { "LegF", "LegB" } do
	table.insert(add[bone], { "box", { 1.0, 0.3, 0.14 }, on = "leg", face = "right", uv = { 0, -0.3 }, sink = 0.07, color = "black" })
	table.insert(add[bone], { "box", { 1.0, 0.3, 0.14 }, on = "leg", face = "right", uv = { 0, 0.25 }, sink = 0.07, color = "black" })
end
for _, bone in { "ShinF", "ShinB" } do
	table.insert(add[bone], { "box", { 0.7, 0.26, 0.14 }, on = "shin", face = "right", uv = { 0, 0.3 }, sink = 0.07, color = "black" })
	table.insert(add[bone], { "box", { 0.7, 0.26, 0.14 }, on = "shin", face = "right", uv = { 0, -0.4 }, sink = 0.07, color = "black" })
end
-- head
table.insert(add.Head, { "box", { 0.5, 0.45, 0.1 }, on = "skull", face = "right", uv = { 0.15, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.16, 0.08 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.3, 0.3, 0.14 }, on = "skull", face = "top", uv = { 0, 0.3 }, sink = 0.07, color = "black" })
table.insert(add.Head, { "box", { 1.3, 0.3, 0.14 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.07, color = "black" })
table.insert(add.Head, { "box", { 0.34, 0.5, 0.9 }, on = "skull", face = "top", uv = { 0.62, -0.75 }, sink = 0.15, color = "base", mirror = true })

return {
	archetype = "Quadruped",
	name = "Zebra",
	scale = 0.7,
	palette = { base = "E8F1FB", black = "15171C", hoof = "15171C", white = "FFFFFF" },
	body = { len = 4.0, w = 2.2, h = 2.4, chest = true, rump = true },
	leg = { len = 3.0, thick = 1.0, knee = true, hoofH = 0.5, hind = { thick = 1.05, depth = 1.3, lean = 12 } },
	neck = { len = 2.8, w = 1.5, d = 2.0, angle = 28 },
	head = { w = 1.5, h = 1.7, len = 2.6, pitch = 25, muzzle = { w = 1.4, h = 1.5, len = 1.0, color = "black" } },
	tail = { len = 2.2, thick = 0.5, angle = 22, color = "base", tuft = { thick = 0.7, len = 0.9, color = "black" } },
	add = add,
}
