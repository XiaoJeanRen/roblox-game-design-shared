-- Deer (shaped pilot, 2026-11-27): Animals/Deer.luau with the shaping pass. Quadruped template.
-- Species notes: slim long legs - thin shins down to small dark pointed hooves, front nearly straight, hind with
-- a strong bend (haunch forward, hock back); light body, belly rising toward the rear, white rump; long neck
-- rising at a slant, tapering toward the head; head pitched nose-down, muzzle narrowing to a black nose; big
-- ears out to the sides; branched antlers with tapered tines; short raised tail, white below.
local spots = {}
for _, uv in { { -0.5, 0.45 }, { -0.1, 0.55 }, { 0.3, 0.4 }, { 0.6, 0.6 }, { -0.3, 0.05 }, { 0.15, 0.1 } } do
	table.insert(spots, { "box", { 0.32, 0.32, 0.14 }, on = "body", face = "right", uv = uv, sink = 0.07, color = "white", mirror = true })
end
for _, uv in { { -0.45, 0.55 }, { 0.45, 0.2 }, { -0.4, -0.25 }, { 0.4, -0.5 } } do
	table.insert(spots, { "box", { 0.32, 0.32, 0.14 }, on = "body", face = "top", uv = uv, sink = 0.07, color = "white" })
end
-- rump and belly (belly on the front part of the underside: the rear rises with the tuck)
table.insert(spots, { "box", { 1.2, 1.1, 0.14 }, on = "body", face = "back", uv = { 0, 0.25 }, sink = 0.07, color = "white" })
table.insert(spots, { "box", { 1.0, 1.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "white" })

-- antlers: tapered beam up, a forward brow tine, then a beam out and up with a back tine
local tine = function(t) return { t, t, axis = "y" } end
local antlers = {
	{ "box", { 0.24, 0.24, 1.0 }, on = "skull", face = "top", uv = { 0.6, -0.2 }, sink = 0.1, color = "antler", mat = "smooth", name = "antler1", mirror = true, taper = tine(0.8) },
	{ "box", { 0.2, 0.2, 0.6 }, on = "antler1", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "antler", mat = "smooth", mirror = true,
		taper = { 0.4, 0.4, axis = "-z" } },
	{ "box", { 0.2, 0.2, 0.5 }, on = "antler1", face = "top", uv = { 0, 0 }, sink = 0.05, color = "antler", mat = "smooth", mirror = true, taper = tine(0.4) },
	{ "box", { 0.22, 0.22, 0.7 }, on = "antler1", face = "right", uv = { 0, 0.55 }, sink = 0.09, color = "antler", mat = "smooth", name = "antlerOut", mirror = true },
	{ "box", { 0.2, 0.2, 0.8 }, on = "antlerOut", face = "top", uv = { 0.5, 0 }, sink = 0.05, color = "antler", mat = "smooth", name = "antlerTip", mirror = true, taper = tine(0.4) },
	{ "box", { 0.18, 0.18, 0.45 }, on = "antlerTip", face = "back", uv = { 0, 0.1 }, sink = 0.07, color = "antler", mat = "smooth", mirror = true,
		taper = { 0.4, 0.4, axis = "z" } },
}

local head = {
	{ "box", { 0.46, 0.3, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "nose", mat = "smooth" },
	{ "box", { 0.6, 0.3, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "white" },
	{ "box", { 0.34, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
	-- big ears out to the sides, narrowing toward the tip, pink inside
	{ "box", { 0.42, 0.55, 0.85 }, on = "skull", face = "right", uv = { -0.35, 0.55 }, sink = 0.1, rot = { 0, 0, 20 }, color = "base", name = "ear", mirror = true,
		taper = { 0.55, 0.5, axis = "x" } },
	{ "box", { 0.24, 0.32, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.08, color = "ear", mirror = true },
}
for _, p in antlers do table.insert(head, p) end

return {
	archetype = "Quadruped",
	name = "Deer",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "74411D", white = "F4EDE0", antler = "D9C28F", nose = "1A1410", black = "120D0A", hoof = "2E2620", ear = "E2A9A0" },
	body = { len = 3.6, w = 1.6, h = 1.7, tuck = 0.8 },
	leg = { len = 2.7, thick = 0.55, depth = 0.6, hoofH = 0.32, knee = true, kneeAt = 0.55, out = 0.12, inset = 0.35,
		shape = { taper = 0.5, flare = 1.5, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.75, hoofSlope = 0.65 },
		hind = { thick = 1.1, depth = 1.1, lean = 14, hock = 18 } },
	neck = { len = 2.0, w = 0.95, d = 1.05, angle = 25, at = 0.3, inset = 0.02, taper = 0.75 },
	head = { w = 1.3, h = 1.2, len = 1.5, pitch = 15, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.9, h = 0.72, len = 0.8, v = -0.2, sink = 0.3, taper = { 0.75, { 1, 0.75 } } } },
	tail = { len = 0.8, thick = 0.4, angle = 140, at = 0.3, segments = 2, curve = 15, taper = 0.7, tuft = { thick = 0.34, len = 0.35, color = "white" } },
	add = {
		Body = spots,
		Neck = {
			{ "box", { 0.6, 0.55, 0.14 }, on = "neck", face = "front", uv = { 0, 0.6 }, sink = 0.1, color = "white" },
		},
		Head = head,
	},
}
