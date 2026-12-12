-- Sheep (shaped, 2026-11-28 rollout): Animals/Sheep.luau with the shaping pass. Quadruped template.
-- Joints and ends: short legs hidden in wool to the knee (wool thigh plates on the body side), thin dark shins ending
-- in small black cloven hooves; front nearly straight, hind bent; deep round wool body, belly rising a little to the
-- rear; short thick wool neck, head carried low over the chest; small dark face, muzzle narrowing to a pink nose;
-- dark ears straight out to the sides; short wool tail.
-- Reads as itself: big lumpy cream wool body with puffs standing proud (no horns, unlike the ram); dark face with a
-- wool tuft on top; thin dark legs below wool thighs.
local wool = {}
local function w(size, face, uv, sink, mirror)
	table.insert(wool, { "box", size, on = "body", face = face, uv = uv, sink = sink, color = "puff", mirror = mirror, bevel = 0.12 })
end
-- top (v = forward)
w({ 1.3, 1.2, 0.5 }, "top", { -0.45, 0.45 }, 0.2)
w({ 1.2, 1.3, 0.42 }, "top", { 0.4, 0.3 }, 0.2)
w({ 1.4, 1.1, 0.55 }, "top", { -0.3, -0.35 }, 0.2)
w({ 1.1, 1.2, 0.46 }, "top", { 0.45, -0.5 }, 0.2)
-- sides (u = forward), mirrored; the low one kept forward (the belly rises toward the rear)
w({ 1.3, 1.1, 0.44 }, "right", { 0.45, 0.35 }, 0.2, true)
w({ 1.2, 1.2, 0.5 }, "right", { -0.35, 0.25 }, 0.2, true)
w({ 1.1, 0.9, 0.38 }, "right", { 0.2, -0.4 }, 0.2, true)
-- back
w({ 1.4, 1.2, 0.46 }, "back", { 0, 0.3 }, 0.2)

local hoof = { { "box", { 0.07, 0.22, 0.14 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.11, color = "wool", mat = "smooth" } }

return {
	archetype = "Quadruped",
	name = "Sheep",
	scale = 1.05,
	bevel = 0.12,
	palette = { wool = "D8CFBC", puff = "EFEADF", dark = "2D282B", black = "141214", white = "F5F5F5", pink = "EE97B4", hoof = "141214" },
	body = { len = 4.0, w = 2.8, h = 2.5, color = "wool", tuck = 0.9 },
	leg = { len = 1.35, thick = 0.66, depth = 0.7, hoofH = 0.28, knee = true, kneeAt = 0.55, out = 0.02, inset = 0.4, color = "wool", shinColor = "dark",
		shape = { taper = 0.55, flare = 1.35, shoulder = 0.3, lean = -2, shinLean = 2, shinTaper = 0.75, hoofSlope = 0.75 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 12 } },
	neck = { len = 1.0, w = 1.9, d = 1.85, angle = 58, at = 0.25, inset = 0.04, taper = 0.88, color = "wool" },
	head = { w = 1.5, h = 1.6, len = 1.55, pitch = 12, up = 0.15, fwd = 0.35, color = "dark",
		muzzle = { w = 1.15, h = 0.85, len = 0.55, v = -0.4, sink = 0.3, color = "dark", taper = { 0.82, { 1, 0.8 } } } },
	tail = { len = 0.8, thick = 0.6, angle = 40, at = 0.6, segments = 2, curve = -10, taper = 0.75, color = "wool" },
	add = {
		Body = wool,
		Head = {
			{ "box", { 1.35, 1.15, 0.55 }, on = "skull", face = "top", uv = { 0, 0.15 }, sink = 0.15, color = "puff", bevel = 0.12 },
			{ "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.25 }, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.22, 0.26, 0.08 }, on = "eye", face = "front", uv = { -0.2, -0.1 }, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.5, 0.25, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.06, color = "pink", mat = "smooth" },
			-- ears straight out to the sides, narrowing to a rounded tip
			{ "box", { 0.5, 0.35, 0.8 }, on = "skull", face = "right", uv = { -0.2, 0.35 }, sink = 0.1, rot = { 0, 0, -15 }, color = "dark", mirror = true,
				taper = { 0.7, 0.6, axis = "x" } },
		},
		ShinF = hoof,
		ShinB = hoof,
	},
}
