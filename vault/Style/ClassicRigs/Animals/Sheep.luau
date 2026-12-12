-- Sheep (v1, 2026-11-27, Opus batch): Quadruped template. Wide cream wool body with wool blocks standing proud
-- (top, sides, back), short wool neck, small dark face with a wool tuft on top, dark sideways ears, white eyes,
-- pink nose, short thin dark legs, little wool tail. Biggest of the Dog / Cat / Sheep trio.
local wool = {}
local function w(size, face, uv, sink, mirror)
	table.insert(wool, { "box", size, on = "body", face = face, uv = uv, sink = sink, color = "puff", mirror = mirror })
end
-- top (v = forward)
w({ 1.3, 1.2, 0.5 }, "top", { -0.45, 0.45 }, 0.2)
w({ 1.2, 1.3, 0.42 }, "top", { 0.4, 0.3 }, 0.2)
w({ 1.4, 1.1, 0.55 }, "top", { -0.3, -0.35 }, 0.2)
w({ 1.1, 1.2, 0.46 }, "top", { 0.45, -0.5 }, 0.2)
-- sides (u = forward), mirrored
w({ 1.3, 1.1, 0.44 }, "right", { 0.45, 0.35 }, 0.2, true)
w({ 1.2, 1.2, 0.5 }, "right", { -0.35, 0.2 }, 0.2, true)
w({ 1.1, 0.9, 0.38 }, "right", { 0.05, -0.45 }, 0.2, true)
-- back
w({ 1.4, 1.2, 0.46 }, "back", { 0, 0.25 }, 0.2)

return {
	archetype = "Quadruped",
	name = "Sheep",
	scale = 1.05,
	palette = { wool = "D8CFBC", puff = "EFEADF", dark = "2D282B", black = "141214", white = "F5F5F5", pink = "EE97B4", hoof = "141214" },
	body = { len = 4.0, w = 2.8, h = 2.5, color = "wool" },
	leg = { len = 1.3, thick = 0.6, depth = 0.65, hoofH = 0.3, color = "dark", inset = 0.4 },
	neck = { len = 1.0, w = 2.0, d = 1.9, angle = 60, at = 0.25, color = "wool" },
	head = { w = 1.6, h = 1.7, len = 1.6, pitch = 12, up = 0.15, fwd = 0.35, color = "dark", muzzle = { w = 1.2, h = 0.8, len = 0.5, v = -0.4, sink = 0.3, color = "dark" } },
	tail = { len = 0.8, thick = 0.6, angle = 40, at = 0.6, color = "wool" },
	add = {
		Body = wool,
		Head = {
			{ "box", { 1.4, 1.2, 0.55 }, on = "skull", face = "top", uv = { 0, 0.15 }, sink = 0.15, color = "puff" },
			{ "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.25 }, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.22, 0.26, 0.08 }, on = "eye", face = "front", uv = { -0.2, -0.1 }, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.5, 0.25, 0.1 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, color = "pink", mat = "smooth" },
			{ "box", { 0.5, 0.35, 0.8 }, on = "skull", face = "right", uv = { -0.2, 0.35 }, sink = 0.1, rot = { 0, 0, -15 }, color = "dark", mirror = true },
		},
	},
}
