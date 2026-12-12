-- Boar (shaped, 2026-11-28 rollout): Animals/Boar.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a wedge body, high at the shoulders (sloping hump) and low at the rump; a dark bristle crest
-- running from the head top down the neck and back; a long nose-down snout ending in a smooth disc; short white
-- tusks curling up out of the snout sides (smaller than the warthog's, no face warts).
-- Joints and ends: thin short legs, front nearly straight, hind Z (stifle forward, hock back), small dark cloven
-- hooves with a split line; short neck, head carried low over the chest; small upright pointed ears; thin tail in
-- two pieces with a dark tuft.
local cloven = { { "box", { 0.07, 0.22, 0.14 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "black", mat = "smooth" } }

-- bristle spike: tapered on the host top, tip leaning back
local function bristle(host, v, h, sink)
	return { "box", { 0.24, 0.5, h }, on = host, face = "top", uv = { 0, v }, sink = sink or 0.08, color = "dark",
		taper = { 0.3, { 0.1, 0.75 }, axis = "y" } }
end

local body = {
	-- shoulder hump: steep at the front, sloping down toward the rump
	{ "box", { 1.55, 1.4, 0.75 }, on = "body", face = "top", uv = { 0, 0.42 }, sink = 0.1, color = "base", name = "hump", bevel = 0.1,
		taper = { 0.8, { 0.9, 0.35 }, axis = "y" } },
}
for _, b in { { "hump", 0.65, 0.6 }, { "hump", 0.2, 0.55 }, { "body", -0.12, 0.5 }, { "body", -0.42, 0.42 }, { "body", -0.7, 0.34 } } do
	table.insert(body, bristle(b[1], b[2], b[3]))
end

return {
	archetype = "Quadruped",
	name = "Boar",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "35281F", dark = "120D0A", snout = "8A6458", tusk = "F2EDE0", black = "100C0A", white = "FFFFFF", hoof = "1A1411" },
	body = { len = 3.4, w = 1.8, h = 1.45, chest = true, tuck = 0.8 },
	leg = { len = 1.0, thick = 0.45, depth = 0.5, hoofH = 0.3, knee = true, kneeAt = 0.5, out = 0.05, inset = 0.25,
		shape = { taper = 0.7, flare = 1.4, shoulder = 0.42, lean = -3, shinLean = 2, shinTaper = 0.82, hoofSlope = 0.75 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 10 } },
	neck = { len = 1.0, w = 1.35, d = 1.4, angle = 70, at = 0.15, inset = 0.04, taper = 0.9 },
	head = { w = 1.5, h = 1.35, len = 1.4, pitch = 25, up = 0.1, fwd = 0.35,
		muzzle = { w = 0.9, h = 0.8, len = 1.3, v = -0.3, sink = 0.3, taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 0.8, thick = 0.18, angle = 20, at = 0.3, segments = 2, curve = -10, taper = 0.75, tuft = { thick = 0.3, len = 0.32, color = "dark" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.24, 0.55, 0.5 }, on = "neck", face = "back", uv = { 0, 0.2 }, sink = 0.12, color = "dark", taper = { 0.3, { 0.75, 0.1 }, axis = "z" } },
		},
		Head = {
			-- snout disc and nostrils
			{ "box", { 0.74, 0.62, 0.16 }, on = "muzzle", face = "front", uv = { 0, -0.05 }, sink = 0.06, color = "snout", mat = "smooth", name = "disc", bevel = 0.06 },
			{ "box", { 0.14, 0.2, 0.08 }, on = "disc", face = "front", uv = { 0.45, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
			-- mouth line along the snout side
			{ "box", { 0.9, 0.07, 0.1 }, on = "muzzle", face = "right", uv = { 0.05, -0.55 }, sink = 0.08, color = "black", mat = "smooth", mirror = true },
			-- tusks: a stub out of the snout side, then a curved point up and back
			{ "box", { 0.18, 0.18, 0.28 }, on = "muzzle", face = "right", uv = { 0.45, -0.35 }, sink = 0.1, color = "tusk", mat = "smooth", name = "tusk", mirror = true },
			{ "box", { 0.17, 0.17, 0.5 }, on = "tusk", face = "top", uv = { 0.5, 0 }, sink = 0.05, color = "tusk", mat = "smooth", mirror = true,
				taper = { 0.4, { 0.2, 0.6 }, axis = "y" } },
			-- small eyes high on the face
			{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- small upright pointed ears
			{ "box", { 0.4, 0.22, 0.55 }, on = "skull", face = "top", uv = { 0.62, -0.45 }, sink = 0.1, color = "dark", mirror = true,
				taper = { 0.25, 0.4, axis = "y" } },
			-- bristle crest starts on the head top
			bristle("skull", -0.3, 0.45, 0.1),
		},
		ShinF = cloven,
		ShinB = cloven,
	},
}
