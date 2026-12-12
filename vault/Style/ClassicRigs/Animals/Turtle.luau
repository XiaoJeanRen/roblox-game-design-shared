-- Turtle (v1, 2026-11-27, Opus batch): Quadruped template. Wide low shell built as three stepped olive layers
-- with tan plate squares on their sides and top, a pale under-shell, short green legs poking out at the corners,
-- a small head on a level neck and a stub tail.
local body = {}

-- stepped dome: three layers, each smaller, stacked on the shell top
table.insert(body, { "box", { 2.6, 3.1, 0.5 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "dome1" })
table.insert(body, { "box", { 1.9, 2.3, 0.45 }, on = "dome1", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "dome2" })
table.insert(body, { "box", { 1.1, 1.4, 0.35 }, on = "dome2", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "dome3" })
-- pale under-shell hanging below the shell rim
table.insert(body, { "box", { 2.5, 3.2, 0.36 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "pale" })

-- plate squares: sides of the shell and of the first dome layer (u = forward on side faces)
for _, u in { -0.62, 0, 0.62 } do
	table.insert(body, { "box", { 0.85, 0.62, 0.14 }, on = "body", face = "right", uv = { u, 0.05 }, sink = 0.07, color = "plate", mirror = true })
end
for _, u in { -0.5, 0.5 } do
	table.insert(body, { "box", { 1.0, 0.28, 0.12 }, on = "dome1", face = "right", uv = { u, 0 }, sink = 0.05, color = "plate", mirror = true })
end
for _, u in { -0.55, 0.55 } do
	table.insert(body, { "box", { 0.85, 0.62, 0.14 }, on = "body", face = "front", uv = { u, 0.05 }, sink = 0.07, color = "plate" })
	table.insert(body, { "box", { 0.85, 0.62, 0.14 }, on = "body", face = "back", uv = { u, 0.05 }, sink = 0.07, color = "plate" })
end
for _, u in { -0.5, 0.5 } do
	table.insert(body, { "box", { 0.9, 0.28, 0.12 }, on = "dome1", face = "front", uv = { u, 0 }, sink = 0.05, color = "plate" })
	table.insert(body, { "box", { 0.9, 0.28, 0.12 }, on = "dome1", face = "back", uv = { u, 0 }, sink = 0.05, color = "plate" })
end
-- top plate on the highest step
table.insert(body, { "box", { 0.7, 0.9, 0.14 }, on = "dome3", face = "top", uv = { 0, 0 }, sink = 0.07, color = "plate" })

return {
	archetype = "Quadruped",
	name = "Turtle",
	scale = 0.85,
	palette = { base = "4F5A22", shell = "4F5A22", plate = "9A7A3C", pale = "E6D79C", skin = "5E8C34", black = "121212", white = "FFFFFF", dark = "3C5A1E", hoof = "5E8A32" },
	body = { len = 3.6, w = 3.0, h = 1.1 },
	leg = { len = 0.75, thick = 0.8, depth = 0.85, hoofH = 0.3, out = 0.25, inset = 0.15, color = "skin" },
	neck = { len = 1.3, w = 0.8, d = 0.75, angle = 82, at = -0.1, color = "skin" },
	head = { w = 1.0, h = 0.85, len = 1.0, pitch = 0, up = 0.2, fwd = 0.3, color = "skin" },
	tail = { len = 0.7, thick = 0.38, angle = 105, at = -0.1, color = "skin" },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.32, 0.38, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.6, 0.07, 0.08 }, on = "skull", face = "front", uv = { 0, -0.45 }, sink = 0.03, color = "dark", mat = "smooth" },
		},
	},
}
