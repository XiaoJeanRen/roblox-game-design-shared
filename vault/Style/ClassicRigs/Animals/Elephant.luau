-- Elephant (v3, 2026-11-26): Quadruped template, built from a description (no reference image).
-- Traits: grey, stocky, column legs with white toenails, big head sitting right on the front of the body,
-- stepped trunk hanging from the face, big flat ears fanned out to the sides, white tusks, small tail with a tuft.
-- Trunk and ears are extra bones on the head (extraBones); tusks are rigid parts of the Head bone.
local nails = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(nails, { "box", { 0.3, 0.3, 0.08 }, on = "hoof", face = "front", uv = { u, -0.1 }, color = "tusk", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Elephant",
	scale = 1.2,
	palette = { base = "7A8290", dark = "525A69", hoof = "525A69", pink = "E9A8BC", tusk = "FBF7EA", black = "141B2B", white = "FFFFFF" },
	body = { len = 4.6, w = 3.2, h = 3.2 },
	leg = { len = 2.5, thick = 1.3, depth = 1.35, hoofH = 0.45 },
	neck = { len = 1.3, w = 2.4, d = 2.2, angle = 75, at = 0.1 },
	head = { w = 2.7, h = 2.6, len = 2.2, pitch = 0, up = 0.1, fwd = 0.15 },
	tail = { len = 1.5, thick = 0.36, angle = 35, tuft = { thick = 0.54, len = 0.45, color = "dark" } },
	add = {
		Head = {
			-- eyes
			{ "box", { 0.5, 0.6, 0.1 }, on = "skull", face = "front", uv = { 0.7, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.18, 0.18, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- tusks: forward, then a tip turned up
			{ "box", { 0.34, 0.34, 1.2 }, on = "skull", face = "front", uv = { 0.62, -0.72 }, sink = 0.15, color = "tusk", mat = "smooth", name = "tusk", mirror = true },
			{ "box", { 0.26, 0.26, 0.45 }, on = "tusk", face = "top", uv = { 0, 0.72 }, sink = 0.1, color = "tusk", mat = "smooth", mirror = true },
		},
		LegF = nails,
		LegB = nails,
	},
	-- extra moving parts: their own bones, attached to the skull (no pose in the shared animations yet)
	extraBones = {
		{ name = "Trunk", parent = "Head", pivot = { on = "skull", face = "front", uv = { 0, -0.3 } }, parts = {
			-- trunk: four stepped segments, tapering, tip curled forward
			{ "box", { 1.2, 1.5, 1.0 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.1, color = "base", name = "trunk1" },
			{ "box", { 1.04, 0.85, 1.3 }, on = "trunk1", face = "bottom", uv = { 0, 0.15 }, color = "base", name = "trunk2" },
			{ "box", { 0.88, 0.7, 1.5 }, on = "trunk2", face = "bottom", uv = { 0, 0.1 }, color = "base", name = "trunk3" },
			{ "box", { 0.78, 0.55, 0.6 }, on = "trunk3", face = "front", uv = { 0, -0.55 }, color = "dark", name = "trunkTip" },
		} },
		{ name = "Ear", parent = "Head", mirror = true, pivot = { on = "skull", face = "right", uv = { 0, -0.05 } }, parts = {
			-- ears: big flat plates fanned out sideways, swept back 35 degrees so they read from the front and the side
			{ "box", { 0.35, 2.6, 2.0 }, on = "skull", face = "right", uv = { 0, -0.05 }, sink = 0.3, rot = { 0, -35, 0 }, color = "base", name = "ear" },
			{ "box", { 1.3, 1.9, 0.14 }, on = "ear", face = "front", uv = { 0.15, 0 }, sink = 0.07, color = "pink" },
		} },
	},
}
