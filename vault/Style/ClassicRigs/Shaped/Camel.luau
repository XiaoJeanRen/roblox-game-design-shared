-- Camel (shaped, 2026-11-28 rollout): Animals/Camel.luau with the shaping pass. Quadruped template.
-- Bactrian camel. Joints and ends: very long legs, thin below big thigh plates; front nearly straight with a dark
-- knee callus, hind bent (haunch forward, hock back); wide flat dark foot pads (near-vertical front, split toe), no
-- hooves; body belly rising to the rear; long neck sloping forward from low on the chest, thinner at the head; long
-- head held level, big soft drooping muzzle with nostril slits; small round ears; thin tail ending in a dark tuft.
-- Reads as itself: two tapered humps with dark shaggy tops; long forward-sloping neck with a dark throat fringe;
-- long thin legs on wide pads; heavy brow and big muzzle.
local hump = function(name, uv, size)
	return {
		{ "box", size, on = "body", face = "top", uv = uv, sink = 0.12, color = "base", name = name, bevel = 0.14, taper = { 0.6, 0.65, axis = "y" } },
		{ "box", { size[1] * 0.56, size[2] * 0.56, 0.36 }, on = name, face = "top", uv = { 0, 0 }, sink = 0.14, color = "dark", bevel = 0.1,
			taper = { 0.7, 0.7, axis = "y" } },
	}
end
local body = {}
for _, p in hump("hump1", { 0, 0.45 }, { 1.6, 1.4, 1.3 }) do table.insert(body, p) end
for _, p in hump("hump2", { 0, -0.35 }, { 1.5, 1.3, 1.2 }) do table.insert(body, p) end

local pad = {
	-- split toe on the pad front, dark callus on the knee front kept above the knee fold
	{ "box", { 0.08, 0.24, 0.14 }, on = "hoof", face = "front", uv = { 0, 0 }, sink = 0.1, color = "black", mat = "smooth" },
}

return {
	archetype = "Quadruped",
	name = "Camel",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "B5844A", dark = "6E4521", pad = "4A3220", black = "120D0A", white = "FFFFFF", hoof = "4A3220", lip = "A87A42" },
	body = { len = 4.2, w = 2.2, h = 2.0, tuck = 0.82 },
	leg = { len = 3.3, thick = 0.7, depth = 0.75, hoofH = 0.32, knee = true, kneeAt = 0.5, out = 0.08, inset = 0.35,
		shape = { taper = 0.5, flare = 1.45, shoulder = 0.42, lean = -3, shinLean = 2, shinTaper = 0.78, hoofSlope = 0.92 },
		hind = { thick = 1.1, depth = 1.15, lean = 12, hock = 14 } },
	neck = { len = 3.0, w = 1.05, d = 1.3, angle = 50, at = 0.15, inset = 0.02, taper = 0.78 },
	head = { w = 1.25, h = 1.15, len = 1.75, pitch = 4, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.1, h = 1.0, len = 0.9, v = -0.15, sink = 0.3, color = "lip", taper = { 0.92, { 1, 0.85 } } } },
	tail = { len = 1.6, thick = 0.28, angle = 15, at = 0.3, segments = 2, curve = -5, taper = 0.75, tuft = { thick = 0.46, len = 0.55, color = "dark" } },
	add = {
		Body = body,
		Neck = {
			-- dark fringe under the throat
			{ "box", { 0.8, 1.6, 0.3 }, on = "neck", face = "front", uv = { 0, -0.15 }, sink = 0.16, color = "dark", taper = { 0.8, 0.6, axis = "z" } },
		},
		Head = {
			{ "box", { 0.16, 0.3, 0.12 }, on = "muzzle", face = "front", uv = { 0.45, 0.4 }, sink = 0.06, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.8, 0.1, 0.12 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.06, color = "dark", mat = "smooth" },
			{ "box", { 0.36, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- heavy brow over the eyes
			{ "box", { 0.5, 0.14, 0.2 }, on = "skull", face = "front", uv = { 0.56, 0.85 }, sink = 0.05, color = "dark", mirror = true },
			-- small rounded ears at the back of the skull, dark tuft on top
			{ "box", { 0.4, 0.35, 0.45 }, on = "skull", face = "top", uv = { 0.65, -0.6 }, sink = 0.1, color = "base", mirror = true, taper = { 0.6, 0.6, axis = "y" } },
			{ "box", { 0.7, 0.6, 0.4 }, on = "skull", face = "top", uv = { 0, -0.3 }, sink = 0.16, color = "dark", bevel = 0.1 },
		},
		ShinF = pad,
		ShinB = pad,
	},
}
