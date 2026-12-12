-- Shrew (v1, 2026-11-27, Opus batch): Quadruped template. A very small grey-brown ball of fur on tiny pink feet:
-- a long pointed snout that tapers in steps into a bare pink tip with a darker nose, tiny black bead eyes, small
-- round pink ears pressed to the head, a paler belly and a long thin pinkish tail.
local feet = { { "box", { 0.5, 0.14, 0.46 }, { 0, -0.03, -0.12 }, "pink", rel = "hoof" } }

return {
	archetype = "Quadruped",
	name = "Shrew",
	scale = 0.5,
	palette = { base = "5E4E40", belly = "A89684", pink = "E89AA2", nose = "C25C78", black = "0E0C0A", white = "FFFFFF", hoof = "E89AA2" },
	body = { len = 2.5, w = 1.5, h = 1.3 },
	leg = { len = 0.35, thick = 0.4, depth = 0.45, hoofH = 0.2, inset = 0.25 },
	neck = { len = 0.7, w = 1.0, d = 0.9, angle = 75, at = 0.15 },
	head = { w = 1.15, h = 0.95, len = 1.0, pitch = 8, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.62, h = 0.5, len = 0.7, v = -0.2, sink = 0.15 } },
	tail = { len = 1.8, thick = 0.18, angle = 100, at = 0.25, color = "pink" },
	add = {
		Body = {
			{ "box", { 1.0, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
			-- round fluffy rump and shoulders
			{ "box", { 1.3, 1.7, 0.28 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.1, color = "base" },
		},
		Head = {
			-- long pointed snout: bare pink taper with a darker nose tip and whiskers
			{ "box", { 0.42, 0.34, 0.55 }, on = "muzzle", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "pink", name = "snout" },
			{ "box", { 0.26, 0.22, 0.3 }, on = "snout", face = "front", uv = { 0, -0.1 }, sink = 0.08, color = "nose", mat = "smooth" },
			{ "box", { 0.5, 0.05, 0.06 }, on = "muzzle", face = "right", uv = { 0.6, 0.0 }, sink = 0.0, rot = { 0, 0, 0 }, color = "black", mat = "smooth", mirror = true },
			-- tiny black bead eyes with a glint
			{ "box", { 0.17, 0.17, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.25 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.06, 0.06, 0.09 }, on = "eye", face = "front", uv = { -0.3, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- small round pink ears low on the head sides
			{ "box", { 0.34, 0.34, 0.14 }, on = "skull", face = "right", uv = { 0.45, 0.45 }, sink = 0.05, color = "pink", mirror = true },
		},
		LegF = feet,
		LegB = feet,
	},
}
