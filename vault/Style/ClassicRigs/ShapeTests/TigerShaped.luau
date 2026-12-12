-- TigerShaped (shape test, 2026-11-27): the library Tiger with the shaping options, to compare with Animals/Tiger.luau.
-- Changes: tapered legs with shoulder / haunch plates, knees, bent hind legs, belly tuck, tapered neck and muzzle,
-- a four-piece tail that hangs back and curls up at the tip, with one ring per piece.
local body = {
	{ "box", { 1.3, 2.2, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "white" },
}
for i, u in { -0.7, -0.38, -0.05, 0.28, 0.6 } do
	local h = (i % 2 == 0) and 0.95 or 1.2
	table.insert(body, { "box", { 0.26, h, 0.14 }, on = "body", face = "right", uv = { u, 0.3 }, sink = 0.07, color = "black", mirror = true })
	table.insert(body, { "box", { 1.4, 0.26, 0.14 }, on = "body", face = "top", uv = { 0, -u }, sink = 0.07, color = "black" })
end

local tail = {}
for i, name in { "tail", "tail2", "tail3" } do
	local w = 0.44 - (i - 1) * 0.03
	table.insert(tail, { "box", { w, 0.2, w }, { 0, 0, 0 }, "black", rel = name })
end

local legBands = {
	{ "box", { 0.5, 0.2, 0.14 }, on = "leg", face = "right", uv = { 0, 0.15 }, sink = 0.07, color = "black" },
	{ "box", { 0.4, 0.2, 0.14 }, on = "leg", face = "right", uv = { 0, -0.35 }, sink = 0.07, color = "black" },
}

return {
	archetype = "Quadruped",
	name = "TigerShaped",
	scale = 0.95,
	bevel = 0.12,
	palette = { base = "E2761C", black = "15100C", white = "F5EFE4", nose = "D9868A", white2 = "FFFFFF", hoof = "F5EFE4" },
	body = { len = 4.9, w = 2.0, h = 1.9, tuck = 0.8 },
	leg = { len = 1.9, thick = 0.9, depth = 0.95, hoofH = 0.4, knee = true, kneeAt = 0.5, shin = 0.85, out = 0.16, inset = 0.45,
		shape = { taper = 0.6, flare = 1.5, shoulder = 0.5, lean = -5, shinLean = 3 },
		hind = { thick = 1.05, depth = 1.08, lean = 16, hock = 18 } },
	neck = { len = 1.2, w = 1.2, d = 1.3, angle = 30, at = 0.25, taper = 0.88 },
	head = { w = 2.0, h = 1.7, len = 1.7, pitch = 0, up = 0.3, fwd = 0.38,
		muzzle = { w = 1.3, h = 0.85, len = 0.7, v = -0.4, sink = 0.3, color = "white", taper = { 0.9, { 1, 0.8 } } } },
	tail = { len = 3.4, thick = 0.38, angle = 40, at = 0.3, segments = 4, curve = -22, taper = 0.8, tuft = { thick = 0.36, len = 0.45, color = "black" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.24, 0.5, 0.14 }, on = "neck", face = "right", uv = { 0, 0.2 }, sink = 0.12, color = "black", mirror = true },
		},
		Head = {
			{ "box", { 0.5, 0.32, 0.18 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.05, color = "nose", mat = "smooth" },
			{ "box", { 0.1, 0.28, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.3 }, color = "black", mat = "smooth" },
			{ "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.42 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.13, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white2", mat = "smooth", mirror = true },
			{ "box", { 0.9, 0.7, 0.2 }, on = "skull", face = "right", uv = { 0.45, -0.45 }, sink = 0.05, color = "white", mirror = true },
			{ "box", { 0.14, 0.46, 0.14 }, on = "skull", face = "front", uv = { 0, 0.62 }, sink = 0.07, color = "black" },
			{ "box", { 0.14, 0.35, 0.14 }, on = "skull", face = "front", uv = { 0.25, 0.75 }, sink = 0.07, color = "black", mirror = true },
			{ "box", { 1.2, 0.2, 0.14 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.07, color = "black" },
			{ "box", { 0.9, 0.2, 0.14 }, on = "skull", face = "top", uv = { 0, -0.55 }, sink = 0.07, color = "black" },
			{ "box", { 0.2, 0.6, 0.14 }, on = "skull", face = "right", uv = { -0.2, 0.3 }, sink = 0.07, color = "black", mirror = true },
			{ "box", { 0.55, 0.45, 0.4 }, on = "skull", face = "top", uv = { 0.6, 0.45 }, sink = 0.1, color = "base", name = "ear", mirror = true },
			{ "box", { 0.3, 0.25, 0.14 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "white", mirror = true },
		},
		LegF = legBands,
		LegB = legBands,
		Tail = tail,
	},
}
