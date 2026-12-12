-- Cougar (shaped, 2026-11-28 rollout): Animals/Cougar.luau with the shaping pass. Quadruped template.
-- Species notes: long, low-shouldered cat with the hindquarters higher than the shoulders (rump block); front legs
-- nearly straight with a slight brace, hind bent; big round paws with short toes; slim neck, small round head
-- carried over the chest; short tapering muzzle. Very long thick tail hanging low and hooking up at the end.
-- Reads as itself by: plain unspotted tawny coat, the long J-hooked tail with a dark tip, dark whisker patches on
-- a cream muzzle, the raised rump.
local paws = {}
for _, u in { -0.6, 0, 0.6 } do
	table.insert(paws, { "box", { 0.24, 0.2, 0.18 }, on = "hoof", face = "front", uv = { u, -0.25 }, sink = 0.08, color = "base" })
end

return {
	archetype = "Quadruped",
	name = "Cougar",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "9C6636", cream = "E8D4B2", dark = "4A2E1A", black = "141010", nose = "C27E72", eye = "D49A2A", hoof = "9C6636", white = "FFFFFF" },
	body = { len = 4.2, w = 1.75, h = 1.55, tuck = 0.75, rump = true },
	leg = { len = 1.75, thick = 0.72, depth = 0.78, hoofH = 0.38, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.4,
		shape = { taper = 0.6, flare = 1.4, shoulder = 0.48, lean = -4, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.08, lean = 16, hock = 18 } },
	neck = { len = 1.1, w = 1.0, d = 1.05, angle = 28, at = 0.28, inset = 0.08, taper = 0.85 },
	head = { w = 1.45, h = 1.3, len = 1.3, pitch = 0, up = 0.25, fwd = 0.35,
		muzzle = { w = 0.9, h = 0.62, len = 0.55, v = -0.42, sink = 0.25, color = "cream", taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 3.3, thick = 0.46, angle = 16, at = 0.3, segments = 3, curve = -30, taper = 0.8, tuft = { thick = 0.48, len = 0.5, color = "dark" } },
	add = {
		Body = {
			{ "box", { 1.2, 1.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "cream" },
			{ "box", { 1.1, 0.8, 0.14 }, on = "body", face = "front", uv = { 0, -0.35 }, sink = 0.07, color = "cream" },
		},
		Neck = {
			-- pale throat
			{ "box", { 0.7, 0.7, 0.18 }, on = "neck", face = "front", uv = { 0, 0.0 }, sink = 0.11, color = "cream" },
		},
		Head = {
			{ "box", { 0.32, 0.22, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.22 }, sink = 0.06, color = "nose", mat = "smooth" },
			{ "box", { 0.08, 0.2, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.4 }, sink = 0.03, color = "dark", mat = "smooth" },
			-- dark whisker patches beside the nose
			{ "box", { 0.26, 0.26, 0.12 }, on = "muzzle", face = "front", uv = { 0.56, -0.15 }, sink = 0.07, color = "dark", mirror = true },
			-- amber eyes with black slit pupils, pale patch under each
			{ "box", { 0.34, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.32 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.25, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "front", uv = { -0.3, 0.6 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.34, 0.14, 0.12 }, on = "skull", face = "front", uv = { 0.5, -0.12 }, sink = 0.06, color = "cream", mirror = true },
			-- dark brow spot above each eye
			{ "box", { 0.16, 0.1, 0.12 }, on = "skull", face = "front", uv = { 0.3, 0.75 }, sink = 0.06, color = "dark", mirror = true },
			-- short rounded ears set wide, dark backs, pink insides
			{ "box", { 0.42, 0.28, 0.42 }, on = "skull", face = "top", uv = { 0.6, -0.35 }, sink = 0.08, color = "base", name = "ear", mirror = true,
				taper = { 0.7, 0.75, axis = "y" } },
			{ "box", { 0.26, 0.22, 0.08 }, on = "ear", face = "back", uv = { 0, -0.15 }, sink = 0.04, color = "dark", mirror = true },
			{ "box", { 0.2, 0.18, 0.08 }, on = "ear", face = "front", uv = { 0, -0.2 }, sink = 0.04, color = "nose", mirror = true },
		},
		ShinF = paws,
		ShinB = paws,
	},
}
