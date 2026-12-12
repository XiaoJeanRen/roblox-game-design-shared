-- Elephant (shaped pilot, 2026-11-27): Animals/Elephant.luau with the shaping pass. Quadruped template.
-- Species notes: pillar legs, nearly straight, only a slight taper and a small hind bend; wide round feet in a
-- darker grey with white toenails; huge head sitting right on the front of the body on a very short neck; trunk
-- hanging from the face and thinning piece by piece to a dark tip curled forward; big flat ears fanned out, the
-- lobe narrowing toward the bottom; tusks forward then up to a point; thin tail with a tuft.
-- Trunk and ears are extra bones on the head (extraBones); tusks are rigid parts of the Head bone.
local nails = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(nails, { "box", { 0.3, 0.28, 0.12 }, on = "hoof", face = "front", uv = { u, 0.12 }, sink = 0.08, color = "tusk", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Elephant",
	scale = 1.2,
	bevel = 0.12,
	palette = { base = "7A8290", dark = "525A69", hoof = "525A69", pink = "E9A8BC", tusk = "FBF7EA", black = "141B2B", white = "FFFFFF" },
	body = { len = 4.6, w = 3.2, h = 3.2, tuck = 0.92 },
	leg = { len = 2.5, thick = 1.3, depth = 1.35, hoofH = 0.45, knee = true, kneeAt = 0.5,
		shape = { taper = 0.82, flare = 1.25, shoulder = 0.45, lean = 0, shinLean = 0, shinTaper = 1.0, hoofSlope = 0.92 },
		hind = { thick = 1.05, depth = 1.1, lean = 6, hock = 5 } },
	neck = { len = 1.1, w = 1.9, d = 1.9, angle = 70, at = 0.1, inset = 0.06, taper = 0.95 },
	head = { w = 2.7, h = 2.6, len = 2.2, pitch = 0, up = 0.1, fwd = 0.15 },
	tail = { len = 1.6, thick = 0.36, angle = 30, segments = 2, curve = -8, taper = 0.7, tuft = { thick = 0.54, len = 0.45, color = "dark" } },
	add = {
		Head = {
			-- eyes
			{ "box", { 0.5, 0.6, 0.1 }, on = "skull", face = "front", uv = { 0.7, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.18, 0.18, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", name = "glint", mirror = true },
			-- tusks: forward, then a tip turned up to a point
			{ "box", { 0.36, 0.36, 1.2 }, on = "skull", face = "front", uv = { 0.62, -0.72 }, sink = 0.15, color = "tusk", mat = "smooth", name = "tusk", mirror = true },
			{ "box", { 0.3, 0.3, 0.55 }, on = "tusk", face = "top", uv = { 0, 0.72 }, sink = 0.1, color = "tusk", mat = "smooth", mirror = true,
				taper = { 0.3, 0.3, axis = "y" } },
		},
		ShinF = nails,
		ShinB = nails,
	},
	-- extra moving parts: their own bones, attached to the skull (no pose in the shared animations yet)
	extraBones = {
		{ name = "Trunk", parent = "Head", pivot = { on = "skull", face = "front", uv = { 0, -0.3 } }, parts = {
			-- trunk: stepped segments thinning toward the tip, tip curled forward
			{ "box", { 1.2, 1.5, 1.0 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.1, color = "base", name = "trunk1" },
			{ "box", { 1.04, 0.85, 1.3 }, on = "trunk1", face = "bottom", uv = { 0, 0.15 }, color = "base", name = "trunk2", taper = { 0.86, 0.86, axis = "-y" } },
			{ "box", { 0.86, 0.7, 1.5 }, on = "trunk2", face = "bottom", uv = { 0, 0.1 }, sink = 0.1, color = "base", name = "trunk3", taper = { 0.8, 0.8, axis = "-y" } },
			{ "box", { 0.62, 0.5, 0.55 }, on = "trunk3", face = "front", uv = { 0, -0.62 }, sink = 0.22, color = "dark", name = "trunkTip", taper = { 0.8, 0.8, axis = "-z" } },
		} },
		{ name = "Ear", parent = "Head", mirror = true, pivot = { on = "skull", face = "right", uv = { 0, -0.05 } }, parts = {
			-- ears: big flat plates fanned out sideways, swept back 35 degrees; the back edge narrows toward the lobe
			{ "box", { 0.35, 2.6, 2.0 }, on = "skull", face = "right", uv = { 0, -0.05 }, sink = 0.3, rot = { 0, -35, 0 }, color = "base", name = "ear",
				taper = { 1, { 1, 0.6 }, axis = "-y" } },
			{ "box", { 1.3, 1.9, 0.14 }, on = "ear", face = "front", uv = { 0.15, 0.05 }, sink = 0.07, color = "pink" },
		} },
	},
}
