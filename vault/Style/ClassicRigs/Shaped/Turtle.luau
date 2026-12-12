-- Turtle (shaped pilot, 2026-11-27): Animals/Turtle.luau with the shaping pass. Quadruped template, sprawling.
-- Species notes: short stumpy legs that leave the shell sideways, elbow / knee out beside the shell, lower leg
-- down to a wide clawed foot (sprawl gait); short neck reaching forward from under the shell, thinner at the head;
-- a small beak-like snout narrowing to the front, eyes on the sides; short pointed tail; stepped domed shell with
-- plate squares and a pale under-shell.
local body = {}

-- stepped dome: three layers, each smaller, stacked on the shell top
table.insert(body, { "box", { 2.6, 3.1, 0.5 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "dome1", bevel = 0.1 })
table.insert(body, { "box", { 1.9, 2.3, 0.45 }, on = "dome1", face = "top", uv = { 0, 0 }, sink = 0.05, color = "shell", name = "dome2", bevel = 0.1 })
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

-- clawed feet: three short pointed claws on every foot
local claws = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(claws, { "box", { 0.16, 0.16, 0.3 }, on = "hoof", face = "front", uv = { u, -0.35 }, sink = 0.1, color = "pale", mat = "smooth",
		taper = { 0.35, { 1, 0.35 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Turtle",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "4F5A22", shell = "4F5A22", plate = "9A7A3C", pale = "E6D79C", skin = "5E8C34", black = "121212", white = "FFFFFF", dark = "3C5A1E", hoof = "5E8A32" },
	body = { len = 3.6, w = 3.0, h = 1.1 },
	leg = { len = 0.75, thick = 0.8, depth = 0.85, hoofH = 0.3, out = 0.25, inset = 0.25, color = "skin", knee = true, kneeAt = 0.72,
		shape = { taper = 0.8, flare = 1.2, shoulder = 0.4, splay = 36, shinTaper = 1.15, hoofSlope = 0.65 },
		hind = { thick = 1.08, depth = 1.1, lean = 0, hock = 0 } },
	neck = { len = 1.3, w = 0.8, d = 0.75, angle = 80, at = -0.1, color = "skin", taper = 0.85 },
	head = { w = 1.0, h = 0.85, len = 1.0, pitch = 0, up = 0.2, fwd = 0.3, color = "skin",
		muzzle = { w = 0.75, h = 0.5, len = 0.4, v = -0.3, sink = 0.4, taper = { 0.72, { 1, 0.6 } } } },
	tail = { len = 0.9, thick = 0.38, angle = 100, at = -0.1, segments = 2, curve = 6, taper = 0.4, color = "skin" },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.32, 0.36, 0.08 }, on = "skull", face = "right", uv = { 0.45, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.48, 0.06, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.03, color = "dark", mat = "smooth" },
		},
		ShinF = claws,
		ShinB = claws,
	},
}
