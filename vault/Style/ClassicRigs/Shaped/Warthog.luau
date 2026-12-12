-- Warthog (shaped, 2026-11-28 rollout): Animals/Warthog.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a wide, long, flat face with big wart lumps on the cheeks and the snout; large tusks curving
-- up and outward past the face (plus a small lower pair); a long pale mane down the neck and back; a thin tail held
-- straight up with a dark tuft. Lean body with a level back, no shoulder hump (that is the Boar).
-- Joints and ends: thin legs, front nearly straight, hind Z, small dark cloven hooves; short neck with the head
-- carried low and forward; small pointed ears high at the back of the head.
local cloven = { { "box", { 0.07, 0.22, 0.14 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "black", mat = "smooth" } }

-- long pale mane hair, leaning back
local function mane(host, v, h, sink)
	return { "box", { 0.3, 0.5, h }, on = host, face = "top", uv = { 0, v }, sink = sink or 0.08, color = "mane",
		taper = { 0.55, { 0.0, 0.9 }, axis = "y" } }
end
local body = {}
for i, v in { 0.8, 0.5, 0.2, -0.1, -0.4, -0.7 } do
	table.insert(body, mane("body", v, (i <= 3) and 0.7 or 0.5))
end

local head = {
	-- snout disc and nostrils
	{ "box", { 1.05, 0.46, 0.14 }, on = "muzzle", face = "front", uv = { 0, -0.05 }, sink = 0.06, color = "snout", mat = "smooth", name = "disc", bevel = 0.05 },
	{ "box", { 0.16, 0.16, 0.08 }, on = "disc", face = "front", uv = { 0.4, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	-- big tusks: out of the muzzle side, then up and out, curving back
	{ "box", { 0.26, 0.24, 0.32 }, on = "muzzle", face = "right", uv = { 0.45, -0.3 }, sink = 0.1, color = "tusk", mat = "smooth", name = "tusk", mirror = true },
	{ "box", { 0.24, 0.24, 0.6 }, on = "tusk", face = "top", uv = { 0.4, 0 }, sink = 0.08, rot = { 0, 0, -18 }, color = "tusk", mat = "smooth", name = "tusk2", mirror = true,
		taper = { 0.85, 0.85, axis = "y" } },
	{ "box", { 0.2, 0.2, 0.5 }, on = "tusk2", face = "top", uv = { 0, 0 }, sink = 0.1, rot = { 35, 0, 0 }, color = "tusk", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "y" } },
	-- small lower tusks further back
	{ "box", { 0.16, 0.16, 0.2 }, on = "muzzle", face = "right", uv = { -0.15, -0.45 }, sink = 0.08, color = "tusk", mat = "smooth", name = "lowtusk", mirror = true },
	{ "box", { 0.14, 0.14, 0.3 }, on = "lowtusk", face = "top", uv = { 0, 0 }, sink = 0.05, color = "tusk", mat = "smooth", mirror = true,
		taper = { 0.35, 0.35, axis = "y" } },
	-- warts: a big lump on each cheek below the eye and a pair on the snout top (tapered bumps)
	{ "box", { 0.34, 0.36, 0.3 }, on = "skull", face = "right", uv = { 0.55, -0.3 }, sink = 0.08, color = "wart", mirror = true, bevel = 0.06,
		taper = { 0.55, 0.55, axis = "x" } },
	{ "box", { 0.26, 0.26, 0.24 }, on = "muzzle", face = "top", uv = { 0.62, -0.45 }, sink = 0.06, color = "wart", mirror = true, bevel = 0.05,
		taper = { 0.55, 0.55, axis = "y" } },
	-- small eyes high on the face
	{ "box", { 0.26, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.75, 0.6 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
	-- small pointed ears
	{ "box", { 0.42, 0.22, 0.5 }, on = "skull", face = "top", uv = { 0.72, -0.55 }, sink = 0.1, color = "dark", mirror = true,
		taper = { 0.25, 0.4, axis = "y" } },
	-- mane starts on the head top
	mane("skull", -0.55, 0.5, 0.1),
}

return {
	archetype = "Quadruped",
	name = "Warthog",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "5A4C40", dark = "2E241E", mane = "C9A870", snout = "3E302A", tusk = "F2EAD8", black = "120E0C", white = "FFFFFF",
		hoof = "1E1814", tuft = "241C16", wart = "8A7462" },
	body = { len = 3.3, w = 1.7, h = 1.5, tuck = 0.82 },
	leg = { len = 1.15, thick = 0.45, depth = 0.5, hoofH = 0.3, knee = true, kneeAt = 0.5, out = 0.05, inset = 0.25,
		shape = { taper = 0.68, flare = 1.4, shoulder = 0.42, lean = -3, shinLean = 2, shinTaper = 0.8, hoofSlope = 0.75 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 10 } },
	neck = { len = 1.0, w = 1.3, d = 1.3, angle = 65, at = 0.15, inset = 0.03, taper = 0.9 },
	head = { w = 1.9, h = 1.0, len = 1.6, pitch = 18, up = 0.15, fwd = 0.35,
		muzzle = { w = 1.3, h = 0.62, len = 1.0, v = -0.25, sink = 0.3, taper = { 0.9, { 1, 0.85 } } } },
	tail = { len = 1.2, thick = 0.16, angle = 172, at = 0.3, segments = 2, curve = 0, taper = 0.8, tuft = { thick = 0.32, len = 0.4, color = "tuft" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.32, 0.6, 0.6 }, on = "neck", face = "back", uv = { 0, 0 }, sink = 0.1, color = "mane", taper = { 0.55, { 0.9, 0.0 }, axis = "z" } },
		},
		Head = head,
		ShinF = cloven,
		ShinB = cloven,
	},
}
