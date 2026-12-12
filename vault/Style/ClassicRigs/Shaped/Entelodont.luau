-- Entelodont (shaped, 2026-11-28 rollout): Animals/Entelodont.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a huge long skull with a deep lower jaw and big smooth teeth; bony cheek flanges hanging under
-- the skull and knobs under the jaw; a tall shoulder hump with a dark bristly mane sloping to a lower rump; long
-- slim legs. No upturned tusks (Boar, Warthog) and no snout disc.
-- Joints and ends: slim legs, front nearly straight, hind Z, two-toed dark hooves with a split line; neck short and
-- thick, the big head hung forward and slightly down; small ears; thin tail with a dark tuft.
local cloven = { { "box", { 0.08, 0.26, 0.16 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.11, color = "black", mat = "smooth" } }

local function bristle(host, v, h)
	return { "box", { 0.3, 0.55, h }, on = host, face = "top", uv = { 0, v }, sink = 0.08, color = "dark",
		taper = { 0.35, { 0.1, 0.75 }, axis = "y" } }
end

local head = {
	-- deep lower jaw under the muzzle, a dark mouth line between them
	{ "box", { 1.0, 1.75, 0.5 }, on = "muzzle", face = "bottom", uv = { 0, 0.05 }, sink = 0.06, color = "base", name = "jaw", bevel = 0.1 },
	{ "box", { 1.4, 0.08, 0.1 }, on = "jaw", face = "right", uv = { 0, 0.82 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- nose pad and nostrils
	{ "box", { 0.66, 0.36, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "nose", mat = "smooth", name = "nose" },
	{ "box", { 0.14, 0.14, 0.08 }, on = "nose", face = "front", uv = { 0.45, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	-- big teeth: upper canines hanging down at the front, lower canines standing up from the jaw
	{ "box", { 0.18, 0.5, 0.18 }, on = "muzzle", face = "front", uv = { 0.62, -0.8 }, sink = 0.12, color = "tooth", mat = "smooth", mirror = true,
		taper = { 0.4, 0.4, axis = "-y" } },
	{ "box", { 0.18, 0.45, 0.18 }, on = "jaw", face = "front", uv = { 0.45, 0.55 }, sink = 0.12, color = "tooth", mat = "smooth", mirror = true,
		taper = { 0.4, 0.4, axis = "y" } },
	{ "box", { 0.3, 0.2, 0.12 }, on = "jaw", face = "right", uv = { 0.45, 0.55 }, sink = 0.05, color = "tooth", mat = "smooth", mirror = true },
	-- eyes high on the skull sides: pale ring, then the pupil
	{ "box", { 0.34, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.45 }, sink = 0.06, color = "pale", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.18, 0.2, 0.08 }, on = "eye", face = "right", uv = { 0.3, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	-- bony cheek flanges hanging under the skull sides, narrowing to a blunt lobe
	{ "box", { 0.42, 0.95, 0.95 }, on = "skull", face = "bottom", uv = { 0.75, 0.1 }, sink = 0.12, color = "bone", mirror = true, bevel = 0.08,
		taper = { 0.7, 0.55, axis = "-y" } },
	-- knobs under the front of the jaw
	{ "box", { 0.34, 0.4, 0.38 }, on = "jaw", face = "bottom", uv = { 0.55, 0.5 }, sink = 0.08, color = "bone", mirror = true, bevel = 0.06,
		taper = { 0.6, 0.6, axis = "-y" } },
	-- small pointed ears on the skull top back
	{ "box", { 0.34, 0.24, 0.42 }, on = "skull", face = "top", uv = { 0.6, -0.65 }, sink = 0.1, color = "dark", mirror = true,
		taper = { 0.35, 0.45, axis = "y" } },
	bristle("skull", -0.45, 0.4),
}

local body = {
	-- tall shoulder hump, steep in front, sloping down toward the rump
	{ "box", { 1.7, 1.9, 1.35 }, on = "body", face = "top", uv = { 0, 0.4 }, sink = 0.12, color = "base", name = "hump", bevel = 0.12,
		taper = { 0.75, { 0.9, 0.3 }, axis = "y" } },
	-- paler belly under the chest (front half: the belly rises at the rear)
	{ "box", { 1.2, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "belly" },
}
for _, b in { { "hump", 0.7, 0.6 }, { "hump", 0.3, 0.6 }, { "hump", -0.1, 0.5 }, { "body", -0.25, 0.42 }, { "body", -0.55, 0.36 } } do
	table.insert(body, bristle(b[1], b[2], b[3]))
end

return {
	archetype = "Quadruped",
	name = "Entelodont",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "3A2216", dark = "120C08", belly = "6A4C36", pale = "E8DCC8", nose = "1E1410", black = "100C0A", tooth = "F0E8D4", bone = "7E6650", hoof = "1A1410" },
	body = { len = 4.2, w = 1.9, h = 1.9, chest = true, tuck = 0.8 },
	leg = { len = 2.0, thick = 0.5, depth = 0.58, hoofH = 0.3, knee = true, kneeAt = 0.5, out = 0.05, inset = 0.3,
		shape = { taper = 0.65, flare = 1.45, shoulder = 0.42, lean = -2, shinLean = 2, shinTaper = 0.8, hoofSlope = 0.75 },
		hind = { thick = 1.05, depth = 1.1, lean = 10, hock = 10 } },
	neck = { len = 1.2, w = 1.4, d = 1.5, angle = 72, at = 0.25, inset = 0.03, taper = 0.9 },
	head = { w = 1.4, h = 1.3, len = 2.0, pitch = 15, up = 0.2, fwd = 0.35,
		muzzle = { w = 1.05, h = 0.85, len = 1.8, v = 0.0, sink = 0.3, taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 1.0, thick = 0.2, angle = 25, at = 0.3, segments = 2, curve = -8, taper = 0.75, tuft = { thick = 0.32, len = 0.35, color = "dark" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.3, 0.6, 0.55 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.12, color = "dark", taper = { 0.35, { 0.75, 0.1 }, axis = "z" } },
		},
		Head = head,
		ShinF = cloven,
		ShinB = cloven,
	},
}
