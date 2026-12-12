-- StickInsect (v1, 2026-11-27): Insect template. A brown twig: extremely thin long thorax and abdomen with darker
-- knot rings and little spur bumps, a tiny head with amber eyes and short feelers, two pairs of very long thin
-- walking legs spread wide, and the front legs stretched straight ahead past the head as an extra mirrored bone
-- (raw boxes, like the Mantis arms), so it reads as a twig from the top.
local function knot(z, name)
	return { "box", { 0.5, 0.5, 0.3 }, { 0, 0, z }, "knot", rel = name }
end

return {
	archetype = "Insect",
	name = "StickInsect",
	scale = 1.0,
	palette = { base = "6E5034", knot = "4A3220", light = "A0805A", eye = "D8A040", black = "141012", white = "F6F3EA" },
	body = { len = 3.0, w = 0.4, h = 0.4, float = 1.0 },
	head = { len = 0.55, w = 0.46, h = 0.42, up = 0.05 },
	abdomen = { len = 4.0, w = 0.34, h = 0.34, up = 0 },
	leg = { pairs = 2, up = 1.3, rise = 30, splay = 45, thick = 0.12, yaws = { 20, -40 }, at = { 0.8, 0.98 }, hip = 0.35, color = "base" },
	add = {
		Body = {
			knot(-0.7, "body"),
			knot(0.75, "body"),
			{ "box", { 0.14, 0.14, 0.2 }, on = "body", face = "top", uv = { 0, -0.1 }, sink = 0.07, rot = { 45, 0, 0 }, color = "knot" },
		},
		Head = {
			{ "box", { 0.16, 0.16, 0.1 }, on = "skull", face = "right", uv = { 0.4, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.07, 0.07, 1.2 }, { 0.22, 1.44, -2.43 }, "light", rot = { -8.6, 168.3, 0 }, mirror = true },
		},
		Abdomen = {
			knot(-1.0, "abdomen"),
			knot(0.6, "abdomen"),
			{ "box", { 0.13, 0.13, 0.2 }, on = "abdomen", face = "top", uv = { 0, -0.6 }, sink = 0.065, rot = { 45, 0, 0 }, color = "knot" },
			-- blunt tip
			{ "box", { 0.24, 0.24, 0.4 }, { 0, -0.02, 2.1 }, "knot", rel = "abdomen" },
		},
	},
	extraBones = {
		-- front legs held straight ahead past the head
		{ name = "Arm", parent = "Body", mirror = true, pivot = { 0.15, 1.14, -1.4 }, parts = {
			{ "box", { 0.13, 0.13, 3.2 }, { 0.387, 1.046, -2.979 }, "base", rot = { 3.4, 171.5, 0 }, name = "foreleg" },
			{ "box", { 0.2, 0.2, 0.2 }, { 0.17, 1.13, -1.45 }, "knot" },
		} },
	},
}
