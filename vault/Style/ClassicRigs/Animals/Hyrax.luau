-- Hyrax (v1, 2026-11-27, Opus batch): Quadruped template. Rock hyrax: small round tailless body like a big guinea
-- pig, very short legs, grey-brown fur with a paler belly and a dark back spot (dorsal gland), big head set right on
-- the body on a stub neck, blunt square face with a dark nose, small round ears, dark feet. The tail is a tiny
-- stub hidden in the rump fur.
local head = {
	-- blunt face: flat dark nose on the muzzle front, pale chin
	{ "box", { 0.36, 0.22, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.05, color = "nose", mat = "smooth" },
	{ "box", { 0.5, 0.3, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "pale" },
	-- pale eye rims, dark eyes, glint
	{ "box", { 0.34, 0.32, 0.12 }, on = "skull", face = "front", uv = { 0.55, 0.3 }, sink = 0.06, color = "pale", name = "rim", mirror = true },
	{ "box", { 0.24, 0.22, 0.1 }, on = "rim", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- small round ears on the skull top corners
	{ "box", { 0.34, 0.26, 0.26 }, on = "skull", face = "top", uv = { 0.68, -0.4 }, sink = 0.08, color = "dark", name = "ear", mirror = true },
	{ "box", { 0.2, 0.14, 0.12 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.05, color = "pale", mirror = true },
}

return {
	archetype = "Quadruped",
	name = "Hyrax",
	scale = 0.7,
	palette = { base = "54443A", pale = "9C8E78", dark = "3A3028", nose = "1E1814", black = "100D0B", white = "FFFFFF", hoof = "2A221C" },
	body = { len = 2.6, w = 1.9, h = 1.7 },
	leg = { len = 0.55, thick = 0.5, depth = 0.55, hoofH = 0.2, out = 0.12, inset = 0.3, color = "dark" },
	neck = { len = 0.5, w = 1.2, d = 1.1, angle = 30, at = 0.2 },
	head = { w = 1.45, h = 1.25, len = 1.15, pitch = 0, up = 0.2, fwd = 0.25,
		muzzle = { w = 0.9, h = 0.6, len = 0.4, v = -0.25, sink = 0.2 } },
	tail = { len = 0.2, thick = 0.3, angle = 60, at = 0.3 },
	add = {
		Body = {
			-- paler belly, dark back spot, rounded top (a lower raised block softens the box)
			{ "box", { 1.3, 1.9, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
			{ "box", { 1.5, 1.8, 0.3 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.1, color = "base", name = "hump" },
			{ "box", { 0.4, 0.4, 0.14 }, on = "hump", face = "top", uv = { 0, -0.1 }, sink = 0.07, color = "dark" },
			-- round rump hiding the stub tail
			{ "box", { 1.5, 1.2, 0.3 }, on = "body", face = "back", uv = { 0, 0.05 }, sink = 0.1, color = "base" },
		},
		Head = head,
	},
}
